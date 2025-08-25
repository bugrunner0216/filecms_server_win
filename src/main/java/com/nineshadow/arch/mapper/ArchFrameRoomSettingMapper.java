package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchFrameRoomSetting;
import org.apache.ibatis.annotations.Param;

public interface ArchFrameRoomSettingMapper extends BaseMapper<ArchFrameRoomSetting> {

    ArchFrameRoomSetting getByFrameId(@Param("frameId") Integer frameId);
}
