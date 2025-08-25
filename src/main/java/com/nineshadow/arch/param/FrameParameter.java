package com.nineshadow.arch.param;

import lombok.Builder;
import lombok.Data;

/**
 * *@Class:  FrameParameter 架体参数设置
 * *@author: xkn
 * *@create: 2023-05-09 16:47
 **/
@Data
@Builder
public class FrameParameter {
    /**
     * 电子标牌方向
     */
    private Integer billboardType;
    /**
     * 无人自动熄灭液晶屏背光时间
     */
    private Integer backlightTime;
    /**
     * 架内无人自动关闭时间
     */
    private Integer autoCloseTime;
    /**
     * 开架补偿
     */
    private Integer openCompensate;
    /**
     * 运行时间保护
     */
    private Integer maxRunTime;
    /**
     * 正常列号显示亮度
     */
    private Integer normalBrightness;
    /**
     * 空闲列号显示亮度
     */
    private Integer idleBrightness;
    /**
     * 超限保护距离
     */
    private Integer maxProtectDistance;
    /**
     * 温湿度上传时间间隔
     */
    private Integer tempUploadInterval;
    /**
     * 温度告警上限
     */
    private Integer maxTemp;
    /**
     * 湿度告警上限
     */
    private Integer maxHumidity;
}
