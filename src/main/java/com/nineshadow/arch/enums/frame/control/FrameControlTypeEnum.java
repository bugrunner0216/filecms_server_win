package com.nineshadow.arch.enums.frame.control;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * 架体控制类型
 * @author xkn
 * @date 2023年09月19日 10:28
 */
@AllArgsConstructor
public enum FrameControlTypeEnum {
    //操作类型 0-急停 1-语音开关 2-解锁/锁架 3-通风 4-闭架 5-保存
    /**
     * 急停
     */
    EMERGENCY_STOP(0,"急停"),
    /**
     *语音开关
     */
    VOICE_SWITCH(1,"语音开关"),
    /**
     *解锁/锁架
     */
    UNLOCK_THE_LOCK_FRAME(2,"解锁/锁架"),
    /**
     *通风
     */
    AIRY(3,"通风"),
    /**
     *闭架
     */
    CLOSED_SHELF(4,"闭架"),
    /**
     *保存
     */
    SAVE(5,"保存"),
    /**
     * 开启电源
     */
    SWITCH_ON(6,"开启电源"),
    /**
     * 关闭电源
     */
    POWER_OFF(7,"关闭电源"),

    ;
    @Getter
    private Integer key;
    @Getter
    private String value;

    public static FrameControlTypeEnum getByKey(Integer key) {
        for (FrameControlTypeEnum typeEnum:values()) {
            if (typeEnum.getKey().equals(key)){
                return typeEnum;
            }
        }
        throw new RuntimeException("操作类型不存在");
    }
}
