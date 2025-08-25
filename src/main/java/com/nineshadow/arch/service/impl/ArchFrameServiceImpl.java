package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import cn.hutool.core.collection.CollectionUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.constant.FrameTypeConstant;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.*;
import com.nineshadow.arch.exception.AuthException;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameDataMapper;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchFrameSettingService;
import com.nineshadow.arch.service.IArchUserFrameService;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.vo.*;
import com.nineshadow.arch.vo.frame.NameNumberVo;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.task.TaskExecutor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import javax.annotation.Resource;
import java.util.*;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Slf4j
@Service
public class ArchFrameServiceImpl extends ServiceImpl<ArchFrameMapper, ArchFrame> implements IArchFrameService {

    @Autowired
    private IArchUserFrameService userFrameService;
    @Resource
    private IArchFrameSettingService archFrameSettingService;
    @Resource
    private ArchFrameDataMapper archFrameDataMapper;
    @Autowired
    private TaskExecutor taskExecutor;

    @Override
    public Integer addLib(ArchFrame archFrame) {
        archFrame.setType(FrameTypeConstant.LIB);
        this.baseMapper.insert(archFrame);
        return archFrame.getId();
    }

    @Override
    public List<ArchFrame> listByParentId(int parentType, Integer parentId, Integer userId, Integer sortType, Boolean setting) {
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getType, parentType + 1)
                .eq(ArchFrame::getParentId, parentId);
        List<Integer> ids = null;
        if (parentType + 1 <= FrameEnum.COLUMN.getKey().intValue() && !StpUtil.getRoleList(userId).contains(GeneralEnum.ADMIN.getKey())) {
            //TODO 扩展 type用in
            ids = baseMapper.getIdsByUserId(userId, RoleEnum.READ_ONLY.getKey());
            query.in(ArchFrame::getId, ids);
        }
        List<ArchFrame> archFrames = this.baseMapper.selectList(query);
        List<Integer> finalIds = ids;
        archFrames.parallelStream().forEach(i -> {
            recurAddChildArchFrame(i, userId, finalIds, sortType);
            if (setting) {
                handleFrameCode(i);
            }
//            log.info(archFrames.toString());
        });
        return archFrames;
    }

    @Override
    public List<ArchFrame> listByParentId(Integer parentId){
        return list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId,parentId));
    }
    private void handleFrameCode(ArchFrame frame) {
        if (frame.getType() == null) {
            // 获取列下面所有层节
            List<ArchFrame> archFrames = frame.getArchFrames();
            if (archFrames == null || archFrames.isEmpty()) return;
//            Collections.sort(archFrames);
            for (int i = 0; i < archFrames.size(); i++) {
                ArchFrame archFrame = archFrames.get(i);
                PositionAllNode allNode = new PositionAllNode(archFrame.getValueNumber());
                archFrame.setCode(String.format(
                        "%03d%02d%02d%02d",
                        allNode.getArea(),
                        allNode.getColumn(),
                        allNode.getLayer(),
                        i
                ));
//                updateById(archFrame);
            }
//            taskExecutor.execute(() -> updateBatchById(archFrames));
        } else if (frame.getType() < FrameEnum.NODAL_LAYER.getKey()) {
            frame.getArchFrames().forEach(this::handleFrameCode);
        }
    }

    @Override
    public List<ArchFrame> listByRootId(int frameType, Integer rootId, Integer userId) {
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getRootId, rootId)
                .eq(ArchFrame::getType, frameType);
        List<Integer> ids = null;
        if (frameType + 1 <= FrameEnum.COLUMN.getKey().intValue() && !StpUtil.getRoleList(userId).contains(GeneralEnum.ADMIN.getKey())) {
            ids = baseMapper.getIdsByUserId(userId, RoleEnum.READ_ONLY.getKey());
            query.in(ArchFrame::getId, ids);
        }
        List<ArchFrame> archFrames = this.baseMapper.selectList(query);
        //只显示用户拥有权限的数据
        List<Integer> finalIds = ids;
        archFrames.stream().parallel().forEach(i -> {
            recurAddChildArchFrame(i, userId, finalIds, null);
        });
        if (FrameEnum.AREA.getKey().intValue() == frameType) {
            addShareFixedColumn(archFrames);
        }
        return archFrames;
    }

    @Override
    public ArchFrame getByName(String name, Integer type) {
        return baseMapper.getByName(name, type);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public ArchFrame addLibrary(String name) {
        //TODO 库
        ArchFrame frame = new ArchFrame();
        frame.setType(FrameEnum.LIBRARY.getKey());
        frame.setName(name);
        frame.setValue(name);
        frame.setValueNumber(name);
        save(frame);
//        addLibraryGroup(frame);
        return frame;
    }

    /**
     * 添加库下的层节
     *
     * @param frame
     */
    @Transactional
    public void addLibraryGroup(ArchFrame frame) {
        ArchFrame group;
        ArchFrame area;
        // 默认组下第一个列为固定列
        for (int i = 1; i < 2; i++) {
            //TODO 组
            group = new ArchFrame();
            group.setRootId(frame.getId());
            group.setType(FrameEnum.GROUP.getKey());
            group.setName(i + FrameEnum.GROUP.getValue());
            group.setValue(frame.getValue() + "-" + group.getName());
            group.setParentId(frame.getId());
            save(group);
            Integer areaNum = getInsideColumnNumberByType(FrameEnum.AREA.getKey().intValue());
            for (int j = 1; j < 3; j++) {
                //TODO 区
                area = new ArchFrame();
                area.setFixedColumn(FixedColumnEnum.NO.getType());
                area.setRootId(frame.getId());
                area.setType(FrameEnum.AREA.getKey());
                area.setParentId(group.getId());
                area.setName(areaNum + j + FrameEnum.AREA.getValue());
                area.setValue(group.getValue() + "-" + area.getName());
                //第一个区列默认为固定列
                area.setFixedColumn(j == 1 ? FixedColumnEnum.EXCLUDE.getType() : FixedColumnEnum.NO.getType());
                area.setInsideColumnNumber(areaNum + j);
                save(area);
                if (j == 1) {
                    ArchFrameSetting archFrameSetting = archFrameSettingService.getByFrameId(null);
                    ArchFrameRoomSetting setting = HallServer.frameRoomSettingService.getByFrameId(frame.getRootId());
                    for (int k = 0; k < archFrameSetting.getColumns(); k++) {//更具配置增加列
                        if (j == 1 && k == 0) {
                            //第一个区下第一个列默认为固定列
                            area.setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
                        } else {
                            //第一个区下第一个列默认为固定列
                            area.setFixedColumn(FixedColumnEnum.NO.getType());
                        }
                        addFrame(area, FrameEnum.COLUMN.getKey().intValue(), null, null, archFrameSetting, null,setting,archFrameSetting.getNodeOrder().equals(0));
                    }
                }
            }
            //设置内部列号
            setInternalColumnNumber(group.getId());
        }
    }

    private Integer getInsideColumnNumberByType(Integer type) {
        Integer num = baseMapper.getInsideColumnNumberByType(type);
        if (Objects.isNull(num)) {
            num = 0;
        }
        return num;
    }

    /**
     * 设置内部列号
     *
     * @param groupId 小组id
     */
    @Override
    public void setInternalColumnNumber(Integer groupId) {
        List<ArchFrame> areas = getByParentId(groupId);
        if (areas.size() == 2) {
            areas.stream().forEach(i -> {
                updateInsideColumnNumber(i.getId());
            });
        }
    }

    @Override
    public ArchFrame getByInsideColumnNumber(Integer insideColumnNumber, Integer type) {
        return baseMapper.getByInsideColumnNumber(insideColumnNumber, type);
    }

    @Override
    public List<NameNumberVo> getNamesByParentId(Integer parentId, Integer position, Integer num) {
        return baseMapper.getNamesByParentId(parentId, position, num);
    }

    @Override
    public List<LayerNode> getLayerNodesByParentId(Integer parentId, Integer position) {
        return baseMapper.getLayerNodesByParentId(parentId, position);
    }

    @Override
    public Integer getGroupIdByFrameId(Integer frameId) {
        ArchFrame frame = getById(frameId);
        while (Objects.nonNull(frame) && Objects.nonNull(frame.getParentId())) {
            if (FrameEnum.GROUP.getKey().equals(frame.getType())) {
                return frameId;
            } else if (FrameEnum.AREA.getKey().equals(frame.getType())) {
                return frame.getParentId();
            } else {
                frame = getById(frame.getParentId());
                if (!FrameEnum.GROUP.getKey().equals(frame.getType())) {
                    return getGroupIdByFrameId(frame.getParentId());
                }
            }
        }
        return null;
    }

    @Override
    public List<String> getLayersByParentIdAndPosition(Integer parentId, Integer position) {
        List<String> list = baseMapper.getLayersByParentIdAndPosition(parentId, position);
        if (Objects.isNull(list)) {
            list = new ArrayList<>();
        }
        return list;
    }

    @Override
    public ArchFrame getByParentIdAndPositionAndNameAndTier(Integer parentId, Integer position, Integer nameNumber, Integer tierNumber) {
        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ArchFrame::getParentId, parentId);
        queryWrapper.eq(ArchFrame::getPosition, position);
        queryWrapper.eq(ArchFrame::getNameNumber, nameNumber);
        queryWrapper.eq(ArchFrame::getTierNumber, tierNumber);
        queryWrapper.last("limit 1");
        return getOne(queryWrapper);
    }

    @Override
    public List<Integer> listIdByParentIdAndPosition(Integer parentId, Integer position) {
        return baseMapper.listIdByParentIdAndPosition(parentId, position);
    }

    @Override
    public List<ArchFrame> listByInsideColumnNumber(Integer rowId) {
        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<>();
        queryWrapper.eq(ArchFrame::getInsideColumnNumber, rowId);
        return this.list(queryWrapper);
    }

    @Override
    public ArchFrame getByParentIdOrderByInsideColumnNumber(Integer parentId) {
        return getOne(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, parentId).orderByAsc(ArchFrame::getNameNumber).last("limit 1"));
    }

    @Override
    public ArchFrame queryFixedColumn(Integer parentId, Integer superParentId, int rowId) {
        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<ArchFrame>();
        queryWrapper.eq(ArchFrame::getNameNumber, rowId).eq(ArchFrame::getType, FrameEnum.COLUMN.getKey());
        if (rowId == 0) {
            //固定列做特殊处理
            queryWrapper.in(ArchFrame::getParentId, listIdsByParentId(superParentId));
        } else {
            queryWrapper.eq(ArchFrame::getParentId, parentId);
        }
        queryWrapper.last("limit 1");
        return getOne(queryWrapper);
    }

    /**
     * 添加列顺序
     *
     * @param areaId 区id
     */
    private void updateInsideColumnNumber(Integer areaId) {
        int num = 1;
        List<ArchFrame> column = list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, areaId).eq(ArchFrame::getType, FrameEnum.COLUMN.getKey()).eq(ArchFrame::getFixedColumn, FixedColumnEnum.NO.getType()).orderByAsc(ArchFrame::getInsideColumnNumber, ArchFrame::getName));
        if (column != null && !column.isEmpty()) {
            column.parallelStream().forEach(i -> {
                if (Objects.isNull(i.getInsideColumnNumber())) {
                    i.setInsideColumnNumber(CommonUtils.extraNum(i.getName()).intValue());
                }
            });
            Collections.sort(column, Comparator.comparing(ArchFrame::getInsideColumnNumber));
            for (ArchFrame vo : column) {
                vo.setInsideColumnNumber(num);//设置内部列号
                vo.setNameNumber(num);
                num++;
            }
            updateBatchInsideColumnNumberById(column);
        }
    }

    /**
     * 修改下级数字全名称
     *
     * @param frames
     */
    public void updateBatchInsideColumnNumberById(List<ArchFrame> frames) {
        frames.stream().forEach(i -> {
            List<ArchFrame> list = listByParentIdAndType(i.getId(), i.getType() + 1);
            list.parallelStream().forEach(l -> {
                l.setValueNumber(i.getValueNumber()
                        + "-" +
                        (l.getType().equals(FrameEnum.NODAL_LAYER.getKey())
                                ? l.getNameNumber() + "-" + l.getTierNumber()
                                : l.getNameNumber())
                );

            });
            if (!CollectionUtils.isEmpty(list) && i.getType() < FrameEnum.NODAL_LAYER.getKey()) {
                updateBatchInsideColumnNumberById(list);
            }
        });
        updateBatchById(frames);
    }

    /**
     * 添加架体，加事务
     * @param frame    上级id
     * @param type     架体类型
     * @param framType 层级顺序
     * @param name
     * @param archFrameSetting 库房配置
     * @param position
     */
    @Override
    @Transactional(rollbackFor = Exception.class)
    public void addFrameTransactional(ArchFrame frame, Integer type, Integer framType, String name, ArchFrameSetting archFrameSetting, Integer position) {
        addFrame(frame,type,framType,name,archFrameSetting,position,null,true);
    }

    /**
     * 添加架体
     * @param frame    上级id
     * @param type     架体类型
     * @param framType 层级顺序
     * @param name
     * @param archFrameSetting 库房配置
     * @param position
     */
    @Override
