package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchUserFrame;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchUserFrameMapper;
import com.nineshadow.arch.service.IArchUserFrameService;
import org.springframework.stereotype.Service;

import java.util.Objects;

/**
 * *@Class:  ArchUserFrameServiceImpl
 * *@author: xkn
 * *@create: 2022-07-19 14:24
 **/
@Service
public class ArchUserFrameServiceImpl extends ServiceImpl<ArchUserFrameMapper, ArchUserFrame> implements IArchUserFrameService {

    @Override
    public ArchUserFrame getByUserIdAndFrameId(Integer userId, Integer frameId) {
        return baseMapper.getByUserIdAndFrameId(userId, frameId);
    }

    @Override
    public boolean updateUserFrameConfig(Integer frameId, Integer type) {
        Integer userId = StpUtil.getLoginIdAsInt();
        ArchUserFrame userFrame = getByUserIdAndFrameId(userId, frameId);
        if (Objects.isNull(userFrame)) {
            userFrame = new ArchUserFrame();
            userFrame.setUserId(userId);
            userFrame.setFrameId(frameId);
            userFrame.setType(type);
            save(userFrame);
        } else {
            userFrame.setType(type);
            updateById(userFrame);
        }
        return true;
    }
}
