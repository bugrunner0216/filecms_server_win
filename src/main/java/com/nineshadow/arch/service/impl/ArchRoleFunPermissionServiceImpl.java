package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.entity.ArchRoleFunPermission;
import com.nineshadow.arch.enums.ComponentEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchRoleFunPermissionMapper;
import com.nineshadow.arch.service.IArchRoleFunPermissionService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Objects;

/**
 * *@Class:  ArchRoleFunPermissionServiceImpl
 * *@author: xkn
 * *@create: 2022-07-25 16:24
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
public class ArchRoleFunPermissionServiceImpl extends ServiceImpl<ArchRoleFunPermissionMapper, ArchRoleFunPermission> implements IArchRoleFunPermissionService {
    @Override
    public String getComponentNameByRoleId(Integer id) {
        if (baseMapper.countByRoleId(id) == HallServer.componentService.count()) {
            return "所有权限";
        }
        List<ArchComponent> list = getComponentByRoleId(id);
        String name = "";
        for (ArchComponent component : list) {
            name = name.concat(component.getComponentName() + ";");
        }
        return name;
    }

    @Override
    public List<ArchRoleFunPermission> getByRoleId(Integer roleId) {
        return list(new LambdaQueryWrapper<ArchRoleFunPermission>().eq(ArchRoleFunPermission::getRoleId, roleId));
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveBatchByRoleIdAndComponentId(Integer roleId, List<Integer> componentIds) {
        if (Objects.isNull(componentIds) || componentIds.size() == 0) {
            remove(new LambdaQueryWrapper<ArchRoleFunPermission>().eq(ArchRoleFunPermission::getRoleId, roleId));
            return false;
        }
        //添加上级id
        componentIds = HallServer.componentService.addSuperId(componentIds);
        remove(new LambdaQueryWrapper<ArchRoleFunPermission>().eq(ArchRoleFunPermission::getRoleId, roleId).notIn(ArchRoleFunPermission::getComponentId, componentIds));
        ArchRoleFunPermission roleFunPermission = new ArchRoleFunPermission();
        roleFunPermission.setRoleId(roleId);
        for (Integer componentId : componentIds) {
            if (Objects.isNull(getByRoleIdAndComponentId(roleId, componentId))) {
                roleFunPermission.setComponentId(componentId);
                roleFunPermission.setId(null);
                save(roleFunPermission);
            }
        }
        return true;
    }

    @Override
    public boolean removeBatchByComponentId(Integer roleId, List<Integer> componentIds) {
        if (Objects.nonNull(componentIds) && componentIds.size() > 0) {
            baseMapper.removeBatchByComponentId(roleId, componentIds);
        }
        return true;
    }

    @Override
    public List<Integer> getRoleIdByComponentId(int componentId) {
        return baseMapper.getRoleIdByComponentId(componentId);
    }

    @Override
    public List<Integer> listComponentIdByRoleId(Integer roleId) {
        List<Integer> componentIds=baseMapper.listComponentIdByRoleId(roleId);
        if (CollectionUtils.isEmpty(componentIds)){
            return new ArrayList<>();
        }
        List<ArchComponent> list = HallServer.componentService.list(new LambdaQueryWrapper<ArchComponent>().lt(ArchComponent::getMenuType, ComponentEnum.BUTTON_PERMISSIONS.getKey()).in(ArchComponent::getId, componentIds).orderByDesc(ArchComponent::getMenuType));
        list.stream().forEach(i->{
            List<Integer> ids = HallServer.componentService.listIdsByParentId(i.getId());
            if (!CollectionUtils.isEmpty(ids) && !componentIds.containsAll(ids)){
                componentIds.remove(i.getId());
            }
        });
        return componentIds;
    }

    public long countByRoleIdAndComponentIds(Integer roleId, List<Integer> ids) {
        return count(new LambdaQueryWrapper<ArchRoleFunPermission>().eq(ArchRoleFunPermission::getRoleId,roleId).in(ArchRoleFunPermission::getComponentId,ids));
    }

    public ArchRoleFunPermission getByRoleIdAndComponentId(Integer roleId, Integer componentId) {
        return baseMapper.getByRoleIdAndComponentId(roleId, componentId);
    }

    public List<ArchComponent> getComponentByRoleId(Integer id) {
        List<ArchComponent> list = baseMapper.getComponentByRoleId(id, ComponentEnum.FIRST_LEVEL_MENU.getKey(),null);
//        for (ArchComponent component : list) {
            list.stream().parallel().forEach(component->{
                List<ArchComponent> submenu = baseMapper.getComponentByRoleId(id, ComponentEnum.SUBMENU.getKey(), component.getId());
                if (!CollectionUtils.isEmpty(submenu)) {
                    component.setComponentName(component.getComponentName() + "(");
                    submenu.stream().forEach(i->{
                        List<ArchComponent> button_permissions = baseMapper.getComponentByRoleId(id, ComponentEnum.BUTTON_PERMISSIONS.getKey(), i.getId());
                        if (!CollectionUtils.isEmpty(button_permissions)) {
                            String name = i.getComponentName();
                            i.setComponentName(i.getComponentName()+",");
                            button_permissions.stream().forEach(f -> {
                                f.setComponentName(name + "-" + f.getComponentName() + ",");
                                i.setComponentName(i.getComponentName() + f.getComponentName());
                            });
                            component.setComponentName(component.getComponentName() + i.getComponentName());
                        }
                    });
                    component.setComponentName(component.getComponentName().substring(0,component.getComponentName().length()-1) + ")");
                }
            });
//        }
        return list;
    }
}
