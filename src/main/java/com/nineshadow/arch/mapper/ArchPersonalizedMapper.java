package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchPersonalized;

public interface ArchPersonalizedMapper extends BaseMapper<ArchPersonalized> {
    int deleteByPrimaryKey(Integer id);

    ArchPersonalized selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchPersonalized record);

    int updateByPrimaryKey(ArchPersonalized record);
}
