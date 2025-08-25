package com.nineshadow.arch.domain;

import cn.hutool.extra.pinyin.PinyinUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.nineshadow.arch.dto.TemplateDto;
import com.nineshadow.arch.dto.vo.UnifyQueryVo;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.PositionAllNode;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.PositionEnum;
import com.nineshadow.arch.enums.common.F5Enum;
import com.nineshadow.arch.enums.common.Ox65Enum;
import com.nineshadow.arch.mapper.ArchTableHeadMapper;
import com.nineshadow.arch.param.ox.F5Param;
import com.nineshadow.arch.param.ox.FrameRefreshDto;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.thirtypart.dto.ParamDto;
import com.nineshadow.arch.thirtypart.entity.ArchInfoOpenEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.utils.GBKUtils;
import com.nineshadow.arch.vo.LayerNode;
import com.nineshadow.arch.vo.jt.X63Vo;
import com.nineshadow.arch.vo.jt.X67Vo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.ConcurrentHashMap;
import java.util.stream.Collectors;

/**
 * 回调
 *
 * @author xkn
 * @date 2023年09月26日 12:15
 */
@Slf4j
@Service
public class CommonDomain {
    @Autowired
    private ThirtyUtil thirtyUtil;
    @Autowired
    private IArchTemplateService templateService;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private ArchTableHeadMapper tableHeadMapper;
    @Autowired
    private IArchFrameDataService frameDataService;

    /**
     * 存放上一次查询的结果
     */
    private static List<UnifyQueryVo> lastQueryList = new ArrayList<>();

    /**
     * 上次查询的节点索引
     */
    private static Integer lastIndex = 0;

    /**
     * 具体格位存放5条目录信息
     *
     * @param area      区id
     * @param queryType 请求类型
     * @param rowId     列ID
     * @param index     序号
     * @param sectionId 节
     * @param index     层
     */
    public void send0xF5(int area, int queryType, int rowId, int index, int sectionId, int layerId) {
        index -= 1;
        F5Enum f5Enum = F5Enum.getByQueryType(queryType);
        F5Param param = new F5Param();
        param.setRowId(rowId);
        param.setPageId(index);
        //TODO 先查所有的模板
//        ArchFrame frame = frameService.getByInsideColumnNumber(area, Integer.valueOf(FrameEnum.AREA.getKey()));
        ArchFrame frame = frameService.getByNameNumberAndType(area, Integer.valueOf(FrameEnum.AREA.getKey()));
        List<String> tableNames = tableHeadMapper.listTableNameByFrameId(frame.getRootId());
        CommonUtils.toPingYing(tableNames);
        //查看节信息
        frame = frameService.queryFixedColumn(frame.getId(),frame.getParentId(),rowId);
        if (Objects.isNull(frame)) {
            log.error("列不存在");
            return;
        }
        //TODO 2021-05-29 客户返回不对，不需要节的反转了
//        if(f5Enum.getPosition() == PositionEnum.LEFT_SIDE.getKey()){
//            LayerNode layerNode = frameService.getLayerNodeByIdAndType(frame.getId(), FrameEnum.COLUMN.getKey().intValue(),f5Enum.getPosition());
//            sectionId = layerNode.getSections() - (sectionId-1);
//        }
        frame = frameService.getByParentIdAndPositionAndNameAndTier(frame.getId(), f5Enum.getPosition(), sectionId, layerId);
        if (Objects.isNull(frame)) {
            log.error("层节不存在");
            return;
        }
        //查询所有节
        List<TemplateDto> list = templateService.listByTableNamesAndPosition(tableNames, frame.getId(), f5Enum.getType(), index);
        if (!CollectionUtils.isEmpty(list)) {
            list.stream().forEach(i -> i.toF5State());
            param.setIndexState(list.stream().map(TemplateDto::getStatus).collect(Collectors.toList()));
            List<String> names = list.stream().map(i -> i.getSn() + "\r\n" + i.getName()).collect(Collectors.toList());
            //GBK编码，每条不超过45字节，每条均以0结束，连续2个0则提前全部结束
//            List<String> namesByte = new ArrayList<>();
//            names.stream().forEach(i->{
//                namesByte.addAll(GBKUtils.toByteList(i));
//                namesByte.add(0);
//            });
//            namesByte.add(0);
            param.setIndexDescription(names);
            try {
                Thread.sleep(500);
                thirtyUtil.asynExecute(CmdEnum._0xF5.toParamDto(area).addParam(param));
            } catch (Exception e) {
            }
        } else {
            log.info("格位刷新未查看数据: 表名:{}-架体id:{}-查询类型:{}-分页:{}-层:{}-节-{}",tableNames,frame.getId(),f5Enum.getType(),index);
            thirtyUtil.asynExecute(CmdEnum._0xF5.toParamDto(area).addParam(param));
        }
    }

