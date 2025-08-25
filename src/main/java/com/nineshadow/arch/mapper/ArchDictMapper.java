package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchDict;
import org.apache.ibatis.annotations.Param;

public interface ArchDictMapper extends BaseMapper<ArchDict> {
    int deleteByPrimaryKey(Integer id);

    ArchDict selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchDict record);

    int updateByPrimaryKey(ArchDict record);

    ArchDict getByDictName(@Param("dictName") String dictName);
}
