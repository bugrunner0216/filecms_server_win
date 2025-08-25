package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchHumiture;
import com.nineshadow.arch.vo.HumitureVo;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface ArchHumitureMapper extends BaseMapper<ArchHumiture> {
    List<HumitureVo> listByFrameIdAndTime(@Param("frameId") Long frameId, @Param("startTime") String startTime, @Param("endTime") String endTime);
}
