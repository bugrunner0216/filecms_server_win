package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import cn.hutool.core.collection.CollectionUtil;
import cn.hutool.extra.pinyin.PinyinUtil;
import com.alibaba.fastjson.JSONArray;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.constant.FrameTypeConstant;
import com.nineshadow.arch.domain.FrameControlDomain;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameControl;
import com.nineshadow.arch.entity.ArchLendRecord;
import com.nineshadow.arch.entity.PositionAllNode;
import com.nineshadow.arch.enums.CommonEnum;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.PositionEnum;
import com.nineshadow.arch.enums.frame.control.FrameControlTypeEnum;
import com.nineshadow.arch.enums.template.TemplateStatusEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameControlMapper;
import com.nineshadow.arch.param.frame.control.FrameControlParam;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchLendRecordService;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.vo.*;
import com.nineshadow.arch.vo.three.FrameFlagVo;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.Assert;
import org.springframework.util.CollectionUtils;
import org.springframework.web.bind.annotation.*;

import java.util.*;
import java.util.stream.Collectors;

/**
 * 3D架体功能
 * *@Class:  ThreeDApi
 * *@author: xkn
 * *@create: 2023-05-22 10:09
 **/
//@CrossOrigin(origins = "*")
@RestController
@RequestMapping("3d")
@CrossOrigin(origins = "*", allowedHeaders = "*", methods = {RequestMethod.GET, RequestMethod.POST})
public class ThreeDApi {
    @Autowired
    private IArchFrameService archFrameService;
    @Autowired
    private IArchFrameDataService archFrameDataService;
    @Autowired
    private IArchLendRecordService archLendRecordService;
    @Autowired
    private ThirtyUtil thirtyUtil;
    @Autowired
    private IArchTemplateService templateService;
    @Autowired
    private ArchFrameControlMapper frameControlMapper;

    @Autowired
    private FrameControlDomain frameControlDomain;

    /**
     * 获取列位置
     * @param area
     * @return
     */
    @RequestMapping("getColumnPosition")
    public Result<?> getColumnPosition(@RequestParam Integer area){
        ArchFrame archFrame = archFrameService.getById(area);
        if (Objects.isNull(archFrame)){
            return Result.error("架体不存在!");
        }
        PositionAllNode allNode = new PositionAllNode(archFrame.getValueNumber());
        thirtyUtil.postForObject(CmdEnum._0xB4.toParamDto(allNode.getArea().intValue()));
        archFrame = archFrameService.getById(area);
        List<Integer> positionColumn = null;
        if (StringUtils.isNotBlank(archFrame.getPositionColumn())) {
           positionColumn = JSONArray.parseArray(archFrame.getPositionColumn(),Integer.class);
        }
        HashMap<String, Object> res = new HashMap<>();
        res.put("positionColumn", positionColumn);
        res.put("exceptionType", HallServer.AREA_EXCEPTION_MAP.get(area));
        return Result.OK("发送成功", res);
    }
    private FrameControlParam getArchFrameControl(Integer frameId){
        ArchFrameControl control = frameControlMapper.getByFrameId(frameId);
        if (Objects.isNull(control)){
            control = new ArchFrameControl();
            control.setFrameId(frameId);
        }
        FrameControlParam param = new FrameControlParam();
        BeanUtils.copyProperties(control,param);
        return param;
    }
    /**
     * 锁架
     * 对当前区域进行锁架操作，锁架状态下，当前区域无法进行开架或者闭架；
     *
     * @param area 架体id
     * @param type 状态 0-解锁 1-锁架
     * @return
     */
    @PostMapping("lock")
    public Result<?> lock(@RequestParam Integer area,@RequestParam(defaultValue = "0") Integer type) {
//        ArchFrame archFrame = archFrameService.getById(area);
//        PositionAllNode allNode = new PositionAllNode(archFrame.getValue());
//        thirtyUtil.synExecute(CmdEnum._0xB8.toParamDto(allNode.getArea().intValue()).addParam("opCode", type));
//        // 锁区
//        archFrameService.update(
//                new LambdaUpdateWrapper<ArchFrame>().eq(ArchFrame::getId, area)
//                        .set(ArchFrame::getLockFlag,type)
//        );
        FrameControlParam param = getArchFrameControl(area);
        param.setType(FrameControlTypeEnum.UNLOCK_THE_LOCK_FRAME.getKey());
        param.setLockFlag(type.byteValue());
        frameControlDomain.setSteeing(param);
        return Result.OK();
    }

