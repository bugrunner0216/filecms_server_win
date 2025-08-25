package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchCodeRule;

public interface ArchCodeRuleMapper extends BaseMapper<ArchCodeRule> {
    int deleteByPrimaryKey(Integer id);

    ArchCodeRule selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchCodeRule record);

    int updateByPrimaryKey(ArchCodeRule record);
}