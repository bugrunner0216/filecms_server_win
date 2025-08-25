package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * *@Class:  FaceTypeEnum
 * *@author: xkn
 * *@create: 2023-06-20 15:10
 **/
@Getter
@AllArgsConstructor
public enum FaceTypeEnum {
    //面类型 0-双面柜 1-左面柜 2-右面柜
    DOUBLE_SIDED_CABINET(0,"双面柜"),
    LEFT_CABINET(1,"左面柜"),
    RIGHT_CABINET(2,"右面柜"),
    ;
    private Integer key;
    private String value;
}
