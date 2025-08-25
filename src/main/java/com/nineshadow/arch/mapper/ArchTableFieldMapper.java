package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchTableField;

public interface ArchTableFieldMapper extends BaseMapper<ArchTableField> {
    int deleteByPrimaryKey(Integer id);

    ArchTableField selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchTableField record);

    int updateByPrimaryKey(ArchTableField record);
}
