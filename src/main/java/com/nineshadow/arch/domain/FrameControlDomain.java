package com.nineshadow.arch.domain;

import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchFrameControl;
import com.nineshadow.arch.entity.PositionAllNode;
import com.nineshadow.arch.enums.CommonEnum;
import com.nineshadow.arch.enums.frame.control.FrameControlTypeEnum;
import com.nineshadow.arch.mapper.ArchFrameControlMapper;
import com.nineshadow.arch.mapper.ArchFrameMapper;
import com.nineshadow.arch.param.frame.control.FrameControlParam;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.thirtypart.entity.FrameParamSettingEntity;
import com.nineshadow.arch.thirtypart.entity.IpPortEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.annotation.Resource;
import java.util.Objects;

/**
 * 架体控制
 * @author xkn
 * @date 2023年10月29日 22:45
 */
@Service
@Slf4j
public class FrameControlDomain {

    @Autowired
    private ThirtyUtil thirtyUtil;
    @Resource
    private ArchFrameControlMapper archFrameControlMapper;
    @Resource
    private ArchFrameMapper archFrameMapper;

    @Autowired
    private IArchFrameService archFrameService;

    public void setSteeing(FrameControlParam archFrameControl){


        FrameControlTypeEnum type = FrameControlTypeEnum.getByKey(archFrameControl.getType());
        //保存设置
        if (Objects.isNull(archFrameControl.getId())) {
            archFrameControlMapper.insert(archFrameControl);
        } else {
            archFrameControlMapper.updateById(archFrameControl);
        }
        ArchFrame archFrame = archFrameMapper.selectById(archFrameControl.getFrameId());
        PositionAllNode allNode = new PositionAllNode(archFrame.getValueNumber());
        switch (type){
            case EMERGENCY_STOP:
                // 急停
                if (Objects.equals(archFrameControl.getScramFlag().intValue(), 1)) {
                    thirtyUtil.asynExecute(CmdEnum._0xC3.toParamDto(allNode.getArea().intValue()));
                }
                break;
            case VOICE_SWITCH:
                break;
            case UNLOCK_THE_LOCK_FRAME:
                // 锁定解锁
                thirtyUtil.asynExecute(CmdEnum._0xB8.toParamDto(allNode.getArea().intValue()).addParam("opCode", archFrameControl.getLockFlag()));
                archFrameService.update(
                        new LambdaUpdateWrapper<ArchFrame>().eq(ArchFrame::getId, archFrameControl.getFrameId())
                                .set(ArchFrame::getLockFlag,archFrameControl.getLockFlag())// Math.abs(archFrameControl.getLockFlag() - 1)
                );
                break;
            case AIRY:
                // 通风
                if (archFrameControl.getVentilateFlag() == 1) {
                    thirtyUtil.asynExecute(CmdEnum._0xCA.toParamDto(allNode.getArea().intValue()));
                }
                break;
            case CLOSED_SHELF:
                //闭架
                if (archFrameControl.getCloseFlag() == 1) {
                    // 闭架操作
                    thirtyUtil.asynExecute(CmdEnum._0xC1.toParamDto(allNode.getArea().intValue()));
                    // 区下所有下级列闭架
                    archFrameMapper.updateOpenFlagByParent(archFrameControl.getFrameId(), CommonEnum.NO.getType());
                }
                break;
            case SAVE:
                // ETH配置
                thirtyUtil.setIpPort(new IpPortEntity(String.valueOf(System.currentTimeMillis()), archFrameControl.getEthIp(), Objects.isNull(archFrameControl.getEthPort())? "" : archFrameControl.getEthPort().toString()));
                // 温湿度阈值
                thirtyUtil.asynExecute(
                        CmdEnum._0xB7.toParamDto(allNode.getArea().intValue())
                                .addParam("maxTempGate", archFrameControl.getMaxTemp())
                                .addParam("maxHumidityGate", archFrameControl.getMaxHumidity())
                );
                // 架体配置
                FrameParamSettingEntity setting = new FrameParamSettingEntity();
                BeanUtils.copyProperties(archFrameControl, setting);
                setting.setMaxTemp(setting.getMaxTemp());
                thirtyUtil.asynExecute(CmdEnum._0x66.toParamDto(allNode.getArea().intValue()).addParam(setting));
                break;
            case SWITCH_ON:
                thirtyUtil.asynExecute(CmdEnum._0xB5.toParamDto(allNode.getArea().intValue()));
                break;
            case POWER_OFF:
                thirtyUtil.asynExecute(CmdEnum._0xB6.toParamDto(allNode.getArea().intValue()));
                break;
        }
    }
}
