package com.nineshadow.arch.param;

import lombok.Data;

/**
 * *@Class:  ConfigurePanel 配置面板
 * *@author: xkn
 * *@create: 2023-05-09 16:24
 **/
@Data
public class ConfigurePanel {
    /**
     * 最高温度
     */
    private  Integer maxTempGate;
    /**
     * 最高湿度
     */
    private Integer maxHumidityGate;
}
