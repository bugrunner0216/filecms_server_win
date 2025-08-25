package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import cn.hutool.core.stream.CollectorUtil;
import com.alibaba.fastjson2.JSON;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.CommonEnum;
import com.nineshadow.arch.enums.TaskResType;
import com.nineshadow.arch.mapper.ArchHardwareTaskMapper;
import com.nineshadow.arch.mapper.TemplateMapper;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.thirtypart.dto.ParamDto;
import com.nineshadow.arch.thirtypart.entity.ReturnParamEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;

import java.util.*;
import java.util.stream.Collectors;

/**
 * *@Class:  ArchBrowserServiceImpl
 * *@author: xkn
 * *@create: 2022-07-18 10:08
 **/
@Slf4j
@Service
public class ArchHardwareTaskServiceImpl extends ServiceImpl<ArchHardwareTaskMapper, ArchHardwareTask> implements IArchHardwareTaskService {

    @Autowired
    private ThirtyUtil thirtyUtil;
    @Autowired
    private TemplateMapper templateMapper;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchUserService userService;
    @Autowired
    private IArchLogService logService;
    //上一次刷新的需要
    private Integer lastFlushIndex;
    @Override
    public Integer getMaxNum() {
        return this.baseMapper.getMaxNum();
    }

    @Override
    public ArchHardwareTask getByNumber(Integer number) {
        return this.getOne(
                new LambdaQueryWrapper<ArchHardwareTask>()
                        .eq(ArchHardwareTask::getTaskNumber, number)
                        .last("limit 1")
        );
    }

    @Override
    public List<ArchHardwareTask> listByTimestamp(Long timestamp) {
        return this.list(
                new LambdaQueryWrapper<ArchHardwareTask>()
                        .eq(ArchHardwareTask::getTaskTimestamp, timestamp)
        );
    }

    @Override
    public List<ArchHardwareTask> batchTask(List<ArchHardwareTask> tasks) {
        if (tasks.isEmpty()) return Collections.emptyList();
        // 刷新任务
        if (Objects.nonNull(tasks.get(0).getId())) {
            //TODO 20230918 xkn修改
            return listByIds(tasks.stream().map(ArchHardwareTask::getId).collect(Collectors.toList()));
        }
        // 保存任务
        long timestamp = System.currentTimeMillis();
        Integer maxNum = Optional.ofNullable(getMaxNum()).orElse(0);
        //TODO 20230918 xkn修改
        if (maxNum + tasks.size() > 250){
            throw new RuntimeException("下发任务失败,任务编号超过250");
        }
        for (ArchHardwareTask task : tasks) {
            task.setTaskTimestamp(timestamp);
            task.setStatus(CommonEnum.NO.getType());
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(CommonUtils.getTableNameById(task.getTableId()), task.getDataId().toString());
            ArchFrame frame = frameService.getById(baseInfo.getPosition());
            task.setRowId(frame.getNameNumber());
            task.setTaskNumber(++maxNum);
            task.setCreateTime(new Date());
            save(task);
        }
        //下发命令
//        int size = tasks.size();
//        for (int i = 0; i < size; i += batchSize) {
//            submitData2Hardware(tasks.subList(i, endIndex));
//        }
        //先发10条
        submitData2Hardware(tasks.subList(0, Math.min(10, tasks.size())));
        int uid = StpUtil.getLoginIdAsInt();// 用户id
        ArchUser user = userService.getById(uid);
        ArchLog archLog = new ArchLog();
        archLog.setUserId(uid);
        archLog.setNumber(user.getNumber());
        archLog.setContent("批量任务");
        archLog.setPostionChange("下发" + tasks.size() + "条任务");
        logService.save(archLog);
        return tasks;
    }

    /**
     * 下发所有区(-1)所有列(0xFF)批量任务
     *
     * @param tasks
     */
    private void submitData2Hardware(List<ArchHardwareTask> tasks) {
        ArchHardwareTask task = new ArchHardwareTask();
        task.setTaskNumber(0);
        if (!CollectionUtils.isEmpty(tasks)){
            task = tasks.get(0);
        }
        lastFlushIndex = task.getTaskNumber();
        //TODO 20230918 xkn修改
//        List<Integer> taskStates = new ArrayList<>();
//        List<String> taskStatesDesc = new ArrayList<>();
//        for (int i = 0; i < tasks.size(); i++) {
//            ArchHardwareTask task = tasks.get(i);
//            taskStates.add(task.getStatus() + 1);
//            taskStatesDesc.add(task.getTaskDesc());
//        }
        List<Integer> taskStates  = tasks.stream().map(i->i.getStatus()+1).collect(Collectors.toList());
        if (tasks.size() < 10){
            for (int i=0;i<10-tasks.size();i++) {
                taskStates.add(0);
            }
        }
        int num = tasks.size()%5;
        if(num > 0){
            ArchHardwareTask archHardwareTask = new ArchHardwareTask();
            archHardwareTask.setTaskDesc("");
            archHardwareTask.setTaskDesc2("");
            for (int i=0;i < 5-num;i++) {
                tasks.add(archHardwareTask);
            }
        }
        ParamDto paramDto = CmdEnum._0x60.toParamDto(-1)
                .addParam("rowId", 0xFF)
                .addParam("taskCount", tasks.size())
                .addParam("startIndex", task.getTaskNumber())
                .addParam("taskStates", taskStates);
        thirtyUtil.synExecute(paramDto);
        // 将任务状态描述分成大小为5的子列表
        List<List<ArchHardwareTask>> subLists = CommonUtils.splitList(tasks, 5);
        try {
            for (List<ArchHardwareTask> subList : subLists) {
                ParamDto paramDto1 = CmdEnum._0x61.toParamDto(-1)
                        .addParam("rowId", 0xFF)
                        .addParam("startIndex", subList.get(0).getTaskNumber())
                        .addParam("taskStates", subList.stream().map(ArchHardwareTask::getTaskDesc2).collect(Collectors.toList()));
                thirtyUtil.asynExecute(paramDto1);
                if (subLists.size() > 1) {
                    Thread.sleep(500);
                }
            }
        } catch (Exception e){
            e.printStackTrace();
            log.error("下发任务失败{}",e.getMessage());
        }
    }

