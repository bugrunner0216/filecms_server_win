package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchTag;

public interface ArchTagMapper extends BaseMapper<ArchTag> {
    int deleteByPrimaryKey(Integer id);

    ArchTag selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchTag record);

    int updateByPrimaryKey(ArchTag record);
}