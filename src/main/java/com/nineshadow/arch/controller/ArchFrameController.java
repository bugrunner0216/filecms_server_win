package com.nineshadow.arch.controller;

import cn.dev33.satoken.stp.StpUtil;
import com.alibaba.fastjson.JSON;
import com.alibaba.fastjson.JSONObject;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameData;
import com.nineshadow.arch.entity.ArchFrameRoomSetting;
import com.nineshadow.arch.entity.ArchFrameSetting;
import com.nineshadow.arch.enums.*;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameDataMapper;
import com.nineshadow.arch.param.AddGroupParam;
import com.nineshadow.arch.param.FrameConfigParam;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.vo.ColumnConfigVo;
import com.nineshadow.arch.vo.FrameVo;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.util.CollectionUtils;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;
import java.util.*;
import java.util.stream.Collectors;

/**
 * 架体操作
 * *@author: xkn
 * *@create: 2022-07-19 11:42
 **/
@Slf4j
@RestController
@RequestMapping("system/frame")
public class ArchFrameController {
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchUserFrameService userFrameService;
    @Autowired
    private IArchRoleLibPermissionService roleLibPermissionService;
    @Resource
    private ArchFrameDataMapper archFrameDataMapper;
    @Resource
    private IArchFrameSettingService archFrameSettingService;
    @Autowired
    private IArchFrameRoomSettingService archFrameRoomSettingService;

