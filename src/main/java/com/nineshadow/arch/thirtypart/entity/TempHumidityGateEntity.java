package com.nineshadow.arch.thirtypart.entity;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 温湿度
 * {@link com.nineshadow.arch.thirtypart.enums.CmdEnum#_0xB7}
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/17
 */
@AllArgsConstructor
@NoArgsConstructor
@Builder
@Data
public class TempHumidityGateEntity {
    /**
     * 温度
     */
    private int maxTempGate;
    /**
     * 湿度
     */
    private int maxHumidityGate;

}
