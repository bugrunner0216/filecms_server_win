package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchLog;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchLogMapper;
import com.nineshadow.arch.service.IArchLogService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

import java.util.Date;

/**
 * *@Class:  ArchLogServiceImpl
 * *@author: xkn
 * *@create: 2022-07-21 15:41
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
public class ArchLogServiceImpl extends ServiceImpl<ArchLogMapper, ArchLog> implements IArchLogService {

    @Override
    public Boolean saveLog(Integer userId, String content, String postionChange) {
        ArchLog log = new ArchLog();
        ArchUser user = HallServer.archUserService.getById(userId);
        log.setUserId(user.getId());
        log.setNumber(user.getNumber());
        log.setContent(content);
        log.setPostionChange(postionChange);
        log.setCreateTime(new Date());
        return save(log);
    }
}
