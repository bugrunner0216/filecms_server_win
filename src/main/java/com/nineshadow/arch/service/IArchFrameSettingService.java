package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameSetting;

/**
 * *@Class:  IArchFrameSettingService
 * *@author: xkn
 * *@create: 2023-01-16 11:14
 **/
public interface IArchFrameSettingService extends IService<ArchFrameSetting> {
    /**
     * 根据用户id获取配置id
     * @param userId
     * @return
     */
    Integer getIdByUserId(Integer userId);

    /**
     * 根据用户id获取用户配置
     * @param userId
     * @return
     */
    ArchFrameSetting getByUserId(Integer userId);

    /**
     * 根据架体ID获取团体配置
     * @param groupId 团体ID
     * @return
     */
    ArchFrameSetting getByFrameId(Integer groupId);

    /**
     * 修改层节顺序
     * @param frameId   上级ID
     * @param orderType 层顺序
     */
    void updateOrderTypeByFrameId(Integer frameId, Integer orderType);
}
