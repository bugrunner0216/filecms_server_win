package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchUnit;

public interface ArchUnitMapper extends BaseMapper<ArchUnit> {
    int deleteByPrimaryKey(Integer id);

    ArchUnit selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchUnit record);

    int updateByPrimaryKey(ArchUnit record);
}
