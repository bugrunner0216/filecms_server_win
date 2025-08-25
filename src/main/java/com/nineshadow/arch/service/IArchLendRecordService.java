package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchLendRecord;

import java.util.List;

/**
 * *@Class:  IArchLendRecordService
 * *@author: xkn
 * *@create: 2023-05-22 11:13
 **/
public interface IArchLendRecordService extends IService<ArchLendRecord> {
    /**
     * 统计外借记录
     * @param frameIds
     * @return
     */
    Long countByFrameIds(List<Integer> frameIds);

    /**
     * 获取外借记录
     * @param tableId
     * @param dataIds
     * @return
     */
    ArchLendRecord getByTableIdAndDataIds(Integer tableId, String dataIds);
}
