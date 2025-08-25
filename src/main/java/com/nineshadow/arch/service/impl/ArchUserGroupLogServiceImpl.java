package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchUserGroupLog;
import com.nineshadow.arch.mapper.ArchUserGroupLogMapper;
import com.nineshadow.arch.service.IArchUserGroupLogService;
import com.nineshadow.arch.vo.GroupRoleLogVo;
import com.nineshadow.arch.vo.SaveGroup;
import com.nineshadow.arch.vo.SaveGroupOrRole;
import com.nineshadow.arch.vo.UserGroupLogVo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

/**
 * *@Class:  IArchUserGroupLogServiceImpl
 * *@author: xkn
 * *@create: 2022-07-27 14:20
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
public class ArchUserGroupLogServiceImpl extends ServiceImpl<ArchUserGroupLogMapper,ArchUserGroupLog> implements IArchUserGroupLogService {

    @Override
    public IPage<UserGroupLogVo> pageUserListByRoleId(IPage<UserGroupLogVo> page, Integer groupId) {
        return baseMapper.pageUserListByRoleId(page,groupId);
    }
    /**
     * 保存用户组记录
     * @param groupId
     * @param users
     * @return
     */
    @Override
    public boolean saveGroupUser(Integer groupId, List<Integer> users) {
        ArchUserGroupLog groupLog= new ArchUserGroupLog();
        groupLog.setGroupId(groupId);
        for (Integer userId:users) {
            if (Objects.isNull(getByGroupIdAndUserId(groupId,userId))){
                groupLog.setId(null);
                groupLog.setUserId(userId);
                save(groupLog);
            }
        }
        return true;
    }

    /**
     * 保存用户组记录
     * @param userId
     * @param groups
     * @return
     */
    public boolean saveGroupUserByUserId(Integer userId, List<Integer> groups) {
        ArchUserGroupLog groupLog= new ArchUserGroupLog();
        groupLog.setUserId(userId);
        for (Integer groupId:groups) {
            if (Objects.isNull(getByGroupIdAndUserId(groupId,userId))){
                groupLog.setId(null);
                groupLog.setGroupId(groupId);
                save(groupLog);
            }
        }
        return true;
    }

    public ArchUserGroupLog getByGroupIdAndUserId(Integer groupId, Integer userId) {
        return baseMapper.getByGroupIdAndUserId(groupId,userId);
    }

    @Override
    public boolean removeGroupUser(Integer groupId, List<Integer> users) {
        if (!users.isEmpty()){
            remove(new LambdaQueryWrapper<ArchUserGroupLog>().eq(ArchUserGroupLog::getGroupId,groupId).in(ArchUserGroupLog::getUserId,users));
        }
        return true;
    }

    public boolean removeGroupUserByUserId(Integer userId, List<Integer> groups) {
        if (!groups.isEmpty()){
            remove(new LambdaQueryWrapper<ArchUserGroupLog>().in(ArchUserGroupLog::getGroupId,groups).eq(ArchUserGroupLog::getUserId,userId));
        }
        return true;
    }

    @Override
    public boolean saveUserGroupLog(SaveGroup saveGroup) {
        saveGroupUser(saveGroup.getGroupId(),saveGroup.getAdd());
        removeGroupUser(saveGroup.getGroupId(),saveGroup.getRemove());
        return true;
    }

    @Override
    public String getGroupNameByUserId(Integer userId) {
        StringBuilder value = new StringBuilder();
        List<String> list = baseMapper.getGroupNameByUserId(userId);
        for (String name:list){
            value.append(name).append(";");
        }
        return value.toString();
    }

    @Override
    public IPage<UserGroupLogVo> pageGroupListByUserId(IPage<UserGroupLogVo> page, Integer userId) {
        return baseMapper.pageGroupListByUserId(page,userId);
    }

    @Override
    public void saveGroup(List<UserGroupLogVo> vo) {
//        saveGroupUserByUserId(saveGroupOrRole.getUserId(),saveGroupOrRole.getAdd());
//        removeGroupUserByUserId(saveGroupOrRole.getUserId(),saveGroupOrRole.getRemove());
        ArchUserGroupLog groupLog= new ArchUserGroupLog();
        vo.stream().forEach(i->{
            if (i.getType().equals(0)){
                remove(new LambdaQueryWrapper<ArchUserGroupLog>().eq(ArchUserGroupLog::getGroupId,i.getGroupId()).eq(ArchUserGroupLog::getUserId,i.getId()));
            } else {
                if (Objects.isNull(getByGroupIdAndUserId(i.getGroupId(),i.getId()))){
                    groupLog.setId(null);
                    groupLog.setUserId(i.getId());
                    groupLog.setGroupId(i.getGroupId());
                    save(groupLog);
                }
            }
        });
    }

    @Override
    public void saveOrDeleteUserGroupLog(List<GroupRoleLogVo> vo) {
        ArchUserGroupLog groupLog= new ArchUserGroupLog();
        vo.stream().forEach(i->{
            if (i.getType().equals(0)){
                remove(new LambdaQueryWrapper<ArchUserGroupLog>().eq(ArchUserGroupLog::getGroupId,i.getGroupId()).eq(ArchUserGroupLog::getUserId,i.getId()));
            } else {
                if (Objects.isNull(getByGroupIdAndUserId(i.getGroupId(),i.getId()))){
                    groupLog.setId(null);
                    groupLog.setUserId(i.getId());
                    groupLog.setGroupId(i.getGroupId());
                    save(groupLog);
                }
            }
        });
    }
}
