package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchTableHead;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchTableHeadMapper extends BaseMapper<ArchTableHead> {
    //查询库下的所有模板
    List<String> listTableNameByFrameId(@Param("frameId") Integer frameId);

    int deleteByPrimaryKey(Integer id);

    ArchTableHead selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchTableHead record);

    int updateByPrimaryKey(ArchTableHead record);

    /**
     * 根据库房ID和名称获取记录
     * @param frameId       库房Id
     * @param templateName  表名
     * @return
     */
    ArchTableHead getByName(@Param("frameId") Integer frameId, @Param("templateName") String templateName);
}
