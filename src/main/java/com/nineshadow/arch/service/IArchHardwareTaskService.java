package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchHardwareTask;
import com.nineshadow.arch.thirtypart.entity.ReturnParamEntity;

import java.util.List;

/**
 * *@Class:  IArchBrowserService
 * *@author: xkn
 * *@create: 2022-07-18 10:07
 **/
public interface IArchHardwareTaskService extends IService<ArchHardwareTask> {
    Integer getMaxNum();

    ArchHardwareTask getByNumber(Integer number);

    List<ArchHardwareTask> listByTimestamp(Long timestamp);

    List<ArchHardwareTask> batchTask(List<ArchHardwareTask> tasks);

    void handleHardwareData(ReturnParamEntity params) throws InterruptedException;

    /**
     * 重新载入批量任务
     */
    void sendload();
}