//    @Transactional(rollbackFor = Exception.class)
    public void addFrame(ArchFrame frame, Integer type, Integer framType, String name, ArchFrameSetting archFrameSetting, Integer position,ArchFrameRoomSetting setting,Boolean columnReorder) {
        if (Objects.isNull(archFrameSetting)) {
//            archFrameSetting = archFrameSettingService.getByUserId(StpUtil.getLoginIdAsInt());
            archFrameSetting = archFrameSettingService.getByFrameId(getGroupIdByFrameId(frame.getId()));
        }
        if (Objects.isNull(setting)) {
            setting = HallServer.frameRoomSettingService.getByFrameId(frame.getRootId());
        }
        ArchFrame obj = new ArchFrame();
        Long data = getTheLatestData(frame.getId(), name, null, position, true) + 1;
        if (type.equals(FrameEnum.NODAL_LAYER.getKey().intValue())) {
            obj.setRootId(frame.getRootId());
            obj.setParentId(frame.getId());
            obj.setType(type.byteValue());
            if (Objects.isNull(position) && archFrameSetting.getFaceType().equals(FaceTypeEnum.DOUBLE_SIDED_CABINET.getKey())) {
                position = PositionEnum.LEFT_SIDE.getKey();
            }
            obj.setPosition(Objects.nonNull(position) ? position : archFrameSetting.getFaceType() - 1);
            if (framType.equals(0)) {
                obj.setName(archFrameSetting.getNameByPosition(obj.getPosition()) +  data + setting.getKnob());
                obj.setNameNumber(data.intValue());
                for (int i = 1; i <= archFrameSetting.getLayer(); i++) {//archFrameSetting.getNode()
                    obj.setId(null);
                    obj.setTier(i + setting.getStorey());
                    obj.setInsideColumnNumber(Integer.valueOf("" + data + i));
                    obj.setTierNumber(i);
                    obj.setNum(archFrameSetting.getNum());
                    obj.setCode(UUID.randomUUID().toString());
                    obj.setValue(frame.getValue() + "-" + obj.getName() + "-" + obj.getTier());
                    obj.setValueNumber(frame.getValueNumber() + "-" + PositionEnum.getMsgByKey(obj.getPosition()) + obj.getNameNumber() + "-" + obj.getTierNumber());
                    save(obj);
                }
            } else {
                obj.setId(null);
                data = getTheLatestData(frame.getId(), null, name, position, true) + 1;
//                obj.setName(PositionEnum.getMsgByKey(obj.getPosition()) + data + "节");
                obj.setName(archFrameSetting.getNameByPosition(obj.getPosition()) + data + setting.getKnob());
                obj.setNameNumber(data.intValue());
                obj.setTier(name);
                obj.setTierNumber(baseMapper.getTierNumberByTierAndParentId(name,frame.getId()));
                obj.setInsideColumnNumber(Integer.valueOf("" + data + obj.getTierNumber()));
                obj.setValueNumber(frame.getValueNumber() + "-" + PositionEnum.getMsgByKey(obj.getPosition()) + obj.getNameNumber() + "-" + obj.getTierNumber());
                obj.setValue(frame.getValue() + "-" + obj.getName() + "-" + obj.getTier());
                obj.setNum(archFrameSetting.getNum());
                obj.setCode(UUID.randomUUID().toString());
                save(obj);
            }
            //重新排序
            if (columnReorder) {
                columnReorder(frame, archFrameSetting, setting);
            }
            /*obj.setName("右" + data + "节");
            obj.setRootId(frame.getRootId());
            obj.setParentId(frame.getId());
            obj.setType(type.byteValue());
            if (framType.equals(0)) {
                for (int i = 1; i < 7; i++) {//archFrameSetting.getNode()
                    obj.setId(null);
                    obj.setTier(i + "层");
                    obj.setNum(archFrameSetting.getNum());
                    obj.setCode(UUID.randomUUID().toString());
                    obj.setValue(frame.getValue() + "-" + obj.getName() + "-" + obj.getTier());
                    save(obj);
                }
            } else {
                obj.setId(null);
                obj.setTier(name);
                obj.setValue(frame.getValue() + "-" + obj.getName() + "-" + obj.getTier());
                obj.setNum(archFrameSetting.getNum());
                obj.setCode(UUID.randomUUID().toString());
                save(obj);
            }*/
        } else {
            if (type.equals(FrameEnum.COLUMN.getKey().intValue())) {
                int nameData = data.intValue();
                obj.setRootId(frame.getRootId());
                obj.setParentId(frame.getId());
                obj.setType(type.byteValue());
                obj.setFixedColumn(frame.getFixedColumn());
                if (!obj.getFixedColumn().equals(FixedColumnEnum.NO.getType())) {//固定列设置为0
                    obj.setInsideColumnNumber(0);
                } else {
                    nameData += 1;
                    obj.setInsideColumnNumber(data.intValue());
                }
                obj.setName( nameData + setting.getCols());
                obj.setValue(frame.getValue() + "-" + obj.getName());
                obj.setNameNumber(obj.getInsideColumnNumber());
                obj.setValueNumber(frame.getValueNumber() + "-" + obj.getNameNumber());
                obj.setFaceType(archFrameSetting.getFaceType());
                save(obj);
                int num = archFrameSetting.getNode();
                if (obj.getFaceType().equals(FaceTypeEnum.DOUBLE_SIDED_CABINET.getKey())) {
                    num = num * 2;
                }
                for (int i = 0; i < num; i++) {
                    addFrame(obj, type + 1, 0, name, archFrameSetting, obj.getFaceType().equals(FaceTypeEnum.DOUBLE_SIDED_CABINET.getKey()) ? i % 2 : obj.getFaceType() - 1,setting,false);//创建一个节6个层
                }
                //重新排序
                columnReorder(obj,archFrameSetting,setting);
            }
        }
    }

    /**
     * 根据规则对名称进行重新排序
     * @param frame         列内容
     * @param frameSetting  团体设置
     * @param roomSetting   库房设置
     */
    @Override
    public void columnReorder(ArchFrame frame,ArchFrameSetting frameSetting,ArchFrameRoomSetting roomSetting){
        if (Objects.isNull(frameSetting) || Objects.isNull(roomSetting) || Objects.isNull(frame) || !frame.getType().equals(FrameEnum.COLUMN.getKey())){
            //为空或不是列
            return;
        }
        List<ArchFrame> list = listByParentId(frame.getId());
        //获取下面所有的层
        List<NameNumberVo> names = baseMapper.getTiersByParentId(frame.getId(),null,100);
        //先改层
        if (frameSetting.getStoreyNameOrder().equals(1)){
            //升序排列
            Collections.sort(names,Comparator.comparing(NameNumberVo::getNameNumber));
        }
        //更新层
        for (int i = 1;i<=names.size();i++) {
            for (ArchFrame archFrame:list) {
                if (names.get(i-1).getNameNumber().equals(archFrame.getTierNumber())) {
                    archFrame.setTier(i + roomSetting.getStorey());
                }
            }
        }
        //获取左节的最后一个
        Long num = 0L;
        //获取右节
        names = baseMapper.getNamesByParentId(frame.getId(),PositionEnum.RIGHT_SIDE.getKey(),100);
        //获取左节
        List<NameNumberVo> liftNames = baseMapper.getNamesByParentId(frame.getId(),PositionEnum.LEFT_SIDE.getKey(),100);
        //升序排列
        Collections.sort(names,Comparator.comparing(NameNumberVo::getNameNumber));
        if (!frameSetting.getNodeOrder().equals(0)) {
            //升序排列
            Collections.sort(liftNames,Comparator.comparing(NameNumberVo::getNameNumber));
        }
//        else {
            //getTheLatestData(frame.getId(), null, null, PositionEnum.LEFT_SIDE.getKey(), true);
//            num = (long) liftNames.size();
//        }
        if (StringUtils.isBlank(frameSetting.getLeftName()) || StringUtils.isBlank(frameSetting.getRightName())){
            num = (long) liftNames.size();
        }
        updateNames(list, names, PositionEnum.RIGHT_SIDE.getKey(), num,frameSetting,roomSetting);
        updateNames(list, liftNames, PositionEnum.LEFT_SIDE.getKey(), 0L,frameSetting,roomSetting);
        updateValues(list, frame);
        updateBatchById(list);
    }
    // 更新名字的方法
    private void updateNames(List<ArchFrame> list, List<NameNumberVo> names, Integer position, Long num, ArchFrameSetting frameSetting,ArchFrameRoomSetting roomSetting) {
        for (int i = 1; i <= names.size(); i++) {
            for (ArchFrame archFrame : list) {
                if (names.get(i - 1).getNameNumber().equals(archFrame.getNameNumber()) && archFrame.getPosition().equals(position)) {
                    archFrame.setName(frameSetting.getNameByPosition(archFrame.getPosition()) + (num + i) + roomSetting.getKnob());
                }
            }
        }
    }
    // 更新值的方法
    private void updateValues(List<ArchFrame> list, ArchFrame frame) {
        list.stream().forEach(i->{
            i.setValue(frame.getValue()+"-"+i.getName()+"-"+i.getTier());
            i.setValueNumber(frame.getValueNumber()+"-"+PositionEnum.getMsgByKey(i.getPosition())+i.getNameNumber()+"-"+i.getTierNumber());
        });
    }
    @Override
    public Integer getNameNumberByNameAndParentId(String name, Integer parentId) {
        return baseMapper.getNameNumberByNameAndParentId(name,parentId);
    }

    @Override
    public ArchFrame getFixedColumnByGroupId(Integer parentId) {
        //查询列
        List<ColumnsVo> ids = baseMapper.getIdsByParentId(parentId);
        if (CollectionUtils.isEmpty(ids)){
            return null;
        }
        return getOne(new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getParentId,ids.stream().map(ColumnsVo::getId).collect(Collectors.toList()))
                .eq(ArchFrame::getType,FrameEnum.COLUMN.getIntKey())
                .eq(ArchFrame::getInsideColumnNumber,0)
                .eq(ArchFrame::getPosition,PositionEnum.MIDDLE.getKey())
                .last("limit 1")
        );
    }

    @Override
    public ArchFrame getByValueNumber(Integer type, String valueNumber) {
        return getOne(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, type).likeLeft(ArchFrame::getValueNumber, valueNumber).last("limit 1"));
    }

    @Override
    public void removeByFrame(ArchFrame frame, Boolean deleteOneself) {
        List<ArchFrame> res = listByParentId(frame.getType(), frame.getId(), StpUtil.getLoginIdAsInt(), null, false);
        if (!res.isEmpty()) {
            List<ArchFrame> list = res.stream().filter(item -> FrameEnum.NODAL_LAYER.getKey().equals(item.getType())).collect(Collectors.toList());
            if (!list.isEmpty()) {
                List<Integer> ids = list.stream().map(ArchFrame::getId).collect(Collectors.toList());
                Long count = archFrameDataMapper.selectCount(new LambdaQueryWrapper<ArchFrameData>().in(ArchFrameData::getFrameId, ids));
                if (count > 0) {
                    throw new RuntimeException("该处下存在档案数据,不可删除");
                }
            }
        }
        if (frame.getType().equals(FrameEnum.LIBRARY.getKey())) {
            remove(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getRootId, frame.getId()));
        } else {
            deleteFrame(frame.getId(), frame.getType() + 1);
        }
        if (deleteOneself) {
            removeById(frame.getId());
        }
    }

    @Override
    @Transactional
    public void updateJsonArray(List<ArchFrame> list) {
        List<Integer> ids = null;
        Boolean isAdmin = StpUtil.getRoleList().contains(GeneralEnum.ADMIN.getKey());
        //查询库下有权限的区和列
        if (!isAdmin && !CollectionUtils.isEmpty(list) && Objects.nonNull(list.get(0).getParentId())) {//获取库
            ids = getIdsByUserId(StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        }
        // 组 区 列
        // 获取组下固定列
        // 判断组下是否存在固定列
        // 判断区选中的固定列配置是否相同
        // 删除多余固定列
        list.forEach(group -> {
            List<ArchFrame> integers = new ArrayList<>();
            // 组
            List<ArchFrame> finalIds = integers;
            group.getArchFrames().forEach(area -> {
                // 区
                area.getArchFrames().forEach(column -> {
                    // 列
                    if (Objects.nonNull(column.getFixedColumn()) && column.getFixedColumn() >= CommonEnum.YES.getType()) {
                        column.setInsideColumnNumber(0);
                        column.setNameNumber(0);
                        finalIds.add(column);
                    }
                });
            });
            //
            if (integers.isEmpty()) {
                throw new RuntimeException("请设置固定列");
            }
            int fixedType;
            if (integers.size() == 1) {
                fixedType = FixedColumnEnum.EXCLUDE.getType();
            } else {
//                integers = integers.stream().distinct().collect(Collectors.toList());
                if (integers.size() > 1) {
                    // 判断区配置是否相同
                    List<LayerNode> layerNodes = integers.stream().map(id -> getLayerNodeByIdAndType(id.getId(), FrameEnum.COLUMN.getKey().intValue(),null)).collect(Collectors.toList());
                    for (int i = 0; i < layerNodes.size() - 1; i++) {
                        if (!layerNodes.get(i).equals(layerNodes.get(i + 1))) {
                            throw new RuntimeException("请先同步共用固定列的区域层节信息");
                        }
                    }
//                    update(new LambdaUpdateWrapper<ArchFrame>()
//                            .eq(ArchFrame::getId, integers.get(1))
//                            .set(ArchFrame::getFixedColumn, FixedColumnEnum.NO.getType())
//                    );
                    if (!integers.get(0).getId().equals(integers.get(1).getId())) {
                        integers.get(1).setFixedColumn(FixedColumnEnum.NO.getType());
                    }
                    // 删除其他列
                    // removeByIds(integers.subList(1,integers.size()));
                }
                fixedType = FixedColumnEnum.SHARE.getType();
            }
//            update(new LambdaUpdateWrapper<ArchFrame>()
//                    .eq(ArchFrame::getId, integers.get(0))
//                    .set(ArchFrame::getFixedColumn, fixedType)
//                    .set(ArchFrame::getInsideColumnNumber,0)
//            );
            integers.get(0).setFixedColumn(fixedType);
            integers.get(0).setInsideColumnNumber(0);
            integers.get(0).setNameNumber(0);
        });
        ArchFrame room = null;
        for (ArchFrame archFrame : list) {
            if (Objects.isNull(room)) {
                room = getById(archFrame.getParentId());
            }
            if (Objects.isNull(archFrame.getNameNumber())) {
                archFrame.setNameNumber(CommonUtils.extraNum(archFrame.getName()).intValue());
            }
            // + "-" + archFrame.getName()
            archFrame.setValue(room.getValue());
            archFrame.setValueNumber(room.getValue() + "-" + archFrame.getNameNumber());
//            archFrame.setInsideColumnNumber(CommonUtils.extraNum(archFrame.getName()).intValue());
            updateBatch(archFrame, ids, isAdmin);
            //固定列号
            setInternalColumnNumber(archFrame.getId());
        }
        updateBatchById(list);
    }

    @Override
    public List<Integer> getIdsByUserIdAndParentId(Integer userId, Integer parentId) {
        return baseMapper.getIdsByUserIdAndParentId(userId, parentId);
    }

    @Override
    public List<ArchFrame> getRoleFrameList() {
        List<ArchFrame> archFrames = this.baseMapper.selectList(new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getType, FrameEnum.GROUP.getKey()));
        archFrames.stream().parallel().forEach(i -> {
            i.setName(i.getValue());
            i.setChildren(
                    getRoleFrame(i.getId(), i.getType().intValue(), FrameEnum.COLUMN.getKey().intValue())
            );
        });
        return archFrames;
    }

    @Override
    public List<ArchFrame> getRoleFrame(Integer parentId, Integer superType, Integer endType) {
        if (superType >= endType) {//如果大于等于结束类型 直接返回
            return null;
        }
        List<ArchFrame> archFrames = this.baseMapper.selectList(new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getType, superType + 1)
                .eq(ArchFrame::getParentId, parentId));
        archFrames.stream().parallel().forEach(i -> {
            i.setName(i.getValue());
            i.setChildren(getRoleFrame(i.getId(), i.getType().intValue(), endType));
        });
        return archFrames;
    }

    @Override
    public List<Integer> getIdsByUserId(Integer userId, Integer type) {
        return baseMapper.getIdsByUserId(userId, type);
    }

    /**
     * 获取用户有权限的下级
     *
     * @param userId
     * @param type
     * @return
     */
    @Override
    public List<Integer> listIdByUserIdAndFromeId(Integer userId, Integer fromeId, Integer type) {
        List<Integer> ids = new ArrayList<>();
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>()
                .in(ArchFrame::getId, baseMapper.getIdsByUserId(userId, type));
        if (Objects.nonNull(fromeId)) {
            query.eq(ArchFrame::getRootId, fromeId);
        }
        List<ArchFrame> list = list(query);
        list.stream().parallel().forEach(i -> {
            ids.add(i.getId());
            if (i.getType().equals(FrameEnum.AREA.getKey())) {
                listIdsByParentIdAndType(ids, i.getId(), i.getType() + 1);
            }
        });
        return ids;
    }

    @Override
    public List<ArchFrame> getSubordinateByParentId(Integer parentId, Integer userId) {
        ArchFrame parert = getById(parentId);
        if (Objects.isNull(parert)) {
            return null;
        }
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, parentId);
        if (parert.getType() + 1 <= FrameEnum.COLUMN.getKey() && !StpUtil.getRoleList(userId).contains(GeneralEnum.ADMIN.getKey())) {
            query.in(ArchFrame::getId, baseMapper.getIdsByUserId(userId, RoleEnum.READ_ONLY.getKey()));
        }
        return list(query);
    }

    @Override
    public List<Integer> getrootIdsByUserId(Integer userId, Integer type) {
        List<Integer> ids = baseMapper.getrootIdsByUserId(userId, type);
        if (ids.isEmpty()) {
            ids.add(-1);
        }
        return ids;
    }

    @Override
    public Integer countByType(Integer type) {
        return baseMapper.countByType(type);
    }

    @Override
    public Integer sumByNum() {
        return baseMapper.sumByNum();
    }

    @Override
    public List<WarehouseVo> getRoomData(String libraryId) {
        return baseMapper.getRoomData(libraryId);
    }

    @Override
    public List<FrameControlVo> getAreasVoByIdAndType(Integer parentId, Integer type) {
        return baseMapper.getAreasVoByIdAndType(parentId, type);
    }

    @Override
    public List<ColumnsVo> getIdsByParentId(Integer parentId) {
        return baseMapper.getIdsByParentId(parentId);
    }

    @Override
    public List<Integer> getIdsByRoomIdAndTypeAndValue(Integer roomId, Integer type, String value) {
        return baseMapper.getIdsByRoomIdAndTypeAndValue(roomId, type, value);
    }

    @Override
    public Integer countLayerByRoomIdAndTypeAndValue(Integer roomId, Integer type, String value) {
        return baseMapper.countLayerByRoomIdAndTypeAndValue(roomId, type, value).size();
    }

    @Override
    public LayerNode getLayerNodeByIdAndType(Integer id, Integer type,Integer position) {
        ArchFrame frame = getById(id);
        if (Objects.isNull(frame) || !frame.getType().equals(type.byteValue())) {
            return null;
        }
        if (Objects.isNull(frame.getRootId())) {
            frame.setRootId(frame.getId());
        }
        return baseMapper.getLayerNodeByRootIdAndValue(frame.getRootId(), frame.getValue(),position);
    }

    @Override
    public LayerNode getLayerNodeByRootIdAndValue(Integer rootId, String value) {
        return baseMapper.getLayerNodeByRootIdAndValue(rootId, value,null);
    }

    @Override
    public List<Integer> addSupperId(List<Integer> frameIds) {
        List<ArchFrame> archFrames = list(new LambdaQueryWrapper<ArchFrame>()
                .gt(ArchFrame::getType, FrameEnum.GROUP.getKey())
                .in(ArchFrame::getId, frameIds)
        );
        archFrames.stream().forEach(i -> {
            //添加上级
            frameIds.add(i.getParentId());
            //如果是列，还需要查列上级的上级
            if (FrameEnum.COLUMN.equals(i.getType())) {
                frameIds.add(getParentIdById(i.getParentId()));
            }
        });
        return frameIds;
    }

    @Override
    public Integer getParentIdById(Integer id) {
        return baseMapper.getParentIdById(id);
    }

    @Override
    public long countByParentId(Integer id, PositionEnum positionEnum) {
        return count(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, id).eq(Objects.nonNull(positionEnum), ArchFrame::getPosition, positionEnum.getKey()));
    }

    @Override
    public List<Integer> listIdsByParentId(Integer parentId) {
        return baseMapper.listIdsByParentId(parentId);
    }

    @Override
    public ArchFrame getByIdAndType(Integer id, Integer type) {
        return baseMapper.getByIdAndType(id, type);
    }

    @Override
    public List<ArchFrame> getByParentId(Integer parentId) {
        return baseMapper.getByParentId(parentId);
    }

    @Override
    public List<ColumnConfigVo> listNotFixedColumnByParentId(Integer parentId) {
        return baseMapper.listNotFixedColumnByParentId(parentId);
    }

    @Override
    public void columnConfigVo(List<ColumnConfigVo> list, ColumnTypeEnum typeEnum) {
        for (ColumnConfigVo vo : list) {
            vo.setColumnType(typeEnum.getKey());
            columnConfigVo(vo);
        }
    }

    @Override
    public void columnConfigVo(ColumnConfigVo vo) {
        //获取左右层节数量
        if (Objects.nonNull(vo.getFaceType())) {
            if (vo.getFaceType().equals(FaceTypeEnum.DOUBLE_SIDED_CABINET.getKey())) {
                vo.setLeftLayer(countLayerByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
                vo.setLeftSibling(countSectionByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
                vo.setRightLayer(countLayerByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
                vo.setRightSibling(countSectionByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
                //没有列信息，或双面列查询所有信息
            } else if (vo.getFaceType().equals(FaceTypeEnum.LEFT_CABINET.getKey())) {
                vo.setLeftLayer(countLayerByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
                vo.setLeftSibling(countSectionByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
                vo.setRightLayer(0);
                vo.setRightSibling(0);
            } else {
                vo.setLeftLayer(0);
                vo.setLeftSibling(0);
                vo.setRightLayer(countLayerByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
                vo.setRightSibling(countSectionByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
            }
        } else {
            vo.setLeftLayer(countLayerByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
            vo.setLeftSibling(countSectionByParentId(vo.getId(), PositionEnum.LEFT_SIDE.getKey()));
            vo.setRightLayer(countLayerByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
            vo.setRightSibling(countSectionByParentId(vo.getId(), PositionEnum.RIGHT_SIDE.getKey()));
        }
    }

    @Override
    public Integer countLayerByParentId(Integer parentId, Integer position) {
        return baseMapper.countLayerByParentId(parentId, position);
    }

    @Override
    public Integer countSectionByParentId(Integer parentId, Integer position) {
        return baseMapper.countSectionByParentId(parentId, position);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void updateFrameConfig(Integer groupId, List<ColumnConfigVo> configVos) {
        //校验固定列是否存在
        List<ColumnConfigVo> fixedColumns = configVos.stream().filter(i -> i.getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())).collect(Collectors.toList());
        if (CollectionUtils.isEmpty(fixedColumns)) {
            throw new AuthException("固定列不存在");
        }
        if (fixedColumns.size() > 1) {
            throw new AuthException("不能选则多个固定列");
        }
        //查询所有区
        List<ArchFrame> list = getByParentId(groupId);
        //不在这里的列通通删除
        List<ArchFrame> deleteFrame = list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.COLUMN.getKey()).in(ArchFrame::getParentId, list.stream().map(ArchFrame::getId).collect(Collectors.toList())).notIn(ArchFrame::getId, configVos.stream().map(ColumnConfigVo::getId).collect(Collectors.toList())));
        deleteFrame.stream().forEach(i -> {
            removeByFrame(i, true);
        });
        //固定列是否不在中间
        Boolean notInTheMiddle = true;
        //查询固定列位置
        if (configVos.get(0).getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())) {
            //如果固定列是第一个，那么数据为2区数据
            mobileFrame(list.get(1), configVos,notInTheMiddle);
            list.get(0).setFixedColumn(FixedColumnEnum.NO.getType());
            list.get(1).setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
        } else if (configVos.get(configVos.size() - 1).getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())) {
            //如果固定列是最后一个，那么数据为1区数据
            mobileFrame(list.get(0), configVos,notInTheMiddle);
            list.get(0).setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
            list.get(1).setFixedColumn(FixedColumnEnum.NO.getType());
        } else {
            //固定列在中间，那么是共用固定列，一区数据在上，二区数据在下
            List<ColumnConfigVo> oneVo = new ArrayList<>();
            List<ColumnConfigVo> twoVo = new ArrayList<>();
            for (ColumnConfigVo vo : configVos) {
                if (vo.getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())) {
                    notInTheMiddle = false;
                }
                if (notInTheMiddle) {
                    oneVo.add(vo);
                } else {
                    twoVo.add(vo);
                }
            }
            mobileFrame(list.get(0), oneVo,notInTheMiddle);
            mobileFrame(list.get(1), twoVo,notInTheMiddle);
            list.get(0).setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
            list.get(1).setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
        }
        updateBatchById(list);
        //处理固定列如果是共用固定列，单独处理下
        //清理层节
        for (ColumnConfigVo vo : configVos) {
            ArchFrame frame = getById(vo.getId());
//            frame.setFixedColumn(FixedColumnEnum.NO.getType());
//            frame.setFaceType(vo.getFaceType());
//            frame.setName(vo.getName());
//            //如果是固定列
//            if (vo.getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())) {
//                frame.setFixedColumn(!notInTheMiddle ? FixedColumnEnum.SHARE.getType() : FixedColumnEnum.EXCLUDE.getType());
//                frame.setInsideColumnNumber(0);
//                frame.setNameNumber(0);
//            }
//            updateById(frame);
            //层级节
//            if (frame.getFaceType().equals(FaceTypeEnum.LEFT_CABINET.getKey())){
//                //删除右侧数据
////                remove(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getPosition,PositionEnum.RIGHT_SIDE.getKey()).eq(ArchFrame::getParentId,vo.getId()));
//                modifyTheLayerSectionOfAColumn(frame,vo.getLeftLayer(),vo.getLeftSibling(),null,null);
//            } else if (frame.getFaceType().equals(FaceTypeEnum.RIGHT_CABINET.getKey())){
//                //删除左侧数据
////                remove(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getPosition,PositionEnum.LEFT_SIDE.getKey()).eq(ArchFrame::getParentId,vo.getId()));
//                modifyTheLayerSectionOfAColumn(frame,null,null,vo.getRightLayer(),vo.getRightSibling());
//            } else {
//            }
            //修改列的层节
            modifyTheLayerSectionOfAColumn(frame, vo.getLeftLayer(), vo.getLeftSibling(), vo.getRightLayer(), vo.getRightSibling());
        }
        //固定列号排序 好像没啥用
//        setInternalColumnNumber(groupId);
    }

    /**
     * 修改列的节层
     *
     * @param frame        列信息
     * @param leftLayer    左层数
     * @param leftSibling  左节数
     * @param rightLayer   右层数
     * @param rightSibling 右节数
     */
    private void modifyTheLayerSectionOfAColumn(ArchFrame frame, Integer leftLayer, Integer leftSibling, Integer rightLayer, Integer rightSibling) {
        //添加或删除层节数
        ArchFrameSetting frameSetting = archFrameSettingService.getByFrameId(getGroupIdByFrameId(frame.getParentId()));
        ArchFrameRoomSetting rootSetting = HallServer.frameRoomSettingService.getByFrameId(frame.getRootId());
        if (Objects.nonNull(leftLayer) && Objects.nonNull(leftSibling)) {
            modifyTheLayerSectionOfAColumnByPosition(frame, leftLayer, leftSibling, PositionEnum.LEFT_SIDE.getKey(),frameSetting,rootSetting);
        }
        if (Objects.nonNull(rightLayer) && Objects.nonNull(rightSibling)) {
            modifyTheLayerSectionOfAColumnByPosition(frame, rightLayer, rightSibling, PositionEnum.RIGHT_SIDE.getKey(),frameSetting,rootSetting);
        }
        columnReorder(frame,frameSetting,rootSetting);
    }

    private void modifyTheLayerSectionOfAColumnByPosition(ArchFrame frame, int layer, int sibling, int position,ArchFrameSetting frameSetting,ArchFrameRoomSetting rootSetting) {
        //统计当前层节数
        int layerNum = countLayerByParentId(frame.getId(), position);
        //数量相同，不操作
//        if (layerNum==layer && sectionNum==sibling){
//            return;
//        }
        int num;
        if (layer != layerNum) {
            num = layer - layerNum;
            //操作层
            if (num < 0) {
                //获取需要删除的层名称
                List<NameNumberVo> tiers = baseMapper.getTiersByParentId(frame.getId(), position, Math.abs(num));
                //删除层
                if (!CollectionUtils.isEmpty(tiers)) {
                    remove(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, frame.getId()).eq(ArchFrame::getPosition, position).in(ArchFrame::getTier, tiers.stream().map(NameNumberVo::getName).collect(Collectors.toList())));
                }
            } else {
                //添加层
                ArchFrame dao;
                String tiers;
                List<NameNumberVo> names;
                int absNum = Math.abs(num);
                Long numName = getTheLatestData(frame.getId(), null, "", position, false) + 1;
                for (int i = 0; i < absNum; i++) {
                    tiers = numName + i + rootSetting.getStorey();
                    //加入节
                    names = baseMapper.getNamesByParentId(frame.getId(), position, Integer.MAX_VALUE);
                    if (CollectionUtils.isEmpty(names)) {
                        names = new ArrayList<>();
                        for (int j = 1; j <= sibling; j++) {
                            names.add(new NameNumberVo(frameSetting.getNameByPosition(position) + j + rootSetting.getKnob(),j));
                        }
                    }
                    for (NameNumberVo name : names) {
                        dao = new ArchFrame();
                        dao.setRootId(frame.getRootId());
                        dao.setParentId(frame.getId());
                        dao.setPosition(position);
                        dao.setName(name.getName());
                        dao.setNameNumber(name.getNameNumber());
                        dao.setTier(tiers);
                        dao.setTierNumber(numName.intValue() + i);
//                        dao.setInsideColumnNumber(CommonUtils.extraNum(dao.getName()).intValue() + CommonUtils.extraNum(dao.getName()).intValue());
                        dao.setInsideColumnNumber(Integer.valueOf("" + CommonUtils.extraNum(dao.getName()) + CommonUtils.extraNum(dao.getTier())));
                        dao.setValue(frame.getValue() + "-" + dao.getName() + "-" + dao.getTier());
                        dao.setValueNumber(frame.getValueNumber() + "-" + PositionEnum.getMsgByKey(frame.getPosition()) + dao.getNameNumber() + "-" + dao.getTierNumber());
                        dao.setNum(frameSetting.getNum());
                        dao.setType(FrameEnum.NODAL_LAYER.getKey());
                        dao.setCreateTime(new Date());
                        save(dao);
                    }
                }
            }
        }
        int sectionNum = countSectionByParentId(frame.getId(), position);
        if (sibling != sectionNum) {
            num = sibling - sectionNum;
            //操作节
            if (num < 0) {
                //获取需要删除的节名称
                List<NameNumberVo> names = baseMapper.getNamesByParentId(frame.getId(), position, Math.abs(num));
                //删除节
                remove(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, frame.getId()).eq(ArchFrame::getPosition, position).in(ArchFrame::getName, names.stream().map(NameNumberVo::getName).collect(Collectors.toList())));
            } else {
                //添加节
                ArchFrame dao;
                String name;
                List<NameNumberVo> tiers;
                int absNum = Math.abs(num);
                Long numName = getTheLatestData(frame.getId(), "", null, position, true) + 1;
                List<String> names = baseMapper.getNamesByParentIdAndNePosition(frame.getId(), position, absNum);
                //先获取已有可以用的节
                for (int i = 0; i < absNum; i++) {
                    if (i < names.size()) {
                        name = names.get(i);
                    } else {
                        name = frameSetting.getNameByPosition(frame.getPosition()) + numName + i + rootSetting.getKnob();
                    }
                    //加入层
                    tiers = baseMapper.getTiersByParentId(frame.getId(), position, Integer.MAX_VALUE);
                    if (CollectionUtils.isEmpty(tiers)) {
                        tiers = new ArrayList<>();
                        for (int j = 1; j <= layer; j++) {
                            tiers.add(new NameNumberVo(j + rootSetting.getStorey(),j));
                        }
                    }
                    for (NameNumberVo tier : tiers) {
                        dao = new ArchFrame();
                        dao.setRootId(frame.getRootId());
                        dao.setParentId(frame.getId());
                        dao.setPosition(position);
                        dao.setName(name);
                        dao.setNameNumber(numName.intValue() + i);
                        dao.setTier(tier.getName());
                        dao.setTierNumber(tier.getNameNumber());
                        dao.setInsideColumnNumber(Integer.valueOf("" + CommonUtils.extraNum(dao.getName()) + CommonUtils.extraNum(dao.getTier())));
                        dao.setValue(frame.getValue() + "-" + name + "-" + tier);
                        dao.setValueNumber(frame.getValueNumber() + "-" + PositionEnum.getMsgByKey(frame.getPosition()) + dao.getNameNumber() + "-" + dao.getTierNumber());
                        dao.setNum(frameSetting.getNum());
                        dao.setType(FrameEnum.NODAL_LAYER.getKey());
                        dao.setCreateTime(new Date());
                        save(dao);
                    }
                }
            }
        }
    }

    @Override
    public void mobileFrame(ArchFrame frame, List<ColumnConfigVo> ids,Boolean notInTheMiddle) {
//        List<ArchFrame> list = listByIds(ids.stream().map(ColumnConfigVo::getId).collect(Collectors.toList()));
        ids.forEach(i -> {
            ArchFrame column = getById(i.getId());
            column.setFixedColumn(FixedColumnEnum.NO.getType());
            column.setFaceType(i.getFaceType());
            if (i.getColumnType().equals(ColumnTypeEnum.FIXED_COLUMN.getKey())) {
                column.setFixedColumn(!notInTheMiddle ? FixedColumnEnum.SHARE.getType() : FixedColumnEnum.EXCLUDE.getType());
//                column.setInsideColumnNumber(0);
//                column.setNameNumber(0);
            }
            //上级换了，或者内部列号换了，名称换了
            if (!column.getParentId().equals(frame.getId()) || !column.getNameNumber().equals(i.getColumnNumber()) || !column.getName().equals(i.getName())) {
                column.setParentId(frame.getId());
                column.setInsideColumnNumber(i.getColumnNumber());
                column.setName(i.getName());
                column.setNameNumber(i.getColumnNumber());
                column.setValue(frame.getValue() + "-" + column.getName());
                column.setValueNumber(frame.getValueNumber()+"-"+column.getNameNumber());
                updateSubordinateValue(column);
            }
            updateById(column);
        });
        //删除其他数据

    }

    @Override
    public void updateSubordinateValue(ArchFrame superFrame) {
        List<ArchFrame> list = listByParentIdAndType(superFrame.getId(), superFrame.getType() + 1);
        if (superFrame.getType().equals(FrameEnum.COLUMN.getKey())){
            list.forEach(i -> {
                i.setValue(superFrame.getValue() + "-" + i.getName() + "-" + i.getTier());
                i.setValueNumber(superFrame.getValueNumber()  + "-" + PositionEnum.getMsgByKey(i.getPosition()) + i.getNameNumber() + "-" + i.getTierNumber());
//                updateSubordinateValue(i);
            });
        } else {
            list.forEach(i -> {
                if (i.getType().equals(FrameEnum.GROUP.getKey())) {
                    i.setValue(superFrame.getValue());
                } else {
                    i.setValue(superFrame.getValue() + "-" + i.getName());
                }
                i.setValueNumber(superFrame.getValueNumber() + "-" + i.getNameNumber());
                updateSubordinateValue(i);
            });
        }
        updateBatchById(list);
    }

    @Override
    @Transactional
    public ArchFrame addGroup(ArchFrame frame, ArchFrameSetting archFrameSetting) {
        //用户配置
//        ArchFrameSetting archFrameSetting = archFrameSettingService.getByUserId(StpUtil.getLoginIdAsInt());
        //查询所有组
        Long num = count(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, frame.getId()));
        if (Objects.isNull(num)) {
            num = 0L;
        }
        num += 1;
        ArchFrame group = new ArchFrame();
        group.setRootId(frame.getId());
        group.setParentId(frame.getId());
        group.setName(num + "组");
        group.setNameNumber(num.intValue());
        group.setInsideColumnNumber(num.intValue());
        group.setValue(frame.getValue());
        group.setValueNumber(frame.getValue() + "-" + group.getNameNumber());
        group.setType(FrameEnum.GROUP.getKey());
        group.setCreateTime(new Date());
        save(group);
        ArchFrame area;
        Integer areaNum = getInsideColumnNumberByType(FrameEnum.AREA.getKey().intValue());
        ArchFrameRoomSetting setting = HallServer.frameRoomSettingService.getByFrameId(frame.getId());
        for (int i = 1; i < 3; i++) {
            //添加区
            area = new ArchFrame();
            area.setRootId(group.getParentId());
            area.setParentId(group.getId());
            area.setInsideColumnNumber(areaNum + i);
            area.setNameNumber(area.getInsideColumnNumber());
            area.setName(area.getInsideColumnNumber() + setting.getArea());
            area.setValue(group.getValue() + "-" + area.getName());
            area.setValueNumber(group.getValueNumber() + "-" + area.getNameNumber());
            area.setType(FrameEnum.AREA.getKey());
            area.setCreateTime(new Date());
            if (i == 1) {
                //第一个区下第一个列默认为固定列
                area.setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
            } else {
                //第一个区下第一个列默认为固定列
                area.setFixedColumn(FixedColumnEnum.NO.getType());
            }
            save(area);
            if (i == 2) {
                continue;
            }
            for (int k = 0; k < archFrameSetting.getColumns(); k++) {//根据配置增加列
                if (i == 1 && k == 0) {
                    //第一个区下第一个列默认为固定列
                    area.setFixedColumn(FixedColumnEnum.EXCLUDE.getType());
                } else {
                    //第一个区下第一个列默认为固定列
                    area.setFixedColumn(FixedColumnEnum.NO.getType());
                }
                addFrame(area, FrameEnum.COLUMN.getKey().intValue(), null, null, archFrameSetting, null,setting,archFrameSetting.getNodeOrder().equals(0));
            }
        }

        //固定列号排序
        setInternalColumnNumber(group.getId());
        //保存设置
        archFrameSetting.setUserId(group.getId());
        archFrameSetting.setOrderType(0);
        archFrameSettingService.save(archFrameSetting);
        return group;
    }

    @Override
    @Transactional
    public void addLayer(Integer columnId) {
        ArchFrame column = getById(columnId);
        if (Objects.isNull(column) || !Objects.equals(column.getType(), FrameEnum.COLUMN.getKey())) {
            throw new AuthException("列不存在!");
        }
        ArchFrameSetting archFrameSetting = archFrameSettingService.getByFrameId(getGroupIdByFrameId(column.getParentId()));
        ArchFrameRoomSetting setting = HallServer.frameRoomSettingService.getByFrameId(column.getRootId());
        ArchFrame frame = new ArchFrame();
        frame.setType(FrameEnum.NODAL_LAYER.getKey());
        frame.setRootId(column.getRootId());
        frame.setParentId(column.getId());

        Long num = getTheLatestData(columnId, null, null, null, false) + 1;
        frame.setTierNumber(num.intValue());
        //查询所有节，添加所有节
        List<ArchFrame> list = list(new LambdaQueryWrapper<ArchFrame>()
                .select(ArchFrame::getName,ArchFrame::getPosition,ArchFrame::getNameNumber)
                .eq(ArchFrame::getParentId, column.getId())
                .eq(ArchFrame::getType, FrameEnum.NODAL_LAYER.getKey())
                .groupBy(ArchFrame::getName, ArchFrame::getPosition,ArchFrame::getNameNumber));
        for (ArchFrame archFrame : list) {
            frame.setId(null);
            frame.setTier(num + setting.getStorey());
            frame.setName(archFrame.getName());
            frame.setNameNumber(archFrame.getNameNumber());
            frame.setInsideColumnNumber(Integer.valueOf("" + CommonUtils.extraNum(frame.getName()) + num));
            frame.setNum(archFrameSetting.getNum());
            frame.setPosition(archFrame.getPosition());
            frame.setCode(UUID.randomUUID().toString());
            frame.setValue(column.getValue() + "-" + frame.getName() + "-" + frame.getTier());
            frame.setValueNumber(column.getValueNumber() + "-" + PositionEnum.getMsgByKey(frame.getPosition()) + frame.getNameNumber() + "-" + frame.getTierNumber());
            save(frame);
        }
        columnReorder(column,archFrameSetting,setting);
    }

    @Override
    public ArchFrame getByValue(Integer type, String value) {
        return getOne(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, type).eq(ArchFrame::getValue, value).last("limit 1"));
    }

    @Override
    public Long getTheLatestData(Integer parentId, String name, String tier, Integer position, Boolean orderName) {
        if (Objects.isNull(tier) && Objects.isNull(name) && Objects.isNull(position) && Objects.isNull(orderName)) {
            return 0L;
        }
        ArchFrame frame = baseMapper.getTheLatestData(parentId, name, tier, position, orderName);
        if (Objects.isNull(frame)) {
            return 0L;
        }
        Long num;
        if (orderName) {
//            num = frame.getType().equals(FrameEnum.COLUMN.getKey()) && frame.getInsideColumnNumber() != null ? frame.getInsideColumnNumber() + 1 : CommonUtils.extraNum(frame.getName());
//            num = CommonUtils.extraNum(frame.getName());
            num = frame.getNameNumber().longValue();
        } else {
//            num = CommonUtils.extraNum(frame.getTier());
            num = frame.getTierNumber().longValue();
        }
        return num;
    }

    @Transactional
    @Override
    public void saveFrameSetting(ArchFrameSetting archFrameSetting) {
//        Integer userId = StpUtil.getLoginIdAsInt();
//        archFrameSetting.setUserId(userId);
//        archFrameSetting.setId(archFrameSettingService.getIdByUserId(userId));
        archFrameSettingService.saveOrUpdate(archFrameSetting);
    }

    /**
     * 获取所有下级id
     *
     * @param ids      下级id
     * @param parentId 上级id
     * @param type     架体类型 0库 1组 2区 3列 4节层
     */
    private void listIdsByParentIdAndType(List<Integer> ids, Integer parentId, Integer type) {
        List<ArchFrame> list = listByParentIdAndType(parentId, type);
        list.stream().parallel().forEach(i -> {
            ids.add(i.getId());
            listIdsByParentIdAndType(ids, i.getId(), i.getType() + 1);
        });
    }

    public boolean updateBatch(ArchFrame archFrameList, List<Integer> ids, Boolean isAdmin) {
        if (Objects.nonNull(archFrameList.getArchFrames())) {
            for (ArchFrame archFrame : archFrameList.getArchFrames()) {
                if (Objects.isNull(archFrame.getType())) {
                    archFrame.setId(null);
                    archFrame.setValue(archFrameList.getValue());
                    archFrame.setValueNumber(archFrameList.getValueNumber());
                    updateBatch(archFrame, ids, isAdmin);
                    continue;
                }
                if (!isAdmin && archFrame.getType() <= FrameEnum.COLUMN.getKey()) {
                    if (CollectionUtils.isEmpty(ids) || !ids.contains(archFrame.getId())) {
                        return false;
                    }
                }
                if (!FrameEnum.NODAL_LAYER.getKey().equals(archFrame.getType())) {
                    if (Objects.isNull(archFrame.getNameNumber())) {
                        archFrame.setNameNumber(archFrame.getInsideColumnNumber());
                    }
                    archFrame.setValue(archFrameList.getValue() + "-" + archFrame.getName());
                    archFrame.setValueNumber(archFrameList.getValueNumber() + "-" + archFrame.getNameNumber());
                    if (!FrameEnum.COLUMN.getKey().equals(archFrame.getType())) {
                        archFrame.setInsideColumnNumber(CommonUtils.extraNum(archFrame.getName()).intValue());
                    }
                    updateBatch(archFrame, ids, isAdmin);
                } else {
                    if (archFrameList.getFrameType().equals(0)) {
                        archFrame.setName(archFrameList.getName());
                        archFrame.setNameNumber(archFrameList.getNameNumber());
                    } else {
                        archFrame.setTier(archFrameList.getName());
                        archFrame.setTierNumber(archFrameList.getNameNumber());
                    }
                    if (Objects.isNull(archFrame.getTierNumber())) {
                        archFrame.setTierNumber(CommonUtils.extraNum(archFrame.getTier()).intValue());
                    }
                    if (Objects.isNull(archFrame.getNameNumber())) {
                        archFrame.setNameNumber(CommonUtils.extraNum(archFrame.getName()).intValue());
                    }
                    archFrame.setInsideColumnNumber(Integer.valueOf("" + archFrame.getNameNumber() + archFrame.getTierNumber()));
                    archFrame.setValue(archFrameList.getValue() + "-" + archFrame.getName() + "-" + archFrame.getTier());
                    archFrame.setValueNumber(archFrameList.getValueNumber() + "-" + PositionEnum.getMsgByKey(archFrame.getPosition()) + archFrame.getNameNumber() + "-" + archFrame.getTierNumber());
                }
//                if (Objects.nonNull(archFrame.getId())) {
//                    updateById(archFrame);
//                }

//                else if (Objects.nonNull(archFrame.getParentId())){
//                    if(Objects.nonNull(archFrame.getTier()) || Objects.nonNull(archFrame.getName())) {
//                        LambdaUpdateWrapper<ArchFrame> update = new LambdaUpdateWrapper<ArchFrame>();
//                        update.set(ArchFrame::getPosition, archFrame.getPosition());
//                        update.eq(ArchFrame::getType,FrameEnum.NODAL_LAYER.getKey());
//                        update.eq(ArchFrame::getParentId,archFrame.getParentId());
//                        if (Objects.nonNull(archFrame.getTier())){
//                            update.eq(ArchFrame::getTier,archFrame.getTier());
//                        }
//                        if (Objects.nonNull(archFrame.getName())) {
//                            update.eq(ArchFrame::getName, archFrame.getName());
//                        }
//                        update(update);
//                    }
//                }
            }
            updateBatchById(archFrameList.getArchFrames());
        }
        return true;
//        return updateBatchById(archFrameList.getArchFrames());
    }

    public void deleteFrame(Integer frameId, Integer type) {
        List<ArchFrame> list = listByParentIdAndType(frameId, type);
        if (!FrameEnum.NODAL_LAYER.getKey().equals(type)) {
            list.parallelStream().forEach(frame -> {
                deleteFrame(frame.getId(), frame.getType() + 1);
            });
        }
        removeByIds(list);
    }

    /**
     * 递归添加子节点
     *
     * @param archFrame
     */
    private void recurAddChildArchFrame(ArchFrame archFrame, Integer userId, List<Integer> ids, Integer sortType) {
//        if (!Objects.equals(archFrame.getType(), FrameTypeConstant.NODE)) {
        if (archFrame.getType() < FrameTypeConstant.NODE) {
            LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>()
                    .eq(ArchFrame::getType, archFrame.getType() + 1)
                    .eq(ArchFrame::getParentId, archFrame.getId())
                    .orderByAsc(ArchFrame::getInsideColumnNumber, ArchFrame::getName);
            if (archFrame.getType() + 1 < FrameEnum.COLUMN.getKey() && CollectionUtil.isNotEmpty(ids)) {//archFrame.getType() + 1 < FrameEnum.COLUMN.getKey() && !StpUtil.getRoleList(userId).contains("admin")
                query.in(ArchFrame::getId, ids);
            }

            List<ArchFrame> archFrames = this.baseMapper.selectList(query);
            if (archFrame.getType() < FrameEnum.AREA.getKey()) {
                if (Objects.nonNull(archFrame.getType()) && Objects.equals(archFrame.getType(), FrameEnum.GROUP.getKey())) {
                    ArchUserFrame userFrame = userFrameService.getByUserIdAndFrameId(userId, archFrame.getId());
                    archFrame.setFrameType(Objects.nonNull(userFrame) && Objects.nonNull(userFrame.getType()) ? userFrame.getType() : 0);
                    ArchFrameSetting frameSetting = archFrameSettingService.getByFrameId(archFrame.getId());
                    archFrame.setOrderType(Objects.nonNull(frameSetting) && Objects.nonNull(frameSetting.getStoreyNameOrder()) ? frameSetting.getStoreyNameOrder() : 1);
                }
                archFrames.parallelStream().forEach(i -> recurAddChildArchFrame(i, userId, ids, sortType));
            } else {
                ArchUserFrame userFrame = userFrameService.getByUserIdAndFrameId(userId, archFrame.getParentId());
                archFrame.setFrameType(Objects.nonNull(userFrame) && Objects.nonNull(userFrame.getType()) ? userFrame.getType() : 0);
                archFrames.parallelStream().forEach(i -> selectLamellarNode(i, archFrame.getFrameType(), sortType));
                //固定列
            }
            archFrame.setArchFrames(archFrames);
            if (FrameEnum.GROUP.getKey().equals(archFrame.getType())) {
                addShareFixedColumn(archFrame.getArchFrames());
            }
        }
    }

    /**
     * 添加固定列到区的其他列
     *
     * @param areaFrame
     */
    public void addShareFixedColumn(List<ArchFrame> areaList) {
        ArchFrame shareColumn = null;
        for (ArchFrame area : areaList) {
            for (ArchFrame column : area.getArchFrames()) {
                if (Objects.equals(column.getFixedColumn(), FixedColumnEnum.SHARE.getType())) {
                    shareColumn = column;
                    break;
                }
            }
            if (Objects.nonNull(shareColumn)) {
                //共享固定列添加到另一个区第一位，其余元素后移
                ArchFrame shareColumnCopy = shareColumn;
                areaList.stream().forEach(i -> {
                    //不是一个区 是同一个组
                    if (!shareColumnCopy.getParentId().equals(i.getId()) && area.getParentId().equals(i.getParentId())) {
                        i.getArchFrames().add(0, shareColumnCopy);
                    }
                });
                shareColumn = null;
            }
        }
    }

    @Override
    public List<ArchFrame> listByParentIdAndType(Integer parentId, Integer type) {
        return list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, parentId).eq(ArchFrame::getType, type));
    }

    /**
     * 查下层节
     *
     * @param archFrame
     * @param frameType
     * @param sortType  0_先节后层 1_先层后节
     */
    public void selectLamellarNode(ArchFrame archFrame, Integer frameType, Integer sortType) {
        List<ArchFrame> list;
//        if (Objects.equals(sortType, 1)) {
//            list = baseMapper.groupTierByParentId(archFrame.getId());
//            list.parallelStream().forEach(i -> {
//                i.setArchFrames(list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, archFrame.getId()).eq(ArchFrame::getTier, i.getName()).orderByAsc(ArchFrame::getInsideColumnNumber, ArchFrame::getTier)));
//                i.setParentId(archFrame.getId());
//                i.setFrameType(frameType);
//            });
//            archFrame.setArchFrames(list);
//            return;
//        }
        if (Objects.equals(sortType, 0) || frameType.equals(0)) {
//            log.info("先节后层");
            //TODO 节
            list = baseMapper.groupNameByParentId(archFrame.getId());
            list.stream().forEach(i -> {
                i.setArchFrames(
                        baseMapper.firstTheSectionAndThenTheLayer(archFrame.getId(), i.getName(), i.getPosition())
//                        list(new LambdaQueryWrapper<ArchFrame>()
//                        .eq(ArchFrame::getParentId, archFrame.getId())
//                        .eq(ArchFrame::getName, i.getName())
//                        .eq(ArchFrame::getPosition, i.getPosition())
//                        .orderByAsc(ArchFrame::getInsideColumnNumber)
//                        .orderByAsc(ArchFrame::getTier))
                );
                i.setParentId(archFrame.getId());
                i.setFrameType(frameType);
            });
        } else {
//            log.info("先层后节");
            //TODO 层
            list = baseMapper.groupTierByParentId(archFrame.getId());
            list.parallelStream().forEach(i -> {
                i.setArchFrames(list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, archFrame.getId()).eq(ArchFrame::getTier, i.getName()).orderByAsc(ArchFrame::getInsideColumnNumber,ArchFrame::getPosition)));
                i.setParentId(archFrame.getId());
                i.setFrameType(frameType);
            });
        }
        archFrame.setArchFrames(list);
    }


    @Override
    public List<Integer> listIdByParentAndType(ArchFrame parent, Byte type) {
        List<Integer> list = new ArrayList<>();
        if (parent.getType().equals(FrameEnum.NODAL_LAYER.getKey())) {
            return list;
        }
        List<ArchFrame> frames = listByParentIdAndType(parent.getId(), parent.getType() + 1);
        parent.setType((byte) (parent.getType() + 1));
        if (parent.getType().equals(type)) {
            return frames.stream().map(ArchFrame::getId).collect(Collectors.toList());
        }
        for (ArchFrame frame : frames) {
            list.addAll(listIdByParentAndType(frame, type));
        }
        return list;
    }

    @Override
    public ArchFrame getFixedColumn(String value) {
        return baseMapper.getFixedColumn(value);
    }

    @Override
    public Integer getAddLeftAndRight(Integer framId) {
        return countSectionByParentId(framId, 0) <= countSectionByParentId(framId, 1) ? 0 : 1;
    }

    @Override
    public ArchFrame getByNameNumberAndType(Integer nameNumber, Integer type) {
        return baseMapper.getByNameNumberAndType(nameNumber,type);
    }
}
