package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchTableColumns;
import org.apache.ibatis.annotations.Param;

public interface ArchTableColumnsMapper extends BaseMapper<ArchTableColumns> {
    int deleteByPrimaryKey(Integer id);

    ArchTableColumns selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchTableColumns record);

    int updateByPrimaryKey(ArchTableColumns record);

    ArchTableColumns selectByTableId(@Param("tableId") Integer tableId);
}
