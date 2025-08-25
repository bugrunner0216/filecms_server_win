package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchUserFrame;

/**
 * *@Class:  IArchUserFrameService
 * *@author: xkn
 * *@create: 2022-07-19 14:23
 **/
public interface IArchUserFrameService extends IService<ArchUserFrame> {
    /**
     * 根据用户id和架体id获取用户架体顺序
     *
     * @param userId
     * @param frameId
     * @return
     */
    ArchUserFrame getByUserIdAndFrameId(Integer userId, Integer frameId);

    /**
     * 更新架体层级顺序
     * @param frameId 架体id
     * @param type    节顺序 0-先节后层 1-先层后节
     * @return
     */
    boolean updateUserFrameConfig(Integer frameId, Integer type);
}
