package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;

/**
 * *@Class:  ColumnType
 * *@author: xkn
 * *@create: 2023-06-20 16:51
 **/
@Getter
@AllArgsConstructor
public enum  ColumnTypeEnum {
    //列类型 0-固定列 1-左活动列 2-右活动列
    FIXED_COLUMN(0,"固定列"),
    LEFT_ACTIVE_COLUMN(1,"左活动列"),
    RIGHT_ACTIVITY_COLUMN(2,"右活动列"),;
    private Integer key;
    private String value;
}