    /**
     * 急停
     *
     * @param area
     * @return
     */
    @PostMapping("scram")
    public Result<?> scram(@RequestParam Integer area) {
//        ArchFrame archFrame = archFrameService.getById(area);
//        PositionAllNode allNode = new PositionAllNode(archFrame.getValue());
//        thirtyUtil.synExecute(CmdEnum._0xC3.toParamDto(allNode.getArea().intValue()));
        FrameControlParam param = getArchFrameControl(area);
        param.setType(FrameControlTypeEnum.EMERGENCY_STOP.getKey());
        param.setScramFlag((byte) 1);
        frameControlDomain.setSteeing(param);
        return Result.OK();
    }

    /**
     * 闭架
     *
     * @param area
     * @return
     */
    @PostMapping("close")
    public Result<?> close(@RequestParam Integer area) {
//        ArchFrame archFrame = archFrameService.getById(area);
//        Assert.isTrue(Objects.equals(archFrame.getLockFlag(), CommonEnum.NO.getType()), "架体处于锁架状态");
//        PositionAllNode allNode = new PositionAllNode(archFrame.getValue());
//        thirtyUtil.synExecute(CmdEnum._0xC1.toParamDto(allNode.getArea().intValue()));
//        archFrameService.update(
//                new LambdaUpdateWrapper<ArchFrame>()
//                        .and(query -> query.eq(ArchFrame::getId, area).or().eq(ArchFrame::getParentId, area))
//                        .set(ArchFrame::getOpenFlag, CommonEnum.NO.getType())
//        );
        FrameControlParam param = getArchFrameControl(area);
        param.setType(FrameControlTypeEnum.CLOSED_SHELF.getKey());
        Byte closeFlag = (byte) (Objects.equals(param.getCloseFlag(),1) ? 0 : 1);
        param.setCloseFlag(closeFlag);
        if (Objects.equals(param.getCloseFlag(),1)){
            Assert.isTrue(Objects.equals(param.getLockFlag(), CommonEnum.YES.getType()), "架体处于锁架状态");
        }
        frameControlDomain.setSteeing(param);
        return Result.OK();
    }

    /**
     * 通风
     *
     * @param area
     * @return
     */
    @PostMapping("ventilate")
    public Result<?> ventilate(@RequestParam Integer area) {
//        ArchFrame archFrame = archFrameService.getById(area);
//        PositionAllNode allNode = new PositionAllNode(archFrame.getValue());
//        thirtyUtil.synExecute(CmdEnum._0xCA.toParamDto(allNode.getArea().intValue()));
        FrameControlParam param = getArchFrameControl(area);
        param.setType(FrameControlTypeEnum.AIRY.getKey());
        param.setVentilateFlag((byte) 1);
        frameControlDomain.setSteeing(param);
        return Result.OK();
    }

    /**
     * 开架
     *
     * @param column
     * @return
     */
    @PostMapping("open")
    public Result<?> open(@RequestParam Integer column) {
        ArchFrame archFrame = archFrameService.getById(column);
        String value = archFrame.getValueNumber();
        //TODO 如果固定列是0取同级的区--done
        if (archFrame.getInsideColumnNumber().equals(0)) {
//            Integer userId = StpUtil.getLoginIdAsInt();
//            List<ArchFrame> list = archFrameService.listByParentId(archFrame.getType(), archFrame.getParentId(), userId, null, false);
//            // 同区下的最小区
//            archFrame = list.stream()
//                    .filter(Objects::nonNull)
//                    .min(Comparator.comparingInt(ArchFrame::getId))
//                    .orElseThrow(() -> new RuntimeException("未知的区"));
            ArchFrame area = archFrameService.getById(archFrame.getParentId());
            area = archFrameService.getByParentIdOrderByInsideColumnNumber(area.getParentId());
            value = area.getValueNumber();
        }
        ArchFrame frame = archFrameService.getById(archFrame.getParentId());
        // 判断是否锁架
        Assert.isTrue(Objects.equals(frame.getLockFlag(), CommonEnum.NO.getType()), "架体处于锁架状态");
        //TODO 获取最小的区赋值--done
        PositionAllNode allNode = new PositionAllNode(value);
        thirtyUtil.asynExecute(CmdEnum._0xC0.toParamDto(allNode.getArea().intValue()).addParam("rowId", archFrame.getNameNumber()));
        archFrameService.update(
                new LambdaUpdateWrapper<ArchFrame>().eq(ArchFrame::getId, column)
                        .set(ArchFrame::getOpenFlag, CommonEnum.YES.getType())
        );
        return Result.OK();
    }

