package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchSmsAlarm;

public interface ArchSmsAlarmMapper extends BaseMapper<ArchSmsAlarm> {
    int deleteByPrimaryKey(Integer id);

    ArchSmsAlarm selectByPrimaryKey(Integer id);

    int updateByPrimaryKeySelective(ArchSmsAlarm record);

    int updateByPrimaryKey(ArchSmsAlarm record);
}