    /**
     * 获取所有的区
     *
     * @return
     */
    @RequestMapping("listArea")
    public Result<?> listArea() {
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.LIBRARY.getKey());
        if (!HallServer.archUserService.isAdmin(StpUtil.getLoginIdAsInt())) {
            query.in(ArchFrame::getId, frameService.getrootIdsByUserId(StpUtil.getLoginIdAsInt(), RoleEnum.READ_ONLY.getKey()));
        }
        List<FrameVo> frames = frameService.list(query)
                .stream()
                .map(item -> new FrameVo(item.getId(), item.getName(), item.getRootId()))
                .collect(Collectors.toList());
        if (!CollectionUtils.isEmpty(frames)){
            List<Integer> rootIds = frames.stream().map(FrameVo::getId).collect(Collectors.toList());
            List<FrameVo> areas = frameService.list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.AREA.getKey()).in(ArchFrame::getRootId, rootIds))
                    .stream()
                    .map(item -> new FrameVo(item.getId(), item.getName(), item.getRootId()))
                    .collect(Collectors.toList());
            Map<Integer, List<FrameVo>> rootAreaMap = areas.stream().collect(Collectors.groupingBy(FrameVo::getRootId));
            for (FrameVo frame : frames) {
                frame.setChildren(rootAreaMap.get(frame.getId()));
            }
        }
        return Result.OK(frames);
    }

    /**
     * 保存库房配置
     *
     * @return
     */
    @PostMapping("saveFrameSetting")
    public Result<?> saveFrameSetting(@Validated(value = Group1.class) @RequestBody ArchFrameSetting archFrameSetting) {
        try {
            HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"保存库房配置", JSONObject.toJSONString(archFrameSetting));
            frameService.saveFrameSetting(archFrameSetting);
            return Result.OK("操作成功!");
        } catch (Exception e) {
            e.printStackTrace();
        }
        return Result.error("添加失败");
    }

    /**
     * 根据架体类型获取记录
     *
     * @param type 架体类型
     * @return
     */
    @GetMapping("listByType")
    public Result<?> listByType(@RequestParam(defaultValue = "0") Integer type) {
        //查询用户可以读取的档案库及子目录
        LambdaQueryWrapper<ArchFrame> query = new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, type);
        Integer userId = StpUtil.getLoginIdAsInt();
        if (type < FrameEnum.NODAL_LAYER.getKey().intValue() && !StpUtil.getRoleList(userId).contains(GeneralEnum.ADMIN.getKey())) {
            if (type.equals(FrameEnum.LIBRARY.getKey().intValue())) {
                query.in(ArchFrame::getId, frameService.getrootIdsByUserId(userId, RoleEnum.READ_ONLY.getKey()));
            } else {
                query.in(ArchFrame::getId, frameService.getIdsByUserId(userId, RoleEnum.READ_ONLY.getKey()));
            }
        }
        return Result.OK("根据架体类型获取架体记录成功", frameService.list(query));
    }

    /**
     * 修改用户架体层节顺序
     *
     * @param frameId 架体id
     * @param type    节顺序 0-先节后层 1-先层后节
     * @param order 层顺序 0-自上而下 1-自下而上
     * @param request
     * @return
     */
    @PostMapping("updateUserFrameConfig")
    public Result<?> updateUserFrameConfig(Integer frameId, Integer type,Integer order, HttpServletRequest request) {
//        TODO 用户id修改
//        Integer userId = StpUtil.getLoginIdAsInt();
        ArchFrame frame = frameService.getById(frameId);
        if (Objects.isNull(frame)) {
            return Result.error("架体id不存在");
        }
        if (!frame.getType().equals(FrameEnum.GROUP.getKey().byteValue())) {
            return Result.error("架体不是组");
        }
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(frameId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        userFrameService.updateUserFrameConfig(frameId, type);
        ArchFrameSetting frameSetting = archFrameSettingService.getByFrameId(frameId);
        frameSetting.setStoreyNameOrder(order);
        archFrameSettingService.updateById(frameSetting);
        ArchFrameRoomSetting roomSetting = archFrameRoomSettingService.getByFrameId(frame.getRootId());
        //查组下的列
        List<Integer> ids = frameService.listIdsByParentId(frame.getId());
        List<ArchFrame> list = frameService.list(new LambdaQueryWrapper<ArchFrame>().in(ArchFrame::getParentId, ids).eq(ArchFrame::getType, FrameEnum.COLUMN.getKey()));
        list.stream().forEach(i->{
            frameService.columnReorder(i,frameSetting,roomSetting);
        });
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"修改架体层节顺序","架体ID:"+frameId+",顺序:"+(type==0?"先节后层":"先层后节"));
        return Result.OK();
    }

    /**
     * 新建库
     */
    @PostMapping("addLibrary")
    public Result<?> addLibrary(@RequestParam String name) {
        name.replace("-","_");
        ArchFrame frame = frameService.getByName(name, FrameEnum.LIBRARY.getKey().intValue());
        if (Objects.nonNull(frame)) {
            return Result.error("架体库已存在");
        }
        ArchFrame archFrame = frameService.addLibrary(name);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"新建库","库名称："+name);
        //TODO 添加库，自动添加权限
        return Result.OK("新建库成功", archFrame.getId());
    }

    /**
     * 添加架体记录
     *
     * @param framId   架体id
     * @param type     架体类型
     * @param framType 层节类型  0-先节后层 1-先层后节
     * @param name     层名称
     * @return
     */
    @PostMapping("addFrame")
    public Result<?> addFrame(@RequestParam Integer framId, @RequestParam Integer type, @RequestParam Integer framType, String name) {
        ArchFrame frame = frameService.getById(framId);
        if (Objects.isNull(frame)) {
            return Result.error("架体id不存在");
        }
        type = type + 1;
        if (framType.equals(1) && type.equals(FrameEnum.NODAL_LAYER.getKey()) && StringUtils.isBlank(name)) {
            return Result.error("请输入层名");
        }
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(framId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        frame.setFixedColumn(FixedColumnEnum.NO.getType());
        //新增左测还是右测
        Integer position = null;
        if (type.equals(FrameEnum.NODAL_LAYER.getKey().intValue())) {
            position = frameService.getAddLeftAndRight(framId);
        }
        frameService.addFrameTransactional(frame, type, framType, name, null,position);
        //内部列号
        if (type.equals(FrameEnum.COLUMN.getKey().intValue())) {
            frameService.setInternalColumnNumber(frame.getParentId());
        }
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加架体记录","上级ID:"+frame.getId()+",上级名称:"+frame.getName()+",架体类型："+FrameEnum.getFrameByKey(type).getValue()+",层名称"+name);
        return Result.OK("添加架体记录成功");
    }

    /**
     * 删除架体记录id
     *
     * @param frameId 架体id
     * @return
     */
    @DeleteMapping("deleteFrame")
    public Result<?> deleteFrame(@RequestParam Integer frameId) {
        ArchFrame frame = frameService.getById(frameId);
        if (Objects.isNull(frame)) {
            return Result.error("架体记录不存在");
        }
        if (frame.getType() < FrameEnum.GROUP.getKey()) {//无权限删除组级以上
            return Result.error(CommonConstant.INSUFFICIENT_PERMISSIONS);
        }
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(frameId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        frameService.removeByFrame(frame,true);
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除架体","架体id："+frame.getId()+",架体名称："+frame.getName());
        return Result.OK("删除架体成功");
    }

    /**
     * 删除节
     *
     * @param frameId 列id
     * @param name    名称
     * @return
     */
    @GetMapping("deleteSection")
    public Result<?> deleteSection(@RequestParam Integer frameId, @RequestParam String name,@RequestParam Integer position) {
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(frameId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<ArchFrame>()
                .eq(ArchFrame::getParentId, frameId)
                .eq(ArchFrame::getName, name)
                .eq(ArchFrame::getPosition,position)
                .eq(ArchFrame::getType, FrameEnum.NODAL_LAYER.getKey());
        List<ArchFrame> list = frameService.list(queryWrapper);
        if (!list.isEmpty()) {
            List<Integer> ids = list.stream().map(ArchFrame::getId).collect(Collectors.toList());
            Long count = archFrameDataMapper.selectCount(new LambdaQueryWrapper<ArchFrameData>().in(ArchFrameData::getFrameId, ids));
            if (count > 0) {
                return Result.error("该处下存在档案数据,不可删除");
            }
            frameService.remove(queryWrapper);
        }
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除节","上级ID:"+frameId+",节名称:"+name+",方向："+position);
        return Result.OK("删除成功");
    }

    /**
     * 通过父节点获取其下所有架体
     *
     * @param parentType 上级架体类型 0库 1组 2区 3列 4节层
     * @param parentId   上级id
     * @param sortType   0_先节后层 1_先层后节
     * @return
     */
    @GetMapping("/listFramesByParentId")
    public Object listFramesByRootId(Integer parentType, Integer parentId, Integer sortType,
                                     @RequestParam(defaultValue = "false") Boolean setting) {
        //TODO 用户id
        Integer userId = StpUtil.getLoginIdAsInt();
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(parentId, userId, RoleEnum.READ_ONLY.getKey());
        List<ArchFrame> archFrames = frameService.listByParentId(parentType, parentId, userId, sortType,setting);
        if (archFrames.isEmpty()) {
            return Result.OK(archFrames);
        }
        //查询有没有共享固定列
        // 组 区 列
//        ArchFrame shareColumn;
//        for (ArchFrame group : archFrames) {
//            shareColumn = null;
//            for (ArchFrame area : group.getArchFrames()) {
//                for (ArchFrame column : area.getArchFrames()) {
//                    if (Objects.equals(column.getFixedColumn(), FixedColumnEnum.SHARE.getType())) {
//                        shareColumn = column;
//                        break;
//                    }
//                }
//                if (Objects.nonNull(shareColumn)) {
//                    break;
//                }
//            }
//            if (Objects.nonNull(shareColumn)) {
//                //共享固定列添加到另一个区第一位，其余元素后移
//                for (ArchFrame area : group.getArchFrames()) {
//                    if (!shareColumn.getParentId().equals(area.getId())) {
//                        area.getArchFrames().add(0,shareColumn);
//                    }
//                }
//            }
//        }
        return Result.OK(archFrames);
    }

    /**
     * 查询当前架体的下级
     *
     * @return
     */
    @GetMapping("getSubordinateByParentId")
    public Result<?> getSubordinateByParentId(Integer parentId) {
        //TODO 用户id
        Integer userId = StpUtil.getLoginIdAsInt();
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(parentId, userId, RoleEnum.READ_ONLY.getKey());
        return Result.OK(frameService.getSubordinateByParentId(parentId, userId));
    }

    /**
     * 通过根节点获取指定节点类型下所有架体
     *
     * @param frameType 架体类型 0库 1组 2区 3列 4节层
     * @param rootId    根节点id
     * @return
     */
    @GetMapping("/listFramesByFrameType")
    public Object listFramesByFrameType(Integer frameType, Integer rootId, HttpServletRequest request) {
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(rootId, StpUtil.getLoginIdAsInt(), RoleEnum.READ_ONLY.getKey());
        //TODO 用户id
        Integer userId = StpUtil.getLoginIdAsInt();
        List<ArchFrame> res = frameService.listByRootId(frameType, rootId, userId);
        return Result.OK(res);
    }

    /**
     * 更新库数据
     *
     * @param json
     * @return
     */
    @PostMapping("update")
    public Result<?> update(@RequestBody String json, HttpServletRequest request) {
        List<ArchFrame> list = JSON.parseArray(json, ArchFrame.class);
        if (list.isEmpty()) {
            return Result.error("更新内容不能为空");
        }
        //TODO 校验用户是否有权限-校验库权限
        roleLibPermissionService.verifyUserPermissions(list.get(0).getId(), StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        frameService.updateJsonArray(list);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"更新库数据","库ID:"+list.get(0).getParentId());
        return Result.OK("更新成功");
    }

    /**
     * 位置条码打印
     *
     * @return
     */
    @PostMapping("print")
    public Result<?> print() {
        return Result.error("功能开发中");
    }

    /**
     * 写标签
     *
     * @return
     */
    @PostMapping("label")
    public Result<?> label() {
        return Result.error("功能开发中");
    }

    /**
     * 位置条码列表
     *
     * @return
     */
    @PostMapping("listByids")
    public Result<?> listByids(@RequestBody Integer[] ids) {
        if (ids.length == 0) {
            return Result.OK("获取位置条码成功", null);
        }
        return Result.OK(
                "获取位置条码成功",
                frameService.list(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.NODAL_LAYER.getKey()).in(ArchFrame::getId, ids))
        );
    }

    /**
     * 获取自由配置信息
     *
     * @param groupId 小组id
     * @return
     */
    @GetMapping("listFrameConfig")
    public Result<?> listFrameConfig(@RequestParam Integer groupId) {
        //查询所有区
        List<ArchFrame> list = frameService.getByParentId(groupId);
        List<ColumnConfigVo> configVos = new ArrayList();
        if (!CollectionUtils.isEmpty(list)) {
            //获取固定列
            ArchFrame fixedColumn = frameService.getOne(new LambdaQueryWrapper<ArchFrame>().ne(ArchFrame::getFixedColumn, FixedColumnEnum.NO.getType()).in(ArchFrame::getParentId, list.stream().map(ArchFrame::getId).collect(Collectors.toList())).last("limit 1"));
            //1区列
            List<ColumnConfigVo> listOne = new ArrayList<>();
            //2区列
            List<ColumnConfigVo> listTwo = new ArrayList<>();
            //固定列位置 0-上 1-中 2-下
            Integer fixedColumnPosition = null;
            //固定列
            ColumnConfigVo fixedColumnVo = null;

            if (!Objects.isNull(fixedColumn)) {
                //设置固定列
                fixedColumnVo = new ColumnConfigVo();
                fixedColumnVo.setId(fixedColumn.getId());
                fixedColumnVo.setName(fixedColumn.getName());
                fixedColumnVo.setFaceType(fixedColumn.getFaceType());
                fixedColumnVo.setColumnNumber(fixedColumn.getInsideColumnNumber());
                //两个区共用固定列
                if (FixedColumnEnum.SHARE.getType().equals(fixedColumn.getFixedColumn())) {
                    //获取第二个区下的列
                    listOne = frameService.listNotFixedColumnByParentId(list.get(0).getId());
                    listTwo = frameService.listNotFixedColumnByParentId(list.get(1).getId());
                    fixedColumnPosition = 1;
                } else {
                    if (fixedColumn.getParentId().equals(list.get(0).getId())) {
                        //获取第一个区下的列
                        listOne = frameService.listNotFixedColumnByParentId(list.get(0).getId());
                        fixedColumnPosition = 2;
                    } else {
                        //获取第二个区下的列
                        listTwo = frameService.listNotFixedColumnByParentId(list.get(1).getId());
                        fixedColumnPosition = 0;
                    }
                }
                //添加固定列
            } else {
                listOne = frameService.listNotFixedColumnByParentId(list.get(0).getId());
                listTwo = frameService.listNotFixedColumnByParentId(list.get(1).getId());
            }
            //整理数据
            if (!CollectionUtils.isEmpty(listOne)) {
                frameService.columnConfigVo(listOne,ColumnTypeEnum.LEFT_ACTIVE_COLUMN);
                Collections.reverse(listOne);
//                int num = listOne.size();
//                for (ColumnConfigVo vo : listOne) {
//                    vo.setColumnType(ColumnTypeEnum.LEFT_ACTIVE_COLUMN.getKey());
//                    vo.setColumnNumber(num);
//                    num--;
//                }
            }
            if (!CollectionUtils.isEmpty(listTwo)) {
                frameService.columnConfigVo(listTwo,ColumnTypeEnum.RIGHT_ACTIVITY_COLUMN);
//                int num = 1;
//                for (ColumnConfigVo vo : listTwo) {
//                    vo.setColumnType(ColumnTypeEnum.RIGHT_ACTIVITY_COLUMN.getKey());
//                    vo.setColumnNumber(num);
//                    num++;
//                }
            }
            if (Objects.nonNull(fixedColumnVo)) {
                fixedColumnVo.setColumnType(ColumnTypeEnum.FIXED_COLUMN.getKey());
                frameService.columnConfigVo(fixedColumnVo);
//                fixedColumnVo.setColumnNumber(0);
            }
            //添加数据
            if (Objects.isNull(fixedColumnPosition)) {
                configVos.addAll(listOne);
                configVos.addAll(listTwo);
            } else {
                if (fixedColumnPosition == 0) {
                    configVos.add(fixedColumnVo);
                    configVos.addAll(listTwo);
                } else if (fixedColumnPosition == 1) {
                    configVos.addAll(listOne);
                    configVos.add(fixedColumnVo);
                    configVos.addAll(listTwo);
                } else {
                    configVos.addAll(listOne);
                    configVos.add(fixedColumnVo);
                }
            }
        }
        return Result.OK("查询成功", configVos);
    }

    /**
     * 修改自由配置信息
     *
     * @param param 配置详情
     * @return
     */
    @PostMapping("updateFrameConfig")
    public Result<?> updateFrameConfig(@RequestBody FrameConfigParam param) {
        if (Objects.isNull(param) || param.getGroupId() == null) {
            return Result.error("小组id不能为空");
        }
        if (CollectionUtils.isEmpty(param.getConfigVos())) {
            return Result.OK();
        }
        //TODO 校验用户是否有权限-校验库权限
        roleLibPermissionService.verifyUserPermissions(param.getConfigVos().get(0).getId(), StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        frameService.updateFrameConfig(param.getGroupId(), param.getConfigVos());
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"修改自由配置","组ID:"+param.getGroupId());
        return Result.OK("修改成功");
    }

    /**
     * 设置库房配置
     * @return
     */
    @PostMapping("storeroomSetting")
    public Result<?> storeroomSetting(@RequestBody ArchFrameRoomSetting roomSetting){
        if (Objects.isNull(roomSetting.getFrameId())){
            roomSetting.setFrameId(169519);
        }
        roomSetting.setKnob(roomSetting.getSection());
        archFrameRoomSettingService.saveOrUpdateSetting(roomSetting);
        return Result.OK("设置成功");
    }

    /**
     * 查询库房配置
     * @param roomId
     * @return
     */
    @GetMapping("getStoreroomSetting")
    public Result<?> getStoreroomSetting(@RequestParam Integer roomId){
        ArchFrameRoomSetting archFrameRoomSetting = archFrameRoomSettingService.getByFrameId(roomId);
        return Result.OK("查询成功",archFrameRoomSetting);
    }
    /**
     * 添加组
     *
     * @param param
     * @return
     */
    @PostMapping("addGroup")
    public Result<?> addGroup(@Validated(Group1.class) @RequestBody AddGroupParam param) {
        //Integer roomId
        //TODO 校验用户是否有权限
//        roleLibPermissionService.verifyUserPermissions(param.getRoomId(), StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        ArchFrame frame = frameService.getById(param.getRoomId());
        //添加组
        frameService.addGroup(frame,param);
        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加组","库ID:"+frame.getId()+",库名称:"+frame.getName());
        return Result.OK("添加组成功");
    }

    /**
     * 添加层
     * @param columnId
     * @return
     */
    @GetMapping("addLayer")
    public Result<?> addLayer(@RequestParam Integer columnId) {
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(columnId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        frameService.addLayer(columnId);
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加层","列ID:"+columnId);
        return Result.OK("添加成功");
    }

    /**
     * 删除层
     *
     * @param columnId 列id
     * @param layer    层名称
     * @return
     */
    @GetMapping("deleteLayer")
    public Result<?> deleteLayer(Integer columnId, String layer) {
        //TODO 校验用户是否有权限
        roleLibPermissionService.verifyUserPermissions(columnId, StpUtil.getLoginIdAsInt(), RoleEnum.ALL_PERMISSIONS.getKey());
        LambdaQueryWrapper<ArchFrame> queryWrapper = new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getParentId, columnId).eq(ArchFrame::getTier, layer)
                .eq(ArchFrame::getType, FrameEnum.NODAL_LAYER.getKey());
        List<ArchFrame> list = frameService.list(queryWrapper);
        if (!list.isEmpty()) {
            List<Integer> ids = list.stream().map(ArchFrame::getId).collect(Collectors.toList());
            Long count = archFrameDataMapper.selectCount(new LambdaQueryWrapper<ArchFrameData>().in(ArchFrameData::getFrameId, ids));
            if (count > 0) {
                return Result.error("该处下存在档案数据,不可删除");
            }
            frameService.remove(queryWrapper);
        }
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"删除层","列ID:"+columnId+",层名称:"+layer);
        return Result.OK("删除成功");
    }

    /**
     * 添加单个层
     * @param columnId 列id
     * @param sectionId 节名称
     * @return
     */
    @GetMapping("sectionAddLayer")
    public Result<?> sectionAddLayer(@RequestParam Integer columnId,
                                     @RequestParam String sectionId,
                                     @RequestParam Integer position){
        ArchFrame column = frameService.getByIdAndType(columnId,FrameEnum.COLUMN.getKey().intValue());
        if (Objects.isNull(column)){
            return Result.error("列不存在");
        }
        Integer groupId = frameService.getGroupIdByFrameId(column.getParentId());
        ArchFrameSetting archFrameSetting = archFrameSettingService.getByFrameId(groupId);
        ArchFrameRoomSetting setting = archFrameRoomSettingService.getByFrameId(column.getRootId());
        ArchFrame frame = new ArchFrame();
        frame.setType(FrameEnum.NODAL_LAYER.getKey());
        frame.setRootId(column.getRootId());
        frame.setParentId(column.getId());
        //获取最近的一个层
        Long num = frameService.getTheLatestData(columnId,sectionId,null,position,false)+1;
        frame.setTier(num+setting.getStorey());
        frame.setTierNumber(num.intValue());
        frame.setName(sectionId);
        frame.setNameNumber(frameService.getNameNumberByNameAndParentId(sectionId,column.getId()));
        frame.setInsideColumnNumber(Integer.valueOf(""+frame.getNameNumber()+num));
        frame.setNum(archFrameSetting.getNum());
        frame.setPosition(position);
        frame.setCode(UUID.randomUUID().toString());
        frame.setValue(column.getValue()+"-"+frame.getName()+"-"+frame.getTier());
        frame.setValueNumber(column.getValueNumber() + "-" + PositionEnum.getMsgByKey(frame.getPosition())  + frame.getNameNumber() + "-" + frame.getTierNumber());
        frameService.save(frame);
        //重新排序
        frameService.columnReorder(column,archFrameSetting,setting);
//        HallServer.archLogService.saveLog(StpUtil.getLoginIdAsInt(),"添加单个层","列ID:"+column+",节名称"+sectionId+",方向:"+position);
        return Result.OK("添加成功");
    }
}
