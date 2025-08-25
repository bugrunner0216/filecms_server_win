package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;

/**
 * 档案处理操作类型
 */
@Getter
@AllArgsConstructor
public enum DualArchiveTypeEnum {
    //操作类型
    /**
     * 新增
     */
    ADD(0,"新增"),
    /**
     * 外借
     */
    CHECK_OUT(1,"外借"),
    /**
     * 归还
     */
    RETURN(2,"归还"),
    /**
     * 销毁
     */
    DESTROY(3,"销毁"),
    /**
     * 修改
     */
    UPDATE(4,"修改"),
    /**
     * 删除
     */
    DELLETE(5,"删除"),
    ;

    private Integer code;

    private String remark;

    public static DualArchiveTypeEnum getByCode(Integer code) {
        for (DualArchiveTypeEnum typeEnum : values()) {
            if (typeEnum.getCode().equals(code)){
                return typeEnum;
            }
        }
        throw new IllegalArgumentException("操作类型不存在");
    }
}
