package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchSound;
import com.nineshadow.arch.exception.AuthException;
import com.nineshadow.arch.mapper.ArchSoundMapper;
import com.nineshadow.arch.service.IArchSoundService;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.compress.archivers.ArchiveException;
import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;

import java.util.Objects;

/**
 * *@Class:  ArchSoundServiceImpl
 * *@author: xkn
 * *@create: 2022-07-20 20:26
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
public class ArchSoundServiceImpl extends ServiceImpl<ArchSoundMapper, ArchSound> implements IArchSoundService {
    @Override
    public boolean saveUpdateArchSoundById(ArchSound sound) {
        if (Objects.nonNull(sound.getFrameId())) {
            ArchSound archSound = getByFrameId(sound.getFrameId());
            if (Objects.nonNull(archSound) && !Objects.equals(archSound.getId(), sound.getId())) {
                throw new RuntimeException("已存在区语音记录");
            }
            saveOrUpdate(sound);
        }
        return true;
    }

    public ArchSound getByFrameId(Integer frameId) {
        return baseMapper.getByFrameId(frameId);
    }
}
