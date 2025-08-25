package com.nineshadow.arch.thirtypart.entity;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 架体参数配置
 * {@link com.nineshadow.arch.thirtypart.enums.CmdEnum#_0x66}
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/18
 */
@AllArgsConstructor
@NoArgsConstructor
@Data
public class FrameParamSettingEntity {
    /**
     * 电子标牌方向
     */
    private int billboardType;
    /**
     * 无人自动熄灭液晶屏背光时间
     */
    private int backlightTime;
    /**
     * 架内无人自动关闭时间
     */
    private int autoCloseTime;
    /**
     * 开架补偿
     */
    private int openCompensate;
    /**
     * 运行时间保护
     */
    private int maxRunTime;
    /**
     * 正常列号显示亮度
     */
    private int normalBrightness;
    /**
     * 空闲列号显示亮度
     */
    private int idleBrightness;
    /**
     * 超限保护距离
     */
    private int maxProtectDistance;
    /**
     * 温湿度上传时间间隔
     */
    private int tempUploadInterval;
    /**
     * 温度告警上限
     */
    private int maxTemp;
    /**
     * 湿度告警上限
     */
    private int maxHumidity;

}
