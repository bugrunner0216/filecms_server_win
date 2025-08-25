package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchTask;
import org.apache.ibatis.annotations.Param;

import java.util.Date;
import java.util.List;

public interface ArchTaskMapper extends BaseMapper<ArchTask> {
    /**
     * 获取执行任务
     * @param type
     * @param execTime
     * @return
     */
    List<ArchTask> listByType(@Param("type") Integer type);

    /**
     * 获取每日要执行的任务
     * @param time          时间
     * @param toDayZhWeek   星期几
     * @return
     */
    List<ArchTask> listByExecTime(@Param("time") Date time, @Param("toDayZhWeek") String toDayZhWeek);
}
