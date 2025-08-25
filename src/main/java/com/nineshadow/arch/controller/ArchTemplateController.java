package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.annotation.FieldCheck;
import com.nineshadow.arch.annotation.FieldsCheck;
import com.nineshadow.arch.annotation.Log;
import com.nineshadow.arch.annotation.SqlInjectCheck;
import com.nineshadow.arch.constant.FrameTypeConstant;
import com.nineshadow.arch.constant.LendStatusConstant;
import com.nineshadow.arch.coverter.TemplateColumnsConverter;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.RoleEnum;
import com.nineshadow.arch.enums.SqlCheckEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.*;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchHardwareTaskService;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.utils.SpringContextUtils;
import com.nineshadow.arch.vo.LendNotReturnMsg;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.apache.commons.lang3.time.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.Assert;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 档案模板前端控制器
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Slf4j
@RestController
@RequestMapping("/template")
public class ArchTemplateController {
    @Autowired
    private IArchFrameService archFrameService;
    @Autowired
    private IArchTemplateService archTemplateService;
    @Resource
    private ArchTableHeadMapper archTableHeadMapper;
    @Resource
    private ArchTableFieldMapper archTableFieldMapper;
    @Resource
    private ArchPersonalizedMapper archPersonalizedMapper;
    @Resource
    private ArchLendRecordMapper archLendRecordMapper;
    @Resource
    private ArchRecycleMapper archRecycleMapper;
    @Resource
    private TemplateMapper templateMapper;
    @Resource
    private ArchBrowserMapper archBrowserMapper;
    @Resource
    private ArchTableColumnsMapper archTableColumnsMapper;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchFrameDataService frameDataService;
    @Autowired
    private ThirtyUtil thirtyUtil;
    @Autowired
    private IArchHardwareTaskService hardwareTaskService;


    /**
     * 批量任务
     *
     * @param tasks
     * @return
     */
//    @Log("批量任务")
    @RequestMapping("batchTask")
    public Result<?> batchTask(@RequestBody List<ArchHardwareTask> tasks) {
        //TODO 20230918 xkn修改
//        if (tasks.size()%5 != 0){
//            return Result.error("任务数量必须是5的倍数");
//        }
        return Result.OK(hardwareTaskService.batchTask(tasks));
    }

