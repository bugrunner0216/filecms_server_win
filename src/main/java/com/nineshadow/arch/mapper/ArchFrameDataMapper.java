package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchFrameData;
import com.nineshadow.arch.vo.ArchiveBoxsVo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchFrameDataMapper extends BaseMapper<ArchFrameData> {
    int deleteByPrimaryKey(Integer id);

    ArchFrameData selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchFrameData record);

    int updateByPrimaryKey(ArchFrameData record);

    Integer boxCount(@Param("frameId") Integer frameId);

    Long countByFrameIds(@Param("frameIds") List<Integer> frameIds);

    List<ArchiveBoxsVo> getArchiveBoxs(@Param("frameIds") List<Integer> frameIds);

    Long countByFrameId(@Param("frameId") Integer frameId);
}
