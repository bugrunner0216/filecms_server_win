package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchOpenControl;

public interface ArchOpenControlMapper extends BaseMapper<ArchOpenControl> {
    int deleteByPrimaryKey(Integer id);

    ArchOpenControl selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchOpenControl record);

    int updateByPrimaryKey(ArchOpenControl record);
}