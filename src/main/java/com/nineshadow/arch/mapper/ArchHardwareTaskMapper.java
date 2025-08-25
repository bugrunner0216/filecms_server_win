package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchHardwareTask;

public interface ArchHardwareTaskMapper extends BaseMapper<ArchHardwareTask> {
    Integer getMaxNum();
}