    @Autowired
    private IArchTemplateService archTemplateService;

    @Transactional
    @Override
    public void handleHardwareData(ReturnParamEntity params) throws InterruptedException {
        int resTypeCode = params.getResTypeCode();
        int number = params.getNumber();
        switch (resTypeCode) {
            case TaskResType.FLUSH:
                Taskflush(number);
                break;
            case TaskResType.OPEN:
                ArchHardwareTask task = getByNumber(number);
                // 远程开架信息
                String tableName = CommonUtils.getTableNameById(task.getTableId());
                BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, String.valueOf(task.getDataId()));
                ArchFrame frame = frameService.getById(baseInfo.getPosition());
                archTemplateService.open(0, frame.getValue(), baseInfo.getName(), baseInfo.getSn(), task.getDataId(), task.getTableId());
//                PositionAllNode allNode = new PositionAllNode(frame.getValue());
                // 开架操作
//                thirtyUtil.asynExecute(CmdEnum._0xC0.toParamDto(allNode.getArea().intValue()).addParam("rowId", allNode.getColumn()));
                frame.setOpenFlag(CommonEnum.YES.getType());
                frameService.updateById(frame);
                // 语音播报
                // String audioData = String.format(
                //         "%s处档案条码为%s的%s正在开架",
                //         frame.getValue(),
                //         baseInfo.getSn(),
                //         baseInfo.getName()
                // );
                // byte[] audioDataBytes;
                // try {
                //     audioDataBytes = audioData.getBytes("gbk");
                // } catch (UnsupportedEncodingException e) {
                //     throw new RuntimeException(e);
                // }
                // thirtyUtil.asynExecute(
                //         CmdEnum._0xB9.toParamDto(1)
                //                 .addParam("audioLength", audioDataBytes.length)
                //                 .addParam("audioData", audioDataBytes)
                // );
                ArchHardwareTask task2 = getByNumber(number);
                task2.setStatus(CommonEnum.TWO.getType());
                updateById(task2);
                Thread.sleep(3000);
                Taskflush(lastFlushIndex);
                break;
            case TaskResType.MARK:
                ArchHardwareTask task1 = getByNumber(number);
                task1.setStatus(CommonEnum.YES.getType());
                updateById(task1);
                Taskflush(lastFlushIndex);
                break;
            case TaskResType.LOAD:
                sendload();
                break;
            case TaskResType.DELETE:
                //TODO 20230918 xkn修改
                TaskRemove();
                break;
            default:

        }
    }

    /**
     * 删除任务
     */
    private void TaskRemove() {
        remove(new LambdaQueryWrapper<>());
        submitData2Hardware(new ArrayList<>());
    }

    /**
     * 任务刷新
     * @param number
     */
    private void Taskflush(int number) {
        List<ArchHardwareTask> hardwareTasks = list(new LambdaQueryWrapper<ArchHardwareTask>().ge(ArchHardwareTask::getTaskNumber,number).last("limit 10"));
        if (!CollectionUtils.isEmpty(hardwareTasks)) {
//                    int batchSize = 10;
//                    int size = hardwareTasks.size();
//                    for (int i = 0; i < size; i += batchSize) {
//                        int endIndex = Math.min(i + batchSize, size);
//                        submitData2Hardware(hardwareTasks.subList(i, endIndex));
//                    }
            submitData2Hardware(hardwareTasks);
        }
    }

    @Override
    public void sendload() {
        //重新发送未操作的数据
        List<ArchHardwareTask> hardwareTask = list(
                new LambdaQueryWrapper<ArchHardwareTask>()
                .eq(ArchHardwareTask::getStatus,0)
                .last("limit 10")
        );
        if (!CollectionUtils.isEmpty(hardwareTask)) {
            submitData2Hardware(hardwareTask);
        } else {
            submitData2Hardware(new ArrayList<>());
        }
    }

    private List<ArchHardwareTask> listByRowId(Integer rowId) {
        return list(
                new LambdaQueryWrapper<ArchHardwareTask>()
                        .eq(ArchHardwareTask::getRowId, rowId)
                        .eq(ArchHardwareTask::getStatus, CommonEnum.NO.getType())
        );
    }

    public static void main(String[] args) {
        System.out.println(Integer.parseInt(""));
    }
}