    /**
     * 获取档案统计数据
     */
    @GetMapping("getTotalData")
    public Result<?> getTotalData() {
        StatisticsVo vo = new StatisticsVo();
        // 总列数
        vo.setTotal_column(archFrameService.countByType(FrameTypeConstant.ROW.intValue()));
        // 总容量
        vo.setTotal_capacity(archFrameService.sumByNum());
        // 档案量
        vo.setTotal_archive(CommonConstant.SNS.size());
        // 出库量
        vo.setTotal_outstore(archLendRecordService.count(new LambdaQueryWrapper<ArchLendRecord>().isNull(ArchLendRecord::getReturnTime)));
        // 架体数据总量
//        long num = archFrameDataService.count();
        Long num = templateService.countByTableNamesAndPositionsAndStatus(templateService.listTableNameByFrameId(null),null,TemplateStatusEnum.TO_BE_LISTED.getKey());
        // 待上架
        vo.setTotal_listed(num);
        // 在库数量
        vo.setTotal_instore(vo.getTotal_archive() - num - vo.getTotal_outstore());
        return Result.OK("获取统计数据成功", vo);
    }

    /**
     * 库房相关信息
     *
     * @param libraryId 库id
     * @return
     */
    @GetMapping("getRoomData")
    public Result<?> getRoomData(@RequestParam String libraryId){
        //所有库
        List<WarehouseVo> list = archFrameService.getRoomData(libraryId);
        if (!CollectionUtils.isEmpty(list)){
            //通过库ID查所有模板
            List<String> tableNames = HallServer.archTableHeadMapper.listTableNameByFrameId(null);//Integer.valueOf(libraryId)
            for (int i=0;i<tableNames.size();i++) {
                tableNames.set(i,PinyinUtil.getPinyin(tableNames.get(i), "_").toUpperCase());
            }
            //节id
            List<Integer> ids;
            List<String> leftRows;
            List<String> rightRows;
            //所有层级id
            List<Integer> section;
            //层信息
            List<ColumnsVo> columnIds;
            // 区域总量
            Long num;
            LayerNode layerNode;
            List<LayerNode> layerNodes;
            //组
            List<FrameControlVo> groups;
            //区
            List<FrameControlVo> areas;
            //区域数组，包含当前库下所有区域
            List<AreasVo> areasVos;
            //固定列ColumnsVo
            ColumnsVo columnsVo = null;
            for(WarehouseVo warehouseVo:list){
                //查询组
                groups = archFrameService.getAreasVoByIdAndType(warehouseVo.getId(), FrameEnum.GROUP.getKey().intValue());
                //如果没有数据，直接下一个
                if (CollectionUtils.isEmpty(groups)){
                    continue;
                }
                warehouseVo.setGroups(groups.stream().map(i->new GroupVo(i)).collect(Collectors.toList()));
                for (GroupVo group:warehouseVo.getGroups()) {
                    //查询区
                    areas = archFrameService.getAreasVoByIdAndType(group.getId(), FrameEnum.AREA.getKey().intValue());
                    // 如果没有数据，直接下一个
                    if (CollectionUtils.isEmpty(areas)) {
                        continue;
                    }
                    areasVos = areas.stream().map(i->new AreasVo(i)).collect(Collectors.toList());
                    for (AreasVo areasVo : areasVos) {
                        // 区域总列数
                        // 查询所有列的id
                        columnIds = archFrameService.getIdsByParentId(areasVo.getId());
                        if (!CollectionUtils.isEmpty(columnIds)) {
                            areasVo.setArea_column(columnIds.size());
                            //所有层级id
                            section = archFrameService.getIdsByRoomIdAndTypeAndValue(warehouseVo.getId(),FrameTypeConstant.NODE.intValue(),areasVo.getValue());
                            if (!CollectionUtils.isEmpty(section)) {
                                //通过架体id和架体全称统计下面的层节数
                                layerNode = archFrameService.getLayerNodeByRootIdAndValue(warehouseVo.getId(),areasVo.getValue());
                                //区域总节数
                                areasVo.setArea_row(layerNode.getSections());
                                //区域总层数
                                areasVo.setArea_layer(layerNode.getLayers());
                                //区域外借量
                                areasVo.setLoan(archLendRecordService.countByFrameIds(section));
                                // 区域总量
                                num = archFrameDataService.countByFrameIds(section);
                                // 区域在库量
                                areasVo.setInstore(num.intValue() - areasVo.getLoan());
                                // 当前区域所有列数组
                                for (ColumnsVo column : columnIds) {
                                    layerNodes = archFrameService.getLayerNodesByParentId(column.getId(),PositionEnum.LEFT_SIDE.getKey());
                                    leftRows = layerNodes.stream().map(LayerNode::getName).collect(Collectors.toList());
                                    // 左侧层节数
                                    column.setRow_left(leftRows.size());
                                    column.setLayer_left(layerNodes.stream().map(LayerNode::getLayers).collect(Collectors.toList()));
                                    column.setRow_left_info(layerNodes);
                                    //右侧层节数
                                    layerNodes = archFrameService.getLayerNodesByParentId(column.getId(),PositionEnum.RIGHT_SIDE.getKey());
                                    rightRows = layerNodes.stream().map(LayerNode::getName).collect(Collectors.toList());
                                    column.setRow_right(rightRows.size());
                                    column.setLayer_right(layerNodes.stream().map(LayerNode::getLayers).collect(Collectors.toList()));
                                    column.setRow_right_info(layerNodes);
                                    //获取列下所有数据
                                    ids = archFrameService.getIdsByRoomIdAndTypeAndValue(warehouseVo.getId(), FrameTypeConstant.NODE.intValue(), column.getValue());
                                    // 区档案盒数组
                                    column.setArchiveBoxs(templateService.listArchiveBoxs(column.getId(),ids,leftRows,rightRows,tableNames));
                                    // 当前列借出档案量
                                    column.setTop(archLendRecordService.countByFrameIds(ids));
                                    // 区域总量
                                    num = archFrameDataService.countByFrameIds(ids);
                                    // 当前列存放档案数量
                                    column.setBottom(num - column.getTop());
                                    // 当前档案存放占比
                                    if ((column.getBottom() - column.getTop()) <= 0L) {
                                        column.setCenter("0%");
                                    } else {
                                        column.setCenter((column.getBottom() - column.getTop()) / column.getBottom() * 100 + "%");
                                    }
                                    // TODO 固定列
                                    if (Objects.nonNull(column.getFixedColumn()) && !column.getFixedColumn().equals(0)) {
                                        areasVo.setName1(column.getName());
                                        columnsVo = column;
                                    }
                                }
                                //排除固定列
                                columnIds = columnIds.stream().filter(i->Objects.isNull(i.getFixedColumn()) || i.getFixedColumn().equals(0)).collect(Collectors.toList());
                                areasVo.setColumns(columnIds);
                            }
                        }
                    }
                    group.setAreas(areasVos);
                    //固定列
                    if (Objects.nonNull(columnsVo)) {
                        group.setFixedColumn(FixedColumnVo.builder()
                                .id(columnsVo.getId())
                                .name(columnsVo.getName())
                                .archiveBoxs(columnsVo.getArchiveBoxs())
                                .row_left(columnsVo.getRow_left()).layer_left(columnsVo.getLayer_left())
                                .row_right(columnsVo.getRow_right()).layer_right(columnsVo.getLayer_right())
                                .dynamicId(columnsVo.getDynamicId())
                                .build());
                    }
                }
            }
        }
        return Result.OK("库房相关信息", list);
    }

