package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchDictItem;
import com.nineshadow.arch.mapper.ArchDictItemMapper;
import com.nineshadow.arch.service.IArchDictItemService;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

/**
 * *@Class:  ArchDictItemServiceImpl
 * *@author: xkn
 * *@create: 2022-07-14 17:46
 **/
@Slf4j
@Service
public class ArchDictItemServiceImpl extends ServiceImpl<ArchDictItemMapper, ArchDictItem> implements IArchDictItemService {

    @Override
    public IPage<ArchDictItem> getByDictId(IPage<ArchDictItem> page, Integer dictId) {
        LambdaQueryWrapper<ArchDictItem> query = new LambdaQueryWrapper<>();
        query.eq(ArchDictItem::getDictId, dictId);
        return page(page, query);
    }
}