    public void unifiedQueryRequests(int area, int rowId, int queryType, List<Integer> queryData) throws InterruptedException {
//        ArchFrame frame = frameService.getByInsideColumnNumber(area, Integer.valueOf(FrameEnum.AREA.getKey())); //查询区
        ArchFrame frame = frameService.getByNameNumberAndType(area, Integer.valueOf(FrameEnum.AREA.getKey())); //查询区
        if (Objects.isNull(frame)){
            log.info("统一查询请求:{}区不存在",area);
            return;
        }
//        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<ArchFrame>();
//        queryWrapper.eq(ArchFrame::getInsideColumnNumber, rowId).eq(ArchFrame::getType, FrameEnum.COLUMN.getKey());
//        if (rowId == 0) {
//            //固定列做特殊处理
//            queryWrapper.in(ArchFrame::getParentId, frameService.listIdsByParentId(frame.getParentId()));
//        } else {
//            queryWrapper.eq(ArchFrame::getParentId, frame.getId());
//        }
//        frame = frameService.getOne(queryWrapper);
        frame = frameService.queryFixedColumn(frame.getId(),frame.getParentId(),rowId); //查询列信息
        if (Objects.isNull(frame)){
            log.info("统一查询请求:{}区{}列不存在",area,rowId);
            return;
        }
        LayerNode layerNode = frameService.getLayerNodeByIdAndType(frame.getId(), FrameEnum.COLUMN.getKey().intValue(),null);
        if (Objects.isNull(layerNode)) {
            layerNode = new LayerNode();
        }
        PositionAllNode positionAllNode = new PositionAllNode(frame.getValueNumber());
        Long count = 0L;
        Ox65Enum ox65Enum = Ox65Enum.getByType(queryType);//当前操作类型
        switch (ox65Enum) {
            case TYPE_1:
            case TYPE_2:
                //查询条件
                String query = GBKUtils.toValueByByteList(queryData);
                //查询需要查的表
                List<String> tables = tableHeadMapper.listTableNameByFrameId(null);//frame.getRootId()
                // 转换成为真正的表名
                List<String> tableNameList = tables.stream().map(i -> PinyinUtil.getPinyin(i, "_").toUpperCase()).collect(Collectors.toList());
                //根据条件的查询结果
                String name = null;
                String sn = null;
                // 根据名称查询
                if (ox65Enum.equals(Ox65Enum.TYPE_1)) {
                    name = query;
                } else {
                    // 根据条码查询
                    sn = query;
                }
                lastQueryList = templateService.listUnifyQueryVo(tableNameList, name, sn);
                // 查询不到内容特殊处理 通过0x67下发
                if (CollectionUtils.isEmpty(lastQueryList)) {
                    X67Vo vo = new X67Vo(frame.getNameNumber(), 1);
                    thirtyUtil.asynExecute(CmdEnum._0x67.toParamDto(area).addParam(vo));
                    break;
                }
                count = Long.valueOf(lastQueryList.size());
                lastIndex = 0;
                UnifyQueryVo unifyQueryVo = lastQueryList.stream().findFirst().orElse(new UnifyQueryVo());
                ArchFrame frameInfo = frameService.getById(unifyQueryVo.getPOSITION());
                thirdSend(1, area, frame, layerNode, positionAllNode, count, unifyQueryVo, frameInfo);
                break;
            case TYPE_3:
                break;
            case TYPE_4:
                break;
            case TYPE_5:
                UnifyQueryVo last = lastQueryList.get(lastIndex);
                ArchFrame lastFrame = frameService.getById(last.getPOSITION());
                templateService.open(1, lastFrame, last.getNAME(), last.getSN());
                break;
            case TYPE_6:
                if (CollectionUtils.isEmpty(lastQueryList)) {
                    break;
                }
                count = Long.valueOf(lastQueryList.size());
                UnifyQueryVo firstQueryVo = lastQueryList.get(0);
                lastIndex = 0;
                ArchFrame firstFrame = frameService.getById(firstQueryVo.getPOSITION());
                thirdSend(1, area, frame, layerNode, positionAllNode, count, firstQueryVo, firstFrame);
                break;
            case TYPE_7:
                if (CollectionUtils.isEmpty(lastQueryList)) {
                    break;
                }
                count = Long.valueOf(lastQueryList.size());
                //  上次查询的上一页，如果是0则查本身
                int preIndex = Optional
                        .ofNullable(lastIndex)
                        .filter(i -> i > 0)
                        .map(i -> {
                            lastIndex = lastIndex - 1;
                            return i - 1;
                        })
                        .orElse(0);
                UnifyQueryVo preQueryVo = lastQueryList.get(preIndex);
                ArchFrame preFrame = frameService.getById(preQueryVo.getPOSITION());
                thirdSend(preIndex + 1, area, frame, layerNode, positionAllNode, count, preQueryVo, preFrame);
                break;
            case TYPE_8:
                if (CollectionUtils.isEmpty(lastQueryList)) {
                    break;
                }
                count = Long.valueOf(lastQueryList.size());
                // 上次查询的下一页,如果是最后一页则查询本身
                int nextIndex = Optional
                        .ofNullable(lastIndex)
                        .filter(i -> i < lastQueryList.size() - 1)
                        .map(i -> {
                            lastIndex = lastIndex + 1;
                            return i + 1;
                        })
                        .orElse(lastQueryList.size() - 1);
                UnifyQueryVo nextQueryVo = lastQueryList.get(nextIndex);
                ArchFrame nextFrame = frameService.getById(nextQueryVo.getPOSITION());
                thirdSend(nextIndex + 1, area, frame, layerNode, positionAllNode, count, nextQueryVo, nextFrame);
                break;
            case TYPE_9:
                if (CollectionUtils.isEmpty(lastQueryList)) {
                    break;
                }
                count = Long.valueOf(lastQueryList.size());
                UnifyQueryVo lastQueryVo = lastQueryList.get(lastQueryList.size() - 1);
                log.info("最后一页数据,{}",lastQueryVo.getPOSITION());
                lastFrame = frameService.getById(lastQueryVo.getPOSITION());
                lastIndex = lastQueryList.size() - 1;
                thirdSend(lastQueryList.size(), area, frame, layerNode, positionAllNode, count, lastQueryVo, lastFrame);
            case TYPE_10:
            case TYPE_11: {
                List<Integer> ids = frameService.listIdByParentIdAndPosition(frame.getId(), Ox65Enum.TYPE_10.equals(ox65Enum) ? PositionEnum.LEFT_SIDE.getKey() : PositionEnum.RIGHT_SIDE.getKey());
                layerNode = frameService.getLayerNodeByIdAndType(frame.getId(), FrameEnum.COLUMN.getKey().intValue(),Ox65Enum.TYPE_10.equals(ox65Enum) ? 0 : 1);
                //查询需要查的表
                List<String> tableName = tableHeadMapper.listTableNameByFrameId(null);
                // 转换成为真正的表名
                List<String> tableNames = tableName.stream().map(i -> PinyinUtil.getPinyin(i, "_").toUpperCase()).collect(Collectors.toList());

//                count = frameDataService.countByFrameIds(ids);
                //该侧第1节各层，该侧第2节各层...每个数据占2个字节
                List<FrameRefreshDto> layerDetail = new ArrayList<>();
                ids.stream().forEach(i -> {
                    layerDetail.add(FrameRefreshDto.builder()
                                    .inTheLibrary(templateService.countByTableNamesAndPositionAndStatus(tableNames,i,0))
                                    .lend(templateService.countByTableNamesAndPositionAndStatus(tableNames,i,2))
                            .build());
                });
                int countNum = layerNode.getLayers() * layerNode.getSections() - ids.size();
                if (countNum > 0) {
                    for (int i = 0; i < countNum; i++) {
                        layerDetail.add(FrameRefreshDto.builder().inTheLibrary(0l).lend(0l).build());
                    }
                }
                List<FrameRefreshDto> layerDetailCopy = layerDetail;
                //TODO 左侧特殊处理
                if (Ox65Enum.TYPE_10.equals(ox65Enum)){
                    layerDetailCopy = new ArrayList<>();
                    for (int i=layerDetail.size();i >= 0;i-=layerNode.getLayers()) {
                        int startIndex = Math.max(i - layerNode.getLayers(), 0);
                        layerDetailCopy.addAll(layerDetail.subList(startIndex,i));
                    }
                }
                Long lend = 0L;
                for (FrameRefreshDto copy:layerDetailCopy) {
                    count+=copy.getInTheLibrary();
                    lend+=copy.getLend();
                }
                //发送在库和借出
                X63Vo vo = X63Vo.builder()
                        .rowId(rowId)
                        .fileDataType(Ox65Enum.TYPE_10.equals(ox65Enum) ? 0 : 1)
                        .count(count)
                        .layerCount(layerNode.getLayers())
                        .sectionCount(layerNode.getSections())
                        .layerDetail(layerDetailCopy.stream().map(FrameRefreshDto::getInTheLibrary).collect(Collectors.toList()))
                        .build();
                //查每个节
                thirtyUtil.asynExecute(CmdEnum._0x63.toParamDto(area).addParam(vo));
                //发送借出
                vo.setCount(lend);
                vo.setFileDataType(Ox65Enum.TYPE_10.equals(ox65Enum) ? 2 : 3);
                vo.setLayerDetail(layerDetailCopy.stream().map(FrameRefreshDto::getLend).collect(Collectors.toList()));
                Thread.sleep(3000);
                thirtyUtil.asynExecute(CmdEnum._0x63.toParamDto(area).addParam(vo));
                break;
            }
        }
    }

    private void thirdSend(int index, int area, ArchFrame frame, LayerNode layerNode, PositionAllNode positionAllNode, Long count, UnifyQueryVo nextQueryVo, ArchFrame nextFrame) {
        ArchInfoOpenEntity nextArchOpenEntity = ArchInfoOpenEntity.builder()
                .index(index)//当前序号
                //节号及层号信息将不会使用
                .rowId(frame.getNameNumber())
                .sectionId(positionAllNode.getSection())
                .layerId(positionAllNode.getLayer())
                .sectionCount(layerNode.getSections())
                .layerCount(layerNode.getLayers())
                .filePosition(Objects.isNull(nextFrame)?"未上架":nextFrame.getValue())//位置
                .fileIndex(nextQueryVo.getSN())//档案号
                .fileData(nextQueryVo.getNAME())//名称
                .totalCount(count)
                .build();
        thirtyUtil.asynExecute(CmdEnum._0x65.toParamDto(area).addParam(nextArchOpenEntity));
    }
}
