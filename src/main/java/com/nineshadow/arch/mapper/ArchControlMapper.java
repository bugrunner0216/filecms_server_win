package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchControl;

public interface ArchControlMapper extends BaseMapper<ArchControl> {
    int deleteByPrimaryKey(Integer id);

    ArchControl selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchControl record);

    int updateByPrimaryKey(ArchControl record);
}