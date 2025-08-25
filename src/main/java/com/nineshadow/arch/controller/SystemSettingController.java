package com.nineshadow.arch.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.thirtypart.entity.SoundSettingEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;
import java.util.List;
import java.util.Objects;

/**
 * *@Class:  SystemConfigController
 * *@author: xkn
 * *@create: 2022-07-20 20:19
 **/
@Slf4j
@RestController
@RequestMapping("system/setting")
public class SystemSettingController {
    @Autowired
    private IArchSoundService soundService;

    @Autowired
    private IArchTaskService taskService;
    @Autowired
    private IArchVideoService videoService;

    @Autowired
    private IArchSmsAlarmService smsAlarmService;
    @Autowired
    private IArchUnitService unitService;
    @Autowired
    private ThirtyUtil thirtyUtil;
    @Resource
    private ArchFrameMapper archFrameMapper;

    /**
     * 获取语音配置
     *
     * @return
     */
    @GetMapping("sound")
    public Result<?> sound(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                           @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<ArchSound> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取语音配置成功", soundService.page(page));
    }

    /**
     * 保存或更新新语音配置
     *
     * @param sound
     * @return
     */
    @PostMapping("updateSound")
    public Result<?> updateSound(@RequestBody List<ArchSound> sound) {
        sound.forEach(i -> {
            ArchFrame archFrame = archFrameMapper.selectById(i.getAreaId());
            PositionAllNode allNode = new PositionAllNode(archFrame.getValueNumber());
            soundService.saveUpdateArchSoundById(i);
            SoundSettingEntity soundSettingEntity = new SoundSettingEntity(
                    i.getFrameAlias(),
                    i.getGoodsAlias(),
                    i.getLocalOpenDesc(),
                    i.getRemoteOpenDesc(),
                    i.getLocalCloseDesc(),
                    i.getRemoteCloseDesc()
            );
            thirtyUtil.asynExecute(
                    CmdEnum._0xBC.toParamDto(allNode.getArea().intValue()).addParam(soundSettingEntity)
            );
        });
//        if (!soundService.saveUpdateArchSoundById(sound)){
//            return Result.error("已存在区语音记录");
//        }
        return Result.OK("保存语音配置成功");
    }

    /**
     * 删除语音配置
     *
     * @param id
     * @return
     */
    @DeleteMapping("deleteSound")
    public Result<?> deleteSound(@RequestParam Integer id) {
        return Result.OK("删除语音配置成功", soundService.removeById(id));
    }

    /**
     * 获取任务管理列表
     *
     * @return
     */
    @GetMapping("task")
    public Result<?> task(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                          @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        // todo 执行任务
        IPage<ArchTask> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取任务管理列表", taskService.page(page));
    }

    /**
     * 保存任务配置
     *
     * @param list
     * @return
     */
    @PostMapping("taskSave")
    public Result<?> taskSave(@RequestBody List<ArchTask> list) {
//        List<ArchTask> list = JSONArray.parseArray(json, ArchTask.class);
        return Result.OK("保存任务配置", taskService.saveOrUpdateBatch(list));
    }

    /**
     * 删除任务记录
     *
     * @param id
     * @return
     */
    @DeleteMapping("deleteTask")
    public Result<?> deleteTask(@RequestParam Integer id) {
        taskService.removeById(id);
        return Result.OK("删除任务记录成功");
    }

    /**
     * 获取网络视频列表
     *
     * @return
     */
    @GetMapping("video")
    public Result<?> video(@RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                           @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<ArchVideo> page = new Page<>(pageNo, pageSize);
        return Result.OK("获取任务管理列表", videoService.page(page));
    }


    /**
     * 更新网络视频
     *
     * @return
     */
    @PostMapping("updateVideo")
    public Result<?> updateVideo(@RequestBody List<ArchVideo> video) {
        try {
            for (ArchVideo archVideo : video) {
                videoService.saveOrUpdateVideo(archVideo);
            }
//            videoService.saveOrUpdateVideo(video);
        } catch (Exception e) {
            return Result.error(e.getMessage());
        }
        return Result.OK("更新网络视频成功");
    }

    /**
     * 删除网络视频
     *
     * @param id
     * @return
     */
    @DeleteMapping("deleteVideo")
    public Result<?> deleteVideo(@RequestParam Integer id) {
        return Result.OK("删除网络视频成功", videoService.removeById(id));
    }

    /**
     * 短信报警列表
     *
     * @param alarmType 0温湿度 1外借超时
     * @return
     */
    @GetMapping("alarm")
    public Result<?> alarm(@RequestParam(defaultValue = "0") Integer alarmType) {
        return Result.OK("获取短信报警列表成功", smsAlarmService.getOne(new LambdaQueryWrapper<ArchSmsAlarm>().eq(ArchSmsAlarm::getAlarmType, alarmType)));
    }

    /**
     * 删除短信报警
     *
     * @param list
     * @return
     */
    @DeleteMapping("deleteAlarm")
    public Result<?> deleteAlarm(@RequestBody List<ArchSmsAlarm> list) {
//        List<ArchSmsAlarm> list = JSONArray.parseArray(json,ArchSmsAlarm.class);
        return Result.OK("删除短信报警成功", smsAlarmService.removeBatchByIds(list));
    }

    /**
     * 添加短信报警
     *
     * @param archSmsAlarm
     * @return
     */
    @PostMapping("addAlarm")
    public Result<?> addAlarm(@RequestBody ArchSmsAlarm archSmsAlarm) {
        if (StringUtils.isBlank(archSmsAlarm.getAlarmPhone())) {
            return Result.error("请提供报警手机号");
        }
        if (Objects.isNull(archSmsAlarm.getAlarmType())) {
            return Result.error("请提供报警类型");
        }
        return Result.OK("保存短信报警成功", smsAlarmService.updateById(archSmsAlarm));
    }

    /**
     * 保存单位配置
     *
     * @param unit
     * @return
     */
    @PostMapping("unit")
    public Result<?> unit(@RequestBody ArchUnit unit) {
        if (StringUtils.isBlank(unit.getUnitLogo())) {
            return Result.error("请输入单位logo");
        }
        if (StringUtils.isBlank(unit.getUnitName())) {
            return Result.error("请输入单位名称");
        }
        unitService.save(unit);
        return Result.OK("保存单位配置成功");
    }
}
