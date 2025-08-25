package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchFrameRoomSetting;

/**
 * 库房设置
 */
public interface IArchFrameRoomSettingService extends IService<ArchFrameRoomSetting> {
    /**
     * 根据库房Id获取库房设置
     * @param frameId 库房根节点Id
     * @return
     */
    ArchFrameRoomSetting getByFrameId(Integer frameId);

    /**
     * 保存库存配置
     * @param roomSetting
     */
    void saveOrUpdateSetting(ArchFrameRoomSetting roomSetting);
}
