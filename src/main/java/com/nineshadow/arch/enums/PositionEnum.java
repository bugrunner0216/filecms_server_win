package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * *@Class:  PositionEnum
 * *@author: xkn
 * *@create: 2023-06-20 15:40
 **/
@Getter
@AllArgsConstructor
public enum PositionEnum {
    //架体位置 0-左侧 1-右侧 2-中间
    LEFT_SIDE(0,"左侧","左"),
    RIGHT_SIDE(1,"右侧","右"),
    MIDDLE(2,"中间","中"),
    ;
    private Integer key;
    private String value;
    private String msg;

    public static String getMsgByKey(Integer key){
        for (PositionEnum positionEnum:values()) {
            if (positionEnum.getKey().equals(key)){
                return positionEnum.getMsg();
            }
        }
        return "";
    }
}
