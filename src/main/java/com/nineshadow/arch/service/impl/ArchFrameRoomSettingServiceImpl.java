package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameRoomSetting;
import com.nineshadow.arch.enums.PositionEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.ArchFrameRoomSettingMapper;
import com.nineshadow.arch.service.IArchFrameRoomSettingService;
import com.nineshadow.arch.service.IArchFrameService;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;
import java.util.Objects;

/**
 * 库房配置
 */
@Service
public class ArchFrameRoomSettingServiceImpl extends ServiceImpl<ArchFrameRoomSettingMapper, ArchFrameRoomSetting> implements IArchFrameRoomSettingService {

    @Override
    public ArchFrameRoomSetting getByFrameId(Integer frameId) {
        ArchFrameRoomSetting setting = baseMapper.getByFrameId(frameId);
        if (Objects.isNull(setting)){
            setting = new ArchFrameRoomSetting();
            ArchFrame frame = HallServer.frameService.getById(frameId);
            if (Objects.nonNull(frame)) {
                setting.setName(frame.getName());
            }
        }
        setting.addDefultValue();
        return setting;
    }

    @Override
    @Transactional
    public void saveOrUpdateSetting(ArchFrameRoomSetting roomSetting) {
        if (Objects.isNull(roomSetting.getId()) && Objects.isNull(roomSetting.getFrameId())){
            throw new IllegalArgumentException("库房ID不能为空");
        }
        if (StringUtils.isNotBlank(roomSetting.getName())){
            roomSetting.setName(roomSetting.getName().replace("-","_"));
        }
        roomSetting.addDefultValue();
        saveOrUpdate(roomSetting);
        ArchFrame frame = HallServer.frameService.getById(roomSetting.getFrameId());
        //如果修改了名称
        if (!frame.getName().equals(roomSetting.getName())){
            frame.setName(roomSetting.getName());
            frame.setValue(roomSetting.getName());
            frame.setValueNumber(roomSetting.getName());
            HallServer.frameService.updateById(frame);
            HallServer.frameService.updateSubordinateValue(frame);//更新下级内容
        }
    }

    public static void main(String[] args) {
        Object a = null;
        a.toString();
    }
}