    /**
     * 提交统计数据
     *
     * @param vo
     * @return
     */
    @PostMapping("sendTotalData")
    public Result<?> sendTotalData(@RequestBody StatisticsVo vo) {

        return Result.OK("提交统计数据成功");
    }

    /**
     * 提交库房相关信息
     *
     * @return
     */
    @PostMapping("sendRoomData")
    public Result<?> sendRoomData(@RequestBody List<WarehouseVo> vos) {

        return Result.OK("提交库房相关信息成功");
    }

    /**
     * 获取库信息
     * @return
     */
    @GetMapping("listLibrary")
    public Result<?> listLibrary(){
        List<WarehouseVo> list = archFrameService.getRoomData(null);
        return Result.OK(list);
    }

    /**
     * 获取架体锁架开架状态
     * @param area
     * @return
     */
    @GetMapping("getFrameStatus")
    public Result<FrameFlagVo> getFrameStatus(@RequestParam Integer area){
//        ArchFrame frame = archFrameService.getById(area);
        FrameControlParam frameControl = getArchFrameControl(area);
        return Result.OK(FrameFlagVo.builder()
                .lockFlag(Objects.isNull(frameControl.getLockFlag())? 0 : frameControl.getLockFlag().intValue())
                .openFlag(Objects.isNull(frameControl.getCloseFlag()) || Objects.equals(frameControl.getCloseFlag(),1) ? 0 : 1)
                .ventilateFlag(Objects.isNull(frameControl.getVentilateFlag()) ? 0:frameControl.getVentilateFlag().intValue())
                .build());
    }

    public static void main(String[] args) {
        Byte close = new Byte(String.valueOf(1));
        Byte closeFlag = (byte) (close.equals(new Byte("1")) ? 0 : 1);
        System.out.println(closeFlag);
    }
}
