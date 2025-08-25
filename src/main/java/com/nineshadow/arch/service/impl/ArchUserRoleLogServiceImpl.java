package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchUserRoleLog;
import com.nineshadow.arch.mapper.ArchUserRoleLogMapper;
import com.nineshadow.arch.service.IArchUserRoleLogService;
import com.nineshadow.arch.vo.SaveGroupOrRole;
import com.nineshadow.arch.vo.UserGroupLogVo;
import com.nineshadow.arch.vo.UserRoleLogVo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

/**
 * *@Class:  IArchUserRoleLogServiceImpl
 * *@author: xkn
 * *@create: 2022-07-27 10:26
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
public class ArchUserRoleLogServiceImpl extends ServiceImpl<ArchUserRoleLogMapper, ArchUserRoleLog> implements IArchUserRoleLogService {

    @Override
    public IPage<UserRoleLogVo> pageRoleListByUserId(IPage<UserRoleLogVo> page, Integer userId) {
        return baseMapper.pageRoleListByUserId(page, userId);
    }

    @Override
    public void saveRole(List<UserRoleLogVo> vo) {
        ArchUserRoleLog log = new ArchUserRoleLog();
        vo.stream().forEach(i->{
            if (i.getType().equals(0)){
                remove(new LambdaQueryWrapper<ArchUserRoleLog>().eq(ArchUserRoleLog::getUserId, i.getUserId()).eq(ArchUserRoleLog::getRoleId,i.getId()));
            } else {
                if (Objects.isNull(getByRoleIdAndUserId(i.getId(), i.getUserId()))) {
                    log.setId(null);
                    log.setUserId(i.getUserId());
                    log.setRoleId(i.getId());
                    save(log);
                }
            }
        });
    }

    public ArchUserRoleLog getByRoleIdAndUserId(Integer roleId, Integer userId) {
        return baseMapper.getByRoleIdAndUserId(roleId, userId);
    }
}
