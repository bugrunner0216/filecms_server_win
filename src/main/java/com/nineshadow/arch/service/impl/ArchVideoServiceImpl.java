package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchVideo;
import com.nineshadow.arch.mapper.ArchVideoMapper;
import com.nineshadow.arch.service.IArchVideoService;
import org.springframework.stereotype.Service;

import java.util.Objects;

/**
 * *@Class:  ArchVideoServiceImpl
 * *@author: xkn
 * *@create: 2022-07-20 20:53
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
@Service
public class ArchVideoServiceImpl extends ServiceImpl<ArchVideoMapper, ArchVideo> implements IArchVideoService {
    @Override
    public boolean saveOrUpdateVideo(ArchVideo video) {
        if (Objects.nonNull(video.getFrameId()) && Objects.nonNull(video.getColumnId())) {
            ArchVideo archVideo = baseMapper.getByFrameId(video.getFrameId(),video.getColumnId());
            if (Objects.nonNull(archVideo) && !Objects.equals(archVideo.getId(), video.getId())) {
                throw new RuntimeException("该列已存在记录");
            }
            saveOrUpdate(video);
        }
        return true;
    }
}
