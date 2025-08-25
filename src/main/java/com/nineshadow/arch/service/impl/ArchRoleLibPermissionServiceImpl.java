package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchRoleLibPermission;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.GeneralEnum;
import com.nineshadow.arch.mapper.ArchRoleLibPermissionMapper;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchRoleLibPermissionService;
import com.nineshadow.arch.vo.RoleListVo;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.compress.archivers.ArchiveException;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.awt.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

/**
 * *@Class:  ArchRoleLibPermissionServiceImpl
 * *@author: xkn
 * *@create: 2022-07-25 16:21
 * *                                                 __----~~~~~~~~~~~------___
 * *                                   .  .   ~~//====......          __--~ ~~
 * *                   -.            \_|//     |||\\  ~~~~~~::::... /~
 * *                ___-==_       _-~o~  \/    |||  \\            _/~~-
 * *        __---~~~.==~||\=_    -_--~/_-~|-   |\\   \\        _/~
 * *    _-~~     .=~    |  \\-_    '-~7  /-   /  ||    \      /
 * *  .~       .~       |   \\ -_    /  /-   /   ||      \   /
 * * /  ____  /         |     \\ ~-_/  /|- _/   .||       \ /
 * * |~~    ~~|--~~~~--_ \     ~==-/   | \~--===~~        .\
 * *          '         ~-|      /|    |-~\~~       __--~~
 * *                      |-~~-_/ |    |   ~\_   _-~            /\
 * *                           /  \     \__   \/~                \__
 * *                       _--~ _/ | .-~~____--~-/                  ~~==.
 * *                      ((->/~   '.|||' -_|    ~~-/ ,              . _||
 * *                                 -_     ~\      ~~---l__i__i__i--~~_/
 * *                                 _-~-__   ~)  \--______________--~~
 * *                               //.-~~~-~_--~- |-------~~~~~~~~
 * *                                      //.-~~~--\
 * *                               神兽保佑
 * *                              代码无BUG!
 **/
@Slf4j
@Service
public class ArchRoleLibPermissionServiceImpl extends ServiceImpl<ArchRoleLibPermissionMapper, ArchRoleLibPermission> implements IArchRoleLibPermissionService {
    @Autowired
    private IArchFrameService frameService;

    @Override
    public String getLibNameByRoleId(Integer roleId) {
        StringBuilder name = new StringBuilder();
        List<RoleListVo> list = ListLibNameByRoleId(roleId);
        name.append("(");
        for (RoleListVo vo : list) {
            name = name.append(vo.getName()).append(";");
        }
        name.append(")");
        return name.toString();
    }

    @Override
    public List<ArchRoleLibPermission> getByRoleId(Integer roleId) {
        return list(new LambdaQueryWrapper<ArchRoleLibPermission>().eq(ArchRoleLibPermission::getRoleId, roleId));
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveBatchByRoleIdAndFrameId(Integer roleId, List<Integer> frameIds) {
        if (frameIds.size() == 0) {
            return false;
        }
        //获取选中架体的上级
        frameIds = frameService.addSupperId(frameIds);
        remove(new LambdaQueryWrapper<ArchRoleLibPermission>().eq(ArchRoleLibPermission::getRoleId, roleId).notIn(ArchRoleLibPermission::getLibId, frameIds));//先删除
        ArchRoleLibPermission roleLibPermission = new ArchRoleLibPermission();
        roleLibPermission.setRoleId(roleId);
        for (Integer frameId : frameIds) {
            if (Objects.isNull(getByRoleIdAndLibId(roleId, frameId))) {
                roleLibPermission.setId(null);
                roleLibPermission.setLibId(frameId);
                save(roleLibPermission);
            }
        }
        return true;
    }

    @Override
    public boolean removeBatchByFrameIds(Integer roleId, List<Integer> frameIds) {
        if (Objects.nonNull(frameIds) && frameIds.size() > 0) {
            baseMapper.removeBatchByFrameIds(roleId, frameIds);
        }
        return true;
    }

    @Override
    public void verifyUserPermissions(Integer framId, int loginId, int type) {
        ArchFrame fram = frameService.getById(framId);
//        if (fram.getType().equals(FrameEnum.LIBRARY.getKey())){
//            return;
//        }
        if (Objects.isNull(fram)) {
            throw new RuntimeException("架体不存在");
        }
        if (StpUtil.getRoleList().contains(GeneralEnum.ADMIN.getKey()) || Objects.equals(fram.getType(),FrameEnum.LIBRARY.getKey())) {
            return;
        }
        Integer count;
        if (fram.getType() < FrameEnum.NODAL_LAYER.getKey()) {
            count = baseMapper.countByUserIdAndFramId(loginId, framId, type);
        } else {
            //TODO 查询上级 列
            ArchFrame area = getDistrictLevelAccount(fram);
            if (Objects.isNull(area)) {
                throw new RuntimeException(CommonConstant.INSUFFICIENT_PERMISSIONS);
            }
            count = baseMapper.countByUserIdAndFramId(loginId, area.getId(),type);
        }
        if (count == 0) {
            throw new RuntimeException(CommonConstant.INSUFFICIENT_PERMISSIONS);
        }
    }

    @Override
    public List<Integer> listLibIdByRoleId(Integer roleId) {
        List<Integer> frames = baseMapper.listLibIdByRoleId(roleId);
        if (CollectionUtils.isEmpty(frames)){
            return new ArrayList<>();
        }
        List<ArchFrame> list = frameService.list(new LambdaQueryWrapper<ArchFrame>().lt(ArchFrame::getType,FrameEnum.COLUMN.getKey()).in(ArchFrame::getId,frames).orderByDesc(ArchFrame::getType));
        list.forEach(i->{
            //校验组下面的列是否有所有权限
            //没有下级的所有权限就删除
            List<Integer> ids = frameService.listIdsByParentId(i.getId());
            if (!CollectionUtils.isEmpty(ids) && !frames.containsAll(ids)){
                frames.remove(i.getId());
            }
        });
        return frames;
    }

    @Override
    public long countByLibs(Integer roleId, List<Integer> libs) {
        return count(new LambdaQueryWrapper<ArchRoleLibPermission>().eq(ArchRoleLibPermission::getRoleId,roleId).in(ArchRoleLibPermission::getLibId,libs));
    }

    private ArchFrame getDistrictLevelAccount(ArchFrame fram) {
        if (fram.getType().equals(FrameEnum.COLUMN.getKey())) {//查询到列
            return fram;
        } else if ( Objects.isNull(fram.getParentId()) || fram.getType() < FrameEnum.COLUMN.getKey()) {//如果小于列，或没上级id直接返回空
            return null;
        }
        return getDistrictLevelAccount(frameService.getById(fram.getParentId()));
    }


    public ArchRoleLibPermission getByRoleIdAndLibId(Integer roleId, Integer libId) {
        return baseMapper.getByRoleIdAndLibId(roleId, libId);
    }

    public List<RoleListVo> ListLibNameByRoleId(Integer roleId) {
        return baseMapper.ListLibNameByRoleId(roleId);
    }
}
