package com.nineshadow.arch.task;

import cn.hutool.core.date.DateUtil;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.nineshadow.arch.constant.LendStatusConstant;
import com.nineshadow.arch.constant.TemplateDataStatusConstant;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.FrameEnum;
import com.nineshadow.arch.enums.TaskTypeEnum;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.mapper.ArchLendRecordMapper;
import com.nineshadow.arch.mapper.ArchTaskMapper;
import com.nineshadow.arch.mapper.TemplateMapper;
import com.nineshadow.arch.service.IArchHardwareTaskService;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.time.DateUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import javax.annotation.Resource;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/16
 */
@Slf4j
@Component
public class BizTaskScheduler {

    @Resource
    ArchLendRecordMapper archLendRecordMapper;
    @Resource
    TemplateMapper templateMapper;
    @Resource
    ArchTaskMapper taskMapper;
    @Resource
    ArchFrameMapper frameMapper;
    @Autowired
    ThirtyUtil thirtyUtil;
    @Autowired
    private IArchHardwareTaskService hardwareTaskService;

    /**
     * 删除之前任务
     */
//    @Scheduled(fixedDelay = 1,timeUnit = TimeUnit.HOURS)
//    public void deleteTask(){
//        hardwareTaskService.remove(new LambdaQueryWrapper<ArchHardwareTask>().le(ArchHardwareTask::getTaskTimestamp,System.currentTimeMillis() - 60 * 60 * 1000));
//    }

//    @Scheduled(fixedDelay = 10, timeUnit = TimeUnit.MINUTES)
    public void execPerMin() {
        // 获取所有的区
        List<Long> areas = frameMapper.selectList(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.AREA.getKey()))
                .stream()
                .map(ArchFrame::getValueNumber)
                .map(PositionAllNode::new)
                .map(PositionAllNode::getArea)
                .collect(Collectors.toList());
        areas.forEach(area -> thirtyUtil.asynExecute(CmdEnum._0xC5.toParamDto(area.intValue())));
    }

    /**
     * 每小时执行
     */
    @Scheduled(cron = "0 0 * * * ?")
    @Transactional(timeout = 60)
    public void checkLendRecordStatus() {
        long begin = System.currentTimeMillis();
        List<ArchLendRecord> records = archLendRecordMapper.listExpireLendRecords();
        if (!records.isEmpty()) {
            List<Integer> ids = new ArrayList<>(records.size());
            records.forEach(record -> {
                templateMapper.updateStatus(CommonUtils.getTableNameById(record.getTableId()), record.getDataIds(), TemplateDataStatusConstant.TIMEOUT);
                ids.add(record.getId());
            });
            archLendRecordMapper.updateStatus(ids, LendStatusConstant.TIMEOUT);
        }
        log.info("check lend record status take {}ms", System.currentTimeMillis() - begin);
    }

    /**
     * 每天执行
     */
//    @Scheduled(cron = "0 0 0 * * ?")
    @Scheduled(cron = "0 * * * * ?")
    public void execTask() {
        Date begin = new Date();
        List<ArchTask> taskList = taskMapper.listByExecTime(begin,CommonUtils.getToDayZhWeek());
        ArchFrame frame;
        if (!CollectionUtils.isEmpty(taskList)){
            log.info("---------------------------Start performing daily tasks---------------------------");
            for (ArchTask task:taskList) {
                frame = frameMapper.selectById(task.getArea());
                if (Objects.isNull(frame)){
                    continue;
                }
                switch (TaskTypeEnum.getByType(task.getTaskType().intValue())){
                    case OPEN_POWER:
                        log.info("{}区开通电源",frame.getName());
                        thirtyUtil.asynExecute(CmdEnum._0xB5.toParamDto(frame.getNameNumber()));
                        break;
                    case CLOSE_POWER:
                        log.info("{}区关闭电源",frame.getName());
                        thirtyUtil.asynExecute(CmdEnum._0xB6.toParamDto(frame.getNameNumber()));
                        break;
                }
            }
            // 执行任务
            log.info("---------------------------End performing daily tasks {}ms---------------------------", System.currentTimeMillis() - begin.getTime());
        }
        // 开电源
//        List<ArchTask> openPowerTasks = taskMapper.listByType(TaskTypeEnum.OPEN_POWER.getType(),time);
//        openPowerTasks.forEach(task -> {
//                if (Objects.nonNull(task.getArea()) && !Objects.equals(task.getArea(), 0)) {
//                    thirtyUtil.asynExecute(CmdEnum._0xB5.toParamDto(task.getArea()));
//                }
//        });
        // 关电源
//        List<ArchTask> closePowerTasks = taskMapper.listByExecTime(time);
//        closePowerTasks.forEach(task -> {
//                if (Objects.nonNull(task.getArea()) && !Objects.equals(task.getArea(), 0)) {
//                    thirtyUtil.asynExecute(CmdEnum._0xB6.toParamDto(task.getArea()));
//                }
//        });
    }
}
