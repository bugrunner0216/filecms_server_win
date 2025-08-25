package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import cn.dev33.satoken.util.SaResult;
import cn.hutool.core.date.DateUtil;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONArray;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.nineshadow.arch.domain.CommonDomain;
import com.nineshadow.arch.domain.FrameControlDomain;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameControl;
import com.nineshadow.arch.entity.ArchHumiture;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.enums.CommonEnum;
import com.nineshadow.arch.enums.ComponentEnum;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.common.OxD8Enum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameControlMapper;
import com.nineshadow.arch.mapper.ArchHumitureMapper;
import com.nineshadow.arch.service.IArchComponentService;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchHardwareTaskService;
import com.nineshadow.arch.service.IArchUserService;
import com.nineshadow.arch.thirtypart.dto.ResultDto;
import com.nineshadow.arch.thirtypart.entity.ReturnParamEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.vo.MenuPageVo;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.io.FileUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.MediaType;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.net.InetAddress;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/21
 */
@Slf4j
@RestController
@RequestMapping("/common")
public class CommonController {
    @Autowired
    private IArchComponentService componentService;

    @Value("${baseurl}")
    private String baseurl;

    @Value("${file.upload.path}")
    private String uploadPath;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchUserService archUserService;
    @Resource
    private ArchHumitureMapper archHumitureMapper;
    @Autowired
    private IArchHardwareTaskService hardwareTaskService;
    @Autowired
    private CommonDomain commonDomain;
    @Resource
    private ArchFrameControlMapper archFrameControlMapper;
    @Autowired
    private ThirtyUtil thirtyUtil;

    // 接收硬件推送数据
    @PostMapping("callback")
    public Result<?> callback(@RequestBody ResultDto resultDto) throws InterruptedException {
//        log.info("接收硬件推送数据:{}", JSON.toJSONString(resultDto));
        if (resultDto.getState() == 1) {
            return Result.OK();
        }
        String cmd = resultDto.getData().getCmd();
        ReturnParamEntity param = resultDto.getData().getParams();
        int queryType = param.getQueryType();
        int rowId = param.getRowId();
        int area = resultDto.getData().getArea();
        switch(CmdEnum.getByCmd(cmd)){
            case _0xD4:
                ArchFrame frame = frameService.getByNameNumberAndType(area, Integer.valueOf(FrameEnum.AREA.getKey()));
                if (Objects.isNull(frame)){
                    log.info("温湿度上传区域不存在");
                    break;
                }
                // 温度上传
                ArchHumiture archHumiture = new ArchHumiture();
                archHumiture.setFrameId(frame.getId());
                archHumiture.setHumidity(param.getHumidity());
                archHumiture.setTemperature(param.getTemp());
                archHumiture.setCreateTime(new Date());
                // 保存温湿度信息
                archHumitureMapper.insert(archHumiture);
                //查看有没有超过阈值，是否需要通风
                ArchFrameControl frameControl = archFrameControlMapper.getByFrameId(frame.getId());
                Byte open = 1;
                if (Objects.nonNull(frameControl) && frameControl.getOverloadVentilateFlag().equals(open)){
                    if (!frameControl.getVentilateFlag().equals(open)){
                        //还没有通风
                        //超过阈值自动通风
                        if (archHumiture.getHumidity() > frameControl.getMaxHumidity() || archHumiture.getTemperature() > frameControl.getMaxTemp()*10){
                            Boolean sendMsg = true;
                            //查询有没有开架
                            if (StringUtils.isNotBlank(frame.getPositionColumn())){
                                List<Integer> allPos = JSONArray.parseArray(frame.getPositionColumn(), Integer.class);
                                for (Integer pos:allPos) {
                                    if (pos > 0){
                                        sendMsg = false;
                                    }
                                }
                            }
                            log.info("{}区 温湿度超过阈值自动通风 架体是否开架{}",area,!sendMsg);
                            if (sendMsg) {
                                thirtyUtil.asynExecute(CmdEnum._0xCA.toParamDto(area));
                            }
                            frameControl.setVentilateFlag(open);
                            archFrameControlMapper.updateById(frameControl);
                        }
                    } else {
                        //如果温度正常了，执行闭架操作
                        if (archHumiture.getHumidity() < frameControl.getMaxHumidity() && archHumiture.getTemperature() < frameControl.getMaxTemp()*10){
                            thirtyUtil.asynExecute(CmdEnum._0xC1.toParamDto(area));
                            open = 0;
                            frameControl.setVentilateFlag(open);
                            archFrameControlMapper.updateById(frameControl);
                        }
                    }
                }
                break;
            case _0xD6:
                hardwareTaskService.handleHardwareData(param);
                break;
            case _0xEB:
            case _0xED:
                //报错列位置信息
                String json = JSONArray.toJSONString(resultDto.getData().getParams().getAllPos());
                if (StringUtils.isNotBlank(json)) {
                    frameService.update(new LambdaUpdateWrapper<ArchFrame>()
                            .set(ArchFrame::getPositionColumn, json)
                            .eq(ArchFrame::getNameNumber,resultDto.getData().getArea())
                            .eq(ArchFrame::getType,FrameEnum.AREA.getKey().intValue())
                    );
                }
                break;
            case _0xD8:
            case _0xDA:
                List<Integer> rowList = param.getRowIdList();
                if (Objects.nonNull(rowList)) {
                    OxD8Enum oxD8Enum = OxD8Enum.getByCode(Integer.valueOf(rowList.get(0)));
                    if (Objects.isNull(oxD8Enum)){
                        HallServer.AREA_EXCEPTION_MAP.remove(area);
                    } else {
                        HallServer.AREA_EXCEPTION_MAP.put(area,oxD8Enum.getType());
                    }
                }
                break;
            case _0xE2:
                commonDomain.send0xF5(area,queryType,rowId,param.getIndex(),param.getSectionId(),param.getLayerId());
                break;
            case _0xE3:
                commonDomain.unifiedQueryRequests(area,rowId,queryType,param.getQueryData());
                break;
        }
        return Result.OK();
    }

