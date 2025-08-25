package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchFrameData;
import com.nineshadow.arch.mapper.ArchFrameDataMapper;
import com.nineshadow.arch.service.IArchFrameDataService;
import com.nineshadow.arch.vo.ArchiveBoxsVo;
import org.springframework.stereotype.Service;
import org.springframework.util.CollectionUtils;

import java.util.List;
import java.util.Objects;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/20
 */
@Service
public class ArchFrameDataServiceImpl extends ServiceImpl<ArchFrameDataMapper, ArchFrameData> implements IArchFrameDataService {
    @Override
    public Long countByFrameIds(List<Integer> frameIds) {
        if (CollectionUtils.isEmpty(frameIds)){
            return 0L;
        }
        return baseMapper.countByFrameIds(frameIds);
    }

    @Override
    public Long countByFrameId(Integer frameId) {
        if (Objects.isNull(frameId)){
            return 0L;
        }
        return baseMapper.countByFrameId(frameId);
    }

    @Override
    public List<ArchiveBoxsVo> getArchiveBoxs(List<Integer> frameIds) {
        if (CollectionUtils.isEmpty(frameIds)){
            return null;
        }
        return baseMapper.getArchiveBoxs(frameIds);
    }

    @Override
    public void removeByTableIdAndDataId(Integer tableId, Integer dataId) {
        if (Objects.isNull(tableId)){
            return;
        }
        LambdaQueryWrapper<ArchFrameData> query = new LambdaQueryWrapper<>();
        query.eq(ArchFrameData::getTableId,tableId);
        if (Objects.nonNull(dataId)) {
            query.eq(ArchFrameData::getDataId, dataId);
        }
        remove(query);
    }

    @Override
    public ArchFrameData getTableIdAndDataId(Integer tableId, Integer dataId) {
        return getOne(new LambdaQueryWrapper<ArchFrameData>().eq(ArchFrameData::getTableId,tableId).eq(ArchFrameData::getDataId,dataId).last("limit 1"));
    }
}
