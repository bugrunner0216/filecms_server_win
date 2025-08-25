package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchFrameControl;
import org.apache.ibatis.annotations.Param;

public interface ArchFrameControlMapper extends BaseMapper<ArchFrameControl> {

    ArchFrameControl getByFrameId(@Param("frameId") Integer frameId);
}
