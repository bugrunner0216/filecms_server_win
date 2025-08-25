package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchDict;
import com.nineshadow.arch.mapper.ArchDictMapper;
import com.nineshadow.arch.service.IArchDictService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * *@Class:  DictServiceImpl
 * *@author: xkn
 * *@create: 2022-07-14 10:16
 **/
@Slf4j
@Service
public class ArchDictServiceImpl extends ServiceImpl<ArchDictMapper, ArchDict> implements IArchDictService {

    @Override
    public ArchDict getByDictName(String dictName) {
        return baseMapper.getByDictName(dictName);
    }
}