    @PostMapping("/login")
    public Result login(@Validated @RequestBody ArchUser user) {
        Result res = archUserService.login(user);
        res.setResult(StpUtil.getTokenValue());
        return res;
    }

    // 查询登录状态  ---- http://localhost:8081/acc/isLogin
    @RequestMapping("isLogin")
    public SaResult isLogin() {
        return SaResult.ok("是否登录：" + StpUtil.isLogin());
    }

    // 查询 Token 信息  ---- http://localhost:8081/acc/tokenInfo
    @RequestMapping("tokenInfo")
    public SaResult tokenInfo() {
        return SaResult.data(StpUtil.getTokenInfo());
    }

    // 测试注销  ---- http://localhost:8081/acc/logout
    @RequestMapping("logout")
    public SaResult logout() {
        StpUtil.logout();
        return SaResult.ok();
    }

    /**
     * 通过前端传入数据导出excel
     *
     * @param datas
     * @param response
     * @throws IOException
     */
    @PostMapping("/exportExcel")
    public void exportExcel(@RequestBody List<List<String>> datas,
                            HttpServletResponse response) throws IOException {
        if (!datas.isEmpty()) {
            ExcelWriter writer = ExcelUtil.getWriter(false);
            for (int y = 0; y < datas.size(); y++) {
                for (int x = 0; x < datas.get(y).size(); x++) {
                    writer.getOrCreateCell(x, y).setCellValue(datas.get(y).get(x));
                }
            }
            response.setStatus(HttpServletResponse.SC_OK);
            response.setContentType(MediaType.APPLICATION_OCTET_STREAM_VALUE);
            response.setHeader(
                    "Content-Disposition",
                    String.format("attachment;filename=%s.xls", URLEncoder.encode("报表", StandardCharsets.UTF_8.name()))
            );
            writer.flush(response.getOutputStream(), true);
        }
    }

    /**
     * 文件上传
     *
     * @param multipartFile
     * @return
     */
    @PostMapping("/upload")
    public Object upload(@RequestParam("file") MultipartFile multipartFile) throws IOException {
        if (StringUtils.isBlank(baseurl)){
            String ip = InetAddress.getLocalHost().getHostAddress();
            baseurl = "http://"+ip+":8088/arch/";
        }
        String originalFilename = multipartFile.getOriginalFilename();
        if (StringUtils.isNotBlank(Objects.requireNonNull(originalFilename)) && originalFilename.contains(".")) {
            originalFilename = originalFilename.substring(0, originalFilename.lastIndexOf(".")) + "_" + System.currentTimeMillis() + originalFilename.substring(originalFilename.lastIndexOf("."));
        } else {
            originalFilename += "_" + System.currentTimeMillis();
        }
        String formatDate = DateUtil.formatDate(new Date());
        String saveDir = uploadPath + formatDate;
        File dir = new File(saveDir);
        if (!dir.exists()) {
            dir.mkdir();
        }
        String savePath = saveDir + "/" + originalFilename;
        FileUtils.copyToFile(multipartFile.getInputStream(), new File(savePath));
        Map<String, String> res = Collections.singletonMap("url", baseurl + formatDate + "/" + originalFilename);
        return Result.OK(res);
    }

    /**
     * 获取所有菜单
     */
    @GetMapping("getComponents")
    public Result<?> getComponents() {
        return Result.OK("获取组件成功", componentService.getComponentsByParentIdAndMenuType(null, ComponentEnum.FIRST_LEVEL_MENU.getKey()));
    }

    /**
     * 保存或更新菜单
     */
    @PostMapping("updateComponents")
    public Result<?> updateComponents(@RequestBody List<MenuPageVo> params) {
        return Result.OK("保存或更新组件成功", componentService.saveOrUpdateComponents(params, null, ComponentEnum.FIRST_LEVEL_MENU.getKey()));
    }

    /**
     * 获取用户菜单
     */
    @GetMapping("getUserComponents")
    public Result<?> getUserComponents() {
        return Result.OK("用户用户菜单成功", componentService.getUserComponents(StpUtil.getLoginIdAsInt()));
    }
}
