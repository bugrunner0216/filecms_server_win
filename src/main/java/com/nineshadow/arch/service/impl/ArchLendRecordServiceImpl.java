package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchLendRecord;
import com.nineshadow.arch.mapper.ArchLendRecordMapper;
import com.nineshadow.arch.service.IArchLendRecordService;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.util.List;

/**
 * *@Class:  ArchLendRecordServiceImpl
 * *@author: xkn
 * *@create: 2023-05-22 11:14
 **/
@Service
public class ArchLendRecordServiceImpl extends ServiceImpl<ArchLendRecordMapper, ArchLendRecord> implements IArchLendRecordService {

    @Override
    public Long countByFrameIds(List<Integer> frameIds) {
        if (CollectionUtils.isEmpty(frameIds)){
            return 0L;
        }
        return baseMapper.countByFrameIds(frameIds);
    }

    @Override
    public ArchLendRecord getByTableIdAndDataIds(Integer tableId, String dataIds) {
        return getOne(new LambdaQueryWrapper<ArchLendRecord>().eq(ArchLendRecord::getTableId,tableId).eq(ArchLendRecord::getDataIds,dataIds).last("limit 1"));
    }
}
