package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchDictItem;

public interface ArchDictItemMapper extends BaseMapper<ArchDictItem> {
    int deleteByPrimaryKey(Integer id);

    ArchDictItem selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchDictItem record);

    int updateByPrimaryKey(ArchDictItem record);
}
