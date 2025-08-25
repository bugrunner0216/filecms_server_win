package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchVideo;
import org.apache.ibatis.annotations.Param;

public interface ArchVideoMapper extends BaseMapper<ArchVideo> {
    ArchVideo getByFrameId(@Param("frameId") Integer frameId,@Param("columnId") Integer columnId);
}
