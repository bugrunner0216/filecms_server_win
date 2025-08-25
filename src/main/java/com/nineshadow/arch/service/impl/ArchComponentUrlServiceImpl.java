package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchComponent;
import com.nineshadow.arch.entity.ArchComponentUrl;
import com.nineshadow.arch.mapper.ArchComponentUrlMapper;
import com.nineshadow.arch.service.IArchComponentUrlService;
import com.nineshadow.arch.vo.PathVo;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Objects;

/**
 * *@Class:  ArchComponentUrlServiceImpl
 * *@author: xkn
 * *@create: 2022-08-08 12:24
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
public class ArchComponentUrlServiceImpl extends ServiceImpl<ArchComponentUrlMapper, ArchComponentUrl> implements IArchComponentUrlService {

    @Override
    public void saveOrUpdatePathVo(List<PathVo> path, ArchComponent component) {
        ArchComponentUrl componentUrl = new ArchComponentUrl();
        componentUrl.setComponentId(component.getId());
        componentUrl.setMsg(component.getComponentName());
        path.stream().forEach(i->{
            if (Objects.nonNull(i.getUrl()) && Objects.nonNull(i.getMethod()) && Objects.isNull(baseMapper.getByComponentAndMethodAndUrl(component.getId(),i.getMethod(),i.getUrl()))){
                componentUrl.setId(null);
                componentUrl.setMethod(i.getMethod());
                componentUrl.setUrl(i.getUrl());
                saveOrUpdate(componentUrl);
            }
        });
    }

    @Override
    public ArchComponentUrl getByComponentIdAndUrlAndMethod(Integer componentId, String reqUrl, String method) {
        return baseMapper.getByComponentAndMethodAndUrl(componentId,reqUrl,method);
    }
}
