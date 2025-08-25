package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.nineshadow.arch.domain.FrameControlDomain;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameControl;
import com.nineshadow.arch.entity.ArchHumiture;
import com.nineshadow.arch.entity.PositionAllNode;
import com.nineshadow.arch.enums.CommonEnum;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.frame.control.FrameControlTypeEnum;
import com.nineshadow.arch.mapper.ArchFrameControlMapper;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.mapper.ArchHumitureMapper;
import com.nineshadow.arch.param.frame.control.FrameControlParam;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.thirtypart.entity.FrameParamSettingEntity;
import com.nineshadow.arch.thirtypart.entity.IpPortEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.vo.HumitureVo;
import com.nineshadow.arch.vo.Result;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.Comparator;
import java.util.List;
import java.util.Objects;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/1
 */
@RequestMapping("/monitor")
@RestController
public class ArchMonitorController {

    @Autowired
    private ThirtyUtil thirtyUtil;
    @Resource
    private ArchFrameControlMapper archFrameControlMapper;
    @Resource
    private ArchFrameMapper archFrameMapper;
    @Resource
    private ArchHumitureMapper archHumitureMapper;
    @Autowired
    private IArchFrameService archFrameService;
    @Autowired
    private FrameControlDomain frameControlDomain;

    @RequestMapping("getTemHum")
    public Result<?> getTemHum(@RequestParam Integer frameId,
                               String startTime,
                               String endTime) {
        ArchFrame archFrame = archFrameMapper.selectById(frameId);
        PositionAllNode allNode = new PositionAllNode(archFrame.getValueNumber());
//        List<ArchHumiture> res = archHumitureMapper.selectList(
//                new LambdaQueryWrapper<ArchHumiture>().eq(ArchHumiture::getFrameId, allNode.getArea())
//                        .ge(StringUtils.isNotBlank(startTime), ArchHumiture::getCreateTime, startTime)
//                        .le(StringUtils.isNotBlank(endTime), ArchHumiture::getCreateTime, endTime)
//                        .orderByDesc(ArchHumiture::getCreateTime)
//        );
        List<HumitureVo> res = archHumitureMapper.listByFrameIdAndTime(allNode.getArea(),startTime,endTime);
        return Result.OK(res);
    }

    /**
     * 开架
     *
     * @param area  区号
     * @param rowId 列号(内部列号)
     * @return
     */
    @RequestMapping("openFrameArea")
    public Result<?> openFrameArea(@RequestParam Integer area,
                                   @RequestParam Integer rowId) {
        // TODO rowId=0  查询上级同级的区的内部列最小值 赋值给area--done
        if (rowId.equals(0)) {
            ArchFrame minAreaFrame = getMinAreaFrame(area,rowId);
            PositionAllNode node = new PositionAllNode(minAreaFrame.getValueNumber());
            area = node.getArea().intValue();
        }
        thirtyUtil.asynExecute(CmdEnum._0xC0.toParamDto(area).addParam("rowId", rowId));
        ArchFrame archFrame = new ArchFrame();
        archFrame.setId(rowId);
        archFrame.setOpenFlag(CommonEnum.YES.getType());
        archFrameMapper.updateById(archFrame);
        return Result.OK();
    }

    /**
     * 根据内部列号查询最小的区
     *
     * @param rowId 内部列号
     * @return
     */
    private ArchFrame getMinAreaFrame(Integer area,Integer rowId) {
        ArchFrame areaFrame = archFrameService.getOne(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getInsideColumnNumber, area).eq(ArchFrame::getType, FrameEnum.AREA.getKey()).last("limit 1"));
        return archFrameService.getByParentIdOrderByInsideColumnNumber(areaFrame.getParentId());
//        List<ArchFrame> list = archFrameService.listByInsideColumnNumber(rowId);
//        ArchFrame minFrame = null;
//        for (ArchFrame archFrame : list) {
//            Integer userId = StpUtil.getLoginIdAsInt();
//            List<ArchFrame> frameList = archFrameService.listByParentId(archFrame.getType(), archFrame.getParentId(), userId, null, null);
//            minFrame = frameList.stream()
//                    .filter(Objects::nonNull)
//                    .min(Comparator.comparingInt(ArchFrame::getInsideColumnNumber))
//                    .orElseThrow(() -> new RuntimeException("未知的区"));
//        }
//        return list.stream()
//                    .filter(Objects::nonNull)
//                    .min(Comparator.comparingInt(ArchFrame::getInsideColumnNumber))
//                    .orElseThrow(() -> new RuntimeException("未知的区"));
    }

    /**
     * 架体控制
     *
     * @param archFrameControl
     * @return
     */
    @PostMapping("/setting")
    public Object setSetting(@Validated @RequestBody FrameControlParam archFrameControl) {
        frameControlDomain.setSteeing(archFrameControl);
        return Result.OK("设置成功");
    }

    @GetMapping("/setting/{frameId}")
    public Object getSetting(@PathVariable String frameId) {
        ArchFrameControl res = archFrameControlMapper.selectOne(new LambdaQueryWrapper<ArchFrameControl>().eq(ArchFrameControl::getFrameId, frameId));
        return Result.OK(res);
    }
}
