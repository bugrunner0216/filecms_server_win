package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchDict;

/**
 * *@Class:  IDictService
 * *@author: xkn
 * *@create: 2022-07-14 10:15
 **/
public interface IArchDictService extends IService<ArchDict> {
    /**
     * 根据字典名称获取字典
     *
     * @param dictName
     * @return
     */
    ArchDict getByDictName(String dictName);
}
