package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameSetting;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.mapper.ArchFrameSettingMapper;
import com.nineshadow.arch.service.IArchFrameSettingService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Objects;

/**
 * *@Class:  ArchFrameSettingServiceImpl
 * *@author: xkn
 * *@create: 2023-01-16 11:15
 **/
@Service
public class ArchFrameSettingServiceImpl extends ServiceImpl<ArchFrameSettingMapper, ArchFrameSetting> implements IArchFrameSettingService {
    @Resource
    private ArchFrameMapper frameMapper;

    @Override
    public Integer getIdByUserId(Integer userId) {
        return baseMapper.getIdByUserId(userId);
    }

    @Override
    public ArchFrameSetting getByUserId(Integer userId) {
        ArchFrameSetting frameSetting = baseMapper.getByUserId(userId);
        if (Objects.isNull(frameSetting)){
            frameSetting = new ArchFrameSetting();
            frameSetting.setColumns(2);
            frameSetting.setNode(1);
            frameSetting.setFaceType(0);
            frameSetting.setNum(30);
            frameSetting.setOrderType(0);
        }
        return frameSetting;
    }

    @Override
    public ArchFrameSetting getByFrameId(Integer groupId) {
        ArchFrameSetting frameSetting = null;
        if (Objects.nonNull(groupId)){
            frameSetting = baseMapper.getByUserId(groupId);
        }
        if (Objects.isNull(frameSetting)){
            frameSetting = new ArchFrameSetting();
            frameSetting.setColumns(2);
            frameSetting.setLayer(7);
            frameSetting.setNode(1);
            frameSetting.setNum(30);
            frameSetting.setOrderType(0);
            frameSetting.setFaceType(0);
            frameSetting.setLeftName("");
            frameSetting.setRightName("");
            frameSetting.setNodeOrder(0);
            frameSetting.setStoreyNameOrder(1);
        }
        return frameSetting;
    }

    @Override
    public void updateOrderTypeByFrameId(Integer frameId, Integer orderType) {
        update(new LambdaUpdateWrapper<ArchFrameSetting>()
                .eq(ArchFrameSetting::getUserId,frameId)
                .set(ArchFrameSetting::getOrderType,orderType)
        );
    }
}
