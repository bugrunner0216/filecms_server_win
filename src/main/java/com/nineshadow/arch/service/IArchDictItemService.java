package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchDictItem;

import java.util.List;

/**
 * *@Class:  IArchDictItemService
 * *@author: xkn
 * *@create: 2022-07-14 17:44
 **/
public interface IArchDictItemService extends IService<ArchDictItem> {
    /**
     * 根据字典id获取字典项
     *
     * @param dictId
     * @return
     */
    IPage<ArchDictItem> getByDictId(IPage<ArchDictItem> page, Integer dictId);
}
