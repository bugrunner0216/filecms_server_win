package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchTableField;

import java.util.List;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
public interface IArchTableFieldService extends IService<ArchTableField> {
    /**
     * 根据字典id统计数量
     *
     * @param dictId
     * @return
     */
    Long countByDictId(Integer dictId);

    /**
     * 根据表id获取表字段
     * @param tableId
     * @return
     */
    List<ArchTableField> getByTableId(Integer tableId);
}