    /**
     * 删除任务
     * @param tasks
     * @return
     */
    @RequestMapping("deleteTask")
    public Result<?> deleteTask(@RequestBody List<ArchHardwareTask> tasks) {
        hardwareTaskService.removeBatchByIds(tasks);
        hardwareTaskService.sendload();
        return Result.OK("删除成功");
    }
    /**
     * 信息开架
     *
     * @param position 位置
     * @param name     档案名称
     * @param id       档案id
     * @param tableId  表id
     * @return
     */
    @Log("信息开架")
    @RequestMapping("open")
    public Result<?> open(@RequestParam String position,
                          @RequestParam String name,
                          @RequestParam String sn,
                          @RequestParam Integer id,
                          @RequestParam Integer tableId) {
        archTemplateService.open(0, position, name, sn, id, tableId);
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + sn);
        return Result.OK("开架成功");
    }

    /**
     * 库
     * | 模
     * 列表
     *
     * @return
     */
    @RequestMapping("listLibWithTemplate")
    public Object listLibWithTemplate() {
        return archTemplateService.listLibWithTemplate();
    }

    /**
     * 更新表头
     *
     * @param columns
     * @param tableId
     * @return
     */
    @PostMapping("/updateColumns")
    public Object updateColumns(@RequestBody List<String> columns, @RequestParam Integer tableId) {
        String s = String.join(",", columns);
        ArchTableColumns archTableColumns = archTableColumnsMapper.selectOne(new LambdaQueryWrapper<ArchTableColumns>().eq(ArchTableColumns::getTableId, tableId));
        if (Objects.isNull(archTableColumns)) {
            archTableColumns = ArchTableColumns.builder().tableId(tableId).columns(s).build();
            archTableColumnsMapper.insert(archTableColumns);
        } else {
            archTableColumns.setColumns(s);
            archTableColumnsMapper.updateByPrimaryKeySelective(archTableColumns);
        }
        return Result.OK("操作成功");
    }

    /**
     * 合并盒数据
     *
     * @param tableId
     * @param pageNo
     * @param PageSize
     * @param boxCode
     * @param boxTitle
     * @return
     */
    @GetMapping("/listMergeData")
    public Object listMergeData(@RequestParam("tableId") Integer tableId,
                                @RequestParam(value = "pageNo", defaultValue = "1") Long pageNo,
                                @RequestParam(value = "pageSize", defaultValue = "10") Long PageSize,
                                String boxCode, String boxTitle) {
        String tableName = CommonUtils.getTableNameById(tableId);
        Page page = new Page(pageNo, PageSize);
        List<Map<String, Object>> res = archTemplateService.listMergeData(page, tableName, boxCode, boxTitle);
        return Result.OK(res);
    }

    /**
     * 获取指定模板下超时档案
     *
     * @param tableId
     * @return
     */
    @GetMapping("/getExpireRecords")
    public Object getExpireRecord(@RequestParam("tableId") Integer tableId) {
        List<ArchLendRecord> res = archLendRecordMapper.selectList(new LambdaQueryWrapper<ArchLendRecord>()
                .eq(ArchLendRecord::getTableId, tableId)
                .eq(ArchLendRecord::getStatus, LendStatusConstant.TIMEOUT));
        if (res.isEmpty()) {
            return Result.OK(Collections.singletonMap("res", res));
        }
        List<Map<String, Object>> list = res.stream().map(item -> {
            Map<String, Object> map = templateMapper.listByIds(CommonUtils.getTableNameById(item.getTableId()), Collections.singletonList(Integer.parseInt(item.getDataIds()))).get(0);
            ArchBrowser archBrowser = archBrowserMapper.selectByPrimaryKey(item.getBrowserId());
            map.put("browser", archBrowser.getName());
            map.put("phone", archBrowser.getPhone());
            map.put("date", DateUtils.addDays(item.getBrowsingTime(), item.getBrowsingExpire()));
            return map;
        }).collect(Collectors.toList());
        return Result.OK(Collections.singletonMap("res", list));
    }

    /**
     * 通过id获取档案数据
     *
     * @param tableId
     * @param ids
     * @return
     */
    @PostMapping("/getDataByIds/{tableId}")
    public Object getDataByIds(@PathVariable("tableId") Integer tableId,
                               @RequestBody List<Integer> ids) {
        List<Map<String, Object>> res = templateMapper.listByIds(CommonUtils.getTableNameById(tableId), ids);
        if (!res.isEmpty()) {
            res.forEach(item -> {
                Object position = item.get("POSITION");
                if (Objects.nonNull(position) && StringUtils.isNotBlank(position.toString())) {
                    if (StringUtils.isNumeric(position.toString())) {
                        ArchFrame frame = archFrameService.getById(Integer.parseInt(position.toString()));
                        if (Objects.nonNull(frame)) {
                            item.put("POSITION", frame.getValue());
                        }
                    }
                }
            });
        }
        return Result.OK(res);
    }

    /**
     * 导入模板
     *
     * @param frameId
     * @param templateName
     * @param type
     * @param multipartFile
     * @return
     * @throws IOException
     */
    @Log("导入模板")
    @RequestMapping("/importTemplate")
    public Object importTemplate(@RequestParam("frameId") Integer frameId,
                                 @RequestParam("templateName") String templateName,
                                 @RequestParam("type") Integer type,
                                 @RequestParam("file") MultipartFile multipartFile) throws IOException {
        log.info("导入模板 tmeplateName{}", templateName);
        String filename = multipartFile.getOriginalFilename();
        Assert.isTrue(Objects.nonNull(filename), "文件名不存在");
        if (filename.endsWith(".xls") || filename.endsWith(".xlsx")) {
            Integer id = archTemplateService.importTemplate(frameId, templateName, type, multipartFile);
            return Result.OK("导入成功", Collections.singletonMap("id", id));
        } else {
            return Result.error("请导入excel格式文件");
        }
    }

    /**
     * 统计模板数据
     *
     * @param tableId
     * @return
     */
    @GetMapping("/data/statistic/{tableId}")
    public Object templateStatistic(@PathVariable Integer tableId) {
        Map<String, Integer> res = archTemplateService.statisticByTableId(tableId);
        return Result.OK(res);
    }

    /**
     * 导出外借数据
     *
     * @param datas
     * @param response
     * @throws IOException
     * @deprecated {@link CommonController#exportExcel(List, HttpServletResponse)}
     */
    @PostMapping("/exportLendMsg")
    public void exportLendMsg(@RequestBody List<List<String>> datas,
                              HttpServletResponse response) throws IOException {
        if (!datas.isEmpty()) {
            archTemplateService.exportLendMsg(datas, response);
        }
    }

    /**
     * 通过id获取外借记录
     *
     * @param ids
     * @return
     */
    @GetMapping("/listLendMsgByIds")
    public Object listLendMsgByIds(@RequestParam("ids") String ids) {
        Assert.isTrue(StringUtils.isNotBlank(ids), "id不能为空");
        List<String> strings = Arrays.asList(ids.split(","));
        List<Map<String, Object>> res = archTemplateService.listLendMsgByIds(strings);
        return Result.OK(res);
    }

    /**
     * 外借报表
     *
     * @param tableId
     * @param begin
     * @param end
     * @param status
     * @param reason
     * @param pageNo
     * @param pageSize
     * @return
     */
    @Log("外借报表")
    @GetMapping("/listLendMsg")
    public Object listLendMsg(String begin, String end, Integer status, String reason,
                              @RequestParam("tableId") Integer tableId,
                              @RequestParam(value = "pageNo", defaultValue = "1") Long pageNo,
                              @RequestParam(value = "pageSize", defaultValue = "10") Long pageSize) {
        Page<ArchLendRecord> page = new Page<>(pageNo, pageSize);
        Page<Map<String, Object>> res = archTemplateService.listLendMsg(page, tableId, begin, end, status, reason);
        return Result.OK(res);
    }

    /**
     * 遗失
     *
     * @param msgs
     * @return
     */
    @Log("遗失")
    @PostMapping("/loseData")
    public Object loseData(@Validated @RequestBody List<LendNotReturnMsg> msgs) {
        archTemplateService.loseData(msgs);
        return Result.OK("操作成功");
    }

    /**
     * 归还
     *
     * @return
     */
    @Log("归还")
    @PostMapping("/returnData")
    public Object returnData(@RequestParam("name") String name,
                             @Validated @RequestBody List<LendNotReturnMsg> msgs) {
        archTemplateService.returnData(name, msgs);
        return Result.OK("操作成功");
    }

    /**
     * 通过id获取外借未归还记录
     *
     * @param ids
     * @return
     */
    @GetMapping("/listLendNotReturnMsgByIds")
    public Object listLendNotReturnMsgByIds(@RequestParam("ids") String ids) {
        Assert.isTrue(StringUtils.isNotBlank(ids), "id不能为空");
        List<String> strings = Arrays.asList(ids.split(","));
        List<LendNotReturnMsg> res = archTemplateService.listLendNotReturnMsgByIds(strings);
        return Result.OK(res);
    }

    /**
     * 外借未归还信息
     *
     * @param lendNum  借阅卡号
     * @param lendName 借阅人
     * @param lendId   身份证
     * @param name     档案名称
     * @param sn       档案条码
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("/listLendNotReturnMsg")
    public Object listLendNotReturnMsg(String lendNum, String lendName, String lendId, String name, String sn,
                                       @RequestParam(value = "pageNo", defaultValue = "1") Long pageNo,
                                       @RequestParam(value = "pageSize", defaultValue = "10") Long pageSize) {
        Page<ArchLendRecord> page = new Page<>(pageNo, pageSize);
        Page<LendNotReturnMsg> res = archTemplateService.listLendNotReturnMsg(page, lendName, lendNum, lendId, name, sn);
        return Result.OK(res);
    }

    /**
     * 统计数据
     * 总列数 & 总容量 & 档案数 & 在库量 & 出库量 & 待上架
     *
     * @return
     */
    @GetMapping("/statisticData")
    public Object statisticData() {
        Map<String, Object> res = archTemplateService.statisticData();
        return Result.OK(res);
    }

    /**
     * 移动数据到指定架体
     *
     * @param frameId
     * @param tableId
     * @param boxCode
     * @param boxTitle
     * @param datas
     * @return
     */
    @Log("转移档案到指定架体")
    @PostMapping("/moveData")
    public Object moveData(@RequestParam("frameId") Integer frameId,
                           @RequestParam("tableId") Integer tableId,
                           @RequestParam("boxCode") String boxCode,
                           @RequestParam("boxTitle") String boxTitle,
                           @RequestBody List<Map<String, Object>> datas) {
        archTemplateService.moveDataToFrame(frameId, tableId, boxCode, boxTitle, datas);
        return Result.OK("转移成功");
    }

    /**
     * 彻底删除回收站数据
     *
     * @param archRecycles
     * @return
     */
    @Log("删除回收站数据")
    @DeleteMapping("/completeDeleteData")
    public Object completeDeleteData(@Validated @RequestBody List<ArchRecycle> archRecycles) {
        archTemplateService.completeDeleteData(archRecycles);
        return Result.OK("删除成功");
    }

    /**
     * 恢复回收站数据
     *
     * @param archRecycles
     * @return
     */
    @Log("恢复回收站数据")
    @PostMapping("/recoverRecycleData")
    public Object recoverRecycleData(@Validated @RequestBody List<ArchRecycle> archRecycles) {
        archTemplateService.recoverRecycleData(archRecycles);
        return Result.OK("恢复成功");
    }

    /**
     * 通过
     *
     * @param ids
     * @return
     */
    @GetMapping("listRecycleDataByIds")
    public Object listRecycleDataByIds(@RequestParam("ids") String ids) {
        Assert.isTrue(StringUtils.isNotBlank(ids), "id不能为空");
        List<ArchRecycle> res = archRecycleMapper.selectBatchIds(Arrays.asList(ids.split(",")));
        return Result.OK(res);
    }

    /**
     * 分页查询回收站数据
     *
     * @param pageNo
     * @param pageSize
     * @param sn
     * @param name
     * @return
     */
    @GetMapping("/pageRecycleData")
    public Object pageRecycleData(String sn, String name,
                                  @RequestParam(value = "pageNo", defaultValue = "1") Integer pageNo,
                                  @RequestParam(value = "pageSize", defaultValue = "10") Integer pageSize) {
        Page<ArchRecycle> page = new Page<>(pageNo, pageSize);
        archRecycleMapper.selectPage(page, new LambdaQueryWrapper<ArchRecycle>()
                .like(StringUtils.isNotBlank(sn), ArchRecycle::getSn, sn)
                .like(StringUtils.isNotBlank(name), ArchRecycle::getName, name));
        return Result.OK(page);
    }

    /**
     * 销毁档案数据
     *
     * @param datas
     * @return
     */
    @Log("销毁档案数据")
    @Transactional
    @DeleteMapping("/destroyData/{tableId}")
    public Object destroyData(@PathVariable("tableId") Integer tableId,
                              @RequestBody List<Map<String, Object>> datas) {
        archTemplateService.destroyData(tableId, datas);
        return Result.OK("销毁成功");
    }

    /**
     * 外借档案
     *
     * @param archLendRecord
     * @return
     */
    @Log("外借档案")
    @Transactional
    @PostMapping("/lendToUser")
    public Result<Object> lendToUser(@Validated @RequestBody ArchLendRecord archLendRecord) {
        archTemplateService.lendToUser(archLendRecord);
        return Result.OK("借阅成功");
    }

    /**
     * 外借信息 -> 总借出&当前库借出
     *
     * @param tableId
     * @return
     */
    @GetMapping("/lendMsg")
    public Result<Object> lendMsg(@RequestParam("tableId") Integer tableId) {
        String tableName = CommonUtils.getTableNameById(tableId);
        Map<String, Integer> res = archTemplateService.statisticLendMsg(tableName);
        return Result.OK(res);
    }

    /**
     * 上下架
     *
     * @param tableId
     * @param status
     * @param ids
     * @return
     */
    @Log("上下架")
    @PostMapping("/changeStatus/{tableId}/{status}")
    public Result<Object> changeStatus(@PathVariable Integer tableId,
                                       @PathVariable Integer status,
                                       @RequestBody List<String> ids) {
        String tableName = CommonUtils.getTableNameById(tableId);
        archTemplateService.updateStatus(tableName, ids, status);
        return Result.OK("更新档案状态成功");
    }

    /**
     * 全部上下架
     * @param tableId
     * @param status
     * @return
     */
    @RequestMapping("changeStatusAll/{tableId}/{status}")
    public Result<?> changeStatusAll(@PathVariable Integer tableId,
                                     @PathVariable Integer status){
        String tableName = CommonUtils.getTableNameById(tableId);
        archTemplateService.updateAllStatus(tableName,status);
        return Result.OK("更新档案状态成功");
    }
    /**
     * 保存到指定架体位置
     *
     * @param frameId
     * @param tableId
     * @param datas
     * @return
     */
    @Log("保存档案到指定架体位置")
    @PostMapping("/saveToFrame/{tableId}/{frameId}")
    public Result<Object> saveToFrame(@PathVariable Integer tableId,
                                      @PathVariable Integer frameId,
                                      @RequestBody List<Map<String, Object>> datas) {
        Boolean res = archTemplateService.saveToFrame(frameId, tableId, datas);
        if (res) {
            return Result.OK("保存成功");
        } else {
            return Result.error("保存失败");
        }
    }

    /**
     * 导出模板数据
     *
     * @param tableId
     * @param ids
     * @param response
     * @throws IOException
     * @deprecated {@link CommonController#exportExcel(List, HttpServletResponse)}
     */
    @PostMapping("/export/{tableId}")
    public void exportData(@PathVariable Integer tableId,
                           @RequestBody List<Integer> ids,
                           HttpServletResponse response) throws IOException {
        archTemplateService.exportData(tableId, ids, response);
    }

    /**
     * 档案数据导入
     *
     * @param tableId
     * @param multipartFile
     * @param response
     * @throws IOException
     */
    @Log("导入档案数据")
    @PostMapping("/importData/{tableId}")
    public void importData(@PathVariable Integer tableId,
                           @RequestParam(value = "file") MultipartFile multipartFile,
                           HttpServletResponse response) throws IOException {
        String filename = multipartFile.getOriginalFilename();
        Assert.isTrue(Objects.nonNull(filename), "文件名不存在");
        if (filename.endsWith("xls") || filename.endsWith("xlsx") || filename.endsWith("xml") || filename.endsWith("txt")) {
            archTemplateService.importData(tableId, multipartFile, response);
        } else {
            throw new RuntimeException("文件格式不正确");
        }
    }

    // /**
    //  * 通过父节点获取其下所有架体
    //  *
    //  * @param parentType
    //  * @param parentId
    //  * @return
    //  */
    // @GetMapping("/listFramesByParentId")
    // public Object listFramesByRootId(Integer parentType, Integer parentId) {
    //     List<ArchFrame> res = archFrameService.listByParentId(parentType, parentId, null);
    //     return Result.OK(res);
    // }

    // /**
    //  * 通过根节点获取指定节点类型下所有架体
    //  *
    //  * @param frameType
    //  * @param rootId
    //  * @return
    //  */
    // @GetMapping("/listFramesByFrameType")
    // public Object listFramesByFrameType(Integer frameType, Integer rootId) {
    //     List<ArchFrame> res = archFrameService.listByRootId(frameType, rootId, null);
    //     return Result.OK(res);
    // }

    /**
     * 个性化配置
     *
     * @param archPersonalizeds
     * @return
     */
    @Log("个性化配置")
    @Transactional(rollbackFor = RuntimeException.class)
    @PostMapping("/personalizeds/{tableId}")
    public Object addTemplatePersonalized(@PathVariable String tableId,
                                          @Validated @RequestBody List<ArchPersonalized> archPersonalizeds) {
        Integer userId = StpUtil.getLoginIdAsInt();
        archPersonalizedMapper.delete(new LambdaQueryWrapper<ArchPersonalized>().eq(ArchPersonalized::getTableId, tableId).eq(ArchPersonalized::getUserId, userId));
        for (ArchPersonalized archPersonalized : archPersonalizeds) {
            archPersonalized.setUserId(userId);
            archPersonalizedMapper.insert(archPersonalized);
        }
        return Result.OK("个性化配置成功");
    }

    /**
     * 获取模板表头数据
     *
     * @param tableId
     * @return
     */
    @RequestMapping("/columns/{tableId}")
    public Object listTemplateColumns(@PathVariable Integer tableId, @RequestParam Integer positionFlag) {
        List<ArchTableField> archTableFields = archTableFieldMapper.selectList(new LambdaQueryWrapper<ArchTableField>()
                .eq(ArchTableField::getTableId, tableId));
        Integer userId = StpUtil.getLoginIdAsInt();
        List<ArchPersonalized> archPersonalizeds = archPersonalizedMapper.selectList(new LambdaQueryWrapper<ArchPersonalized>()
                .eq(ArchPersonalized::getTableId, tableId).eq(ArchPersonalized::getUserId, userId));
        return Result.OK(TemplateColumnsConverter.toTemplateColumns(tableId, archTableFields, archPersonalizeds, positionFlag));
    }

    /**
     * 编辑模板数据
     *
     * @param tableId
     * @param data
     * @return
     */
    @Log("编辑档案数据")
    @FieldsCheck
    @SqlInjectCheck
    @PutMapping("/data/{tableId}")
    public Object editTemplateData(@PathVariable Integer tableId,
                                   @FieldsCheck({
                                           @FieldCheck(fieldName = "SN", check = true),
                                           @FieldCheck(fieldName = "NAME", check = true)
                                   })
                                   @SqlInjectCheck(SqlCheckEnum.KEY) @RequestBody Map<String, Object> data) {
        Assert.isTrue(data.containsKey("ID"), "缺少数据id");
        String tableName = CommonUtils.getTableNameById(tableId);
        Object id = data.get("ID");
        archTemplateService.editData(tableName, data);
        //更新上架
        frameDataService.update(new LambdaUpdateWrapper<ArchFrameData>()
                .set(ArchFrameData::getBoxCode,data.get("BOX_CODE"))
                .eq(ArchFrameData::getTableId,tableId)
                .eq(ArchFrameData::getDataId,id)
        );
        return Result.OK("编辑成功");
    }

    /**
     * 添加模板数据
     *
     * @param tableId
     * @param datas
     * @return
     */
    @Log("添加档案数据")
    @FieldsCheck
    @SqlInjectCheck
    @PostMapping("/data/{tableId}")
    public Object addTemplateData(@PathVariable Integer tableId,
                                  @FieldsCheck({
                                          @FieldCheck(fieldName = "SN", fillClass = CommonUtils.class, fillMethod = CommonUtils.GENERATE_CODE),
                                          @FieldCheck(fieldName = "NAME", check = true)
                                  })
                                  @SqlInjectCheck(SqlCheckEnum.KEY) @RequestBody List<Map<String, Object>> datas) {
        return archTemplateService.addTemplateData(tableId, datas);
    }

    /**
     * 查询模板数据
     *
     * @param tableId
     * @param map
     * @return
     */
    // @Log("查询档案数据")
    @PostMapping("/datas/{tableId}")
    public Object listTemplateData(@PathVariable Integer tableId,
                                   @RequestBody Map<String, Object> map) {
        return archTemplateService.listTemplateData(tableId, map);
//        return null;
    }

    /**
     * 添加模板字段
     *
     * @param tableId
     * @param archTableFields
     * @return
     */
    @Log("添加模板字段")
    @SqlInjectCheck
    @PostMapping("/field/{tableId}")
    public Object addTemplateField(@PathVariable("tableId") Integer tableId,
                                   @Validated @SqlInjectCheck @RequestBody List<ArchTableField> archTableFields) {
        return archTemplateService.addTemplateField(tableId, archTableFields);
    }

    /**
     * 删除模板字段
     *
     * @param tableId
     * @param archTableFields
     * @return
     */
    @Log("删除模板字段")
    @SqlInjectCheck
    @DeleteMapping("/field/{tableId}")
    public Object deleteTemplateField(@PathVariable("tableId") Integer tableId,
                                      @Validated @SqlInjectCheck @RequestBody List<ArchTableField> archTableFields) {
        archTemplateService.deleteTemplateField(tableId, archTableFields);
        return Result.OK("删除成功");
    }

    /**
     * 修改模板字段
     *
     * @param archTableFields
     * @return
     */
    @Log("修改模板字段")
    @SqlInjectCheck
    @PutMapping("/field/{tableId}")
    public Object changeTemplateField(@PathVariable("tableId") Integer tableId,
                                      @Validated @SqlInjectCheck @RequestBody List<ArchTableField> archTableFields) {
        return archTemplateService.changeTemplateField(tableId, archTableFields);
    }

    /**
     * 模板对应字段列表
     *
     * @param tableId
     * @return
     */
    @GetMapping("/fields/{tableId}")
    public Object listTemplateFields(@PathVariable Integer tableId) {
        List<ArchTableField> res = archTableFieldMapper.selectList(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
        return Result.OK(res);
    }

    /**
     * 删除模板
     *
     * @param tableId
     * @return
     */
    @Log("删除模板")
    @DeleteMapping("/{tableId}")
    public Object deleteTemplate(@PathVariable Integer tableId) {
        archTemplateService.deleteTemplate(tableId);
        return Result.OK("删除成功");
    }

    /**
     * 生成模板
     *
     * @param tableId
     * @param tableFields
     * @return
     */
    @Log("生成模板")
    @SqlInjectCheck
    @PostMapping("/generate/{tableId}")
    public Object generateTemplate(@PathVariable Integer tableId,
                                   @Validated @SqlInjectCheck @RequestBody List<ArchTableField> tableFields) {
        try {
            archTemplateService.generateTemplate(tableId, tableFields);
        } catch (Exception e) {
            e.printStackTrace();
        }
        return Result.OK("模板生成成功");
    }

    /**
     * 新增模板
     *
     * @param tableHead
     * @return
     */
    @Log("新增模板")
    @PostMapping("/addTemplate")
    public Object addTemplate(@Validated @RequestBody ArchTableHead tableHead) {
        return archTemplateService.addTemplate(tableHead);
    }

    /**
     * 库对应模板
     *
     * @param frameId
     * @return
     */
    @GetMapping("/listTemplate")
    public Object listTemplate(Integer frameId) {
        LambdaQueryWrapper<ArchTableHead> wrapper = new LambdaQueryWrapper<>();
        if (Objects.nonNull(frameId)) {
            wrapper.eq(ArchTableHead::getFrameId, frameId);
        } else {
            if (!HallServer.archUserService.isAdmin(StpUtil.getLoginIdAsInt())) {
                wrapper.in(ArchTableHead::getFrameId, frameService.getrootIdsByUserId(StpUtil.getLoginIdAsInt(), RoleEnum.READ_ONLY.getKey()));
            }
        }
        List<ArchTableHead> res = archTableHeadMapper.selectList(wrapper);
        return Result.OK(res);
    }

    /**
     * 新增库 {@link ArchFrameController#addLibrary(String)}
     *
     * @param archFrame
     * @return
     */
    @Deprecated
    @PostMapping("/addFrame")
    public Object addFrame(@RequestBody ArchFrame archFrame) {
        Integer frameId = archFrameService.addLib(archFrame);
        return Result.OK(Collections.singletonMap("frameId", frameId));
    }

    /**
     * 库列表
     *
     * @return
     */
    @GetMapping("/listFrame")
    public Object listFrame() {
        List<ArchFrame> res = archFrameService.list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameTypeConstant.LIB).in(!HallServer.archUserService.isAdmin(StpUtil.getLoginIdAsInt()), ArchFrame::getId, frameService.getrootIdsByUserId(StpUtil.getLoginIdAsInt(), RoleEnum.READ_ONLY.getKey())));
        return Result.OK(res);
    }

}
