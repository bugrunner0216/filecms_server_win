package com.nineshadow.arch.enums;


/**
 * *@Class:  FrameEnum
 * *@author: xkn
 * *@create: 2022-07-19 12:23
 **/
public enum FrameEnum {
    LIBRARY(0, "库"),
    GROUP(1, "组"),
    AREA(2, "区"),
    COLUMN(3, "列"),
    NODAL_LAYER(4, "节层"),
    ;
    private Integer key;
    private String value;

    FrameEnum(Integer key, String value) {
        this.key = key;
        this.value = value;
    }
    public Integer getIntKey(){
        return key;
    }
    public Byte getKey() {
        return key.byteValue();
    }

    public String getValue() {
        return value;
    }

    public static FrameEnum getFrameByKey(Integer key) {
        for (FrameEnum from : values()) {
            if (from.key.equals(key)) {
                return from;
            }
        }
        return null;
    }

}
