package com.nineshadow.arch.enums.common;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * @author xkn
 * @date 2023年09月26日 20:34
 */
@Getter
@AllArgsConstructor
public enum OxD8Enum {
    STATUS_0(0,1,"电机状态"),
    STATUS_1(1,2,"急停"),
    STATUS_2(2,4,"左限位"),
    STATUS_3(3,8,"右限位"),
    STATUS_4(4,16,"左键按下"),
    STATUS_5(5,32,"右键按下"),
    STATUS_6(6,64,"机械锁定"),
    STATUS_7(7,128,"架内有人"),
    ;
    private Integer type;

    private Integer code;

    private String msg;

    public static OxD8Enum getByCode(Integer code){
        for (OxD8Enum oxD8Enum:values()) {
            if (oxD8Enum.getCode().equals(code)){
                return oxD8Enum;
            }
        }
        return null;
    }
}
