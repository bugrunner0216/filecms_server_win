package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchGroupRole;
import com.nineshadow.arch.mapper.ArchGroupRoleMapper;
import com.nineshadow.arch.service.IArchGroupRoleService;
import com.nineshadow.arch.vo.GroupRoleLogVo;
import com.nineshadow.arch.vo.SaveGroup;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Objects;

/**
 * *@Class:  ArchGroupRoleServiceImpl
 * *@author: xkn
 * *@create: 2022-07-27 18:06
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
public class ArchGroupRoleServiceImpl extends ServiceImpl<ArchGroupRoleMapper, ArchGroupRole> implements IArchGroupRoleService {
    @Override
    public IPage<GroupRoleLogVo> pageRoleListByGroupId(IPage<GroupRoleLogVo> page, Integer groupId) {
        return baseMapper.pageRoleListByGroupId(page, groupId);
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public boolean saveGroupRole(SaveGroup vo) {
        ArchGroupRole groupRole = new ArchGroupRole();
        groupRole.setGroupId(vo.getGroupId());
        for (Integer roleId : vo.getAdd()) {
            if (Objects.isNull(getByGroupIdAndRoleId(vo.getGroupId(), roleId))) {
                groupRole.setId(null);
                save(groupRole);
            }
        }
        return true;
    }

    @Override
    public boolean removeGroupRole(SaveGroup vo) {
        if (!vo.getRemove().isEmpty()) {
            remove(new LambdaQueryWrapper<ArchGroupRole>().eq(ArchGroupRole::getGroupId, vo.getGroupId()).in(ArchGroupRole::getRoleId, vo.getRemove()));
        }
        return true;
    }

    @Override
    public boolean saveOrDeleteGroupRole(List<GroupRoleLogVo> vo) {
        ArchGroupRole groupRole = new ArchGroupRole();
        vo.stream().parallel().forEach(i -> {
            if (i.getType().equals(0)) {
                remove(new LambdaQueryWrapper<ArchGroupRole>().eq(ArchGroupRole::getGroupId, i.getGroupId()).eq(ArchGroupRole::getRoleId, i.getId()));
            } else {
                if (Objects.isNull(getByGroupIdAndRoleId(i.getGroupId(), i.getId()))) {
                    groupRole.setId(null);
                    groupRole.setGroupId(i.getGroupId());
                    groupRole.setRoleId(i.getId());
                    save(groupRole);
                }
            }
        });
        return true;
    }

    public ArchGroupRole getByGroupIdAndRoleId(Integer groupId, Integer roleId) {
        return baseMapper.getByGroupIdAndRoleId(groupId, roleId);
    }
}
