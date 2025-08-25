package com.nineshadow.arch.enums.template;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * 表字段枚举类
 */
@Getter
@AllArgsConstructor
public enum TableFieldEnum {
    NAME("档案名称", "NAME"),
    SN("档案条码", "SN"),
    BOX_CODE("盒条码", "BOX_CODE"),
    BOX_TITLE("盒标题", "BOX_TITLE"),
    POSITION("位置", "POSITION"),
    STATUS("状态", "STATUS"),
    SAVE_FLAG("是否保存", "SAVE_FLAG"),
    ;
    private String title;

    private String field;
}
