package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchSound;
import org.apache.ibatis.annotations.Param;

public interface ArchSoundMapper extends BaseMapper<ArchSound> {
    ArchSound getByFrameId(@Param("frameId") Integer frameId);
}
