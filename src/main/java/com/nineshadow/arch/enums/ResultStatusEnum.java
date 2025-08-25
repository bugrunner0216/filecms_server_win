package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * 返回状态枚举类
 */
@Getter
@AllArgsConstructor
public enum ResultStatusEnum {
    /**
     * 执行失败
     */
    FAIL(0,"失败"),
    /**
     * 执行成功
     */
    WIN(1,"成功"),
    /**
     * 档案唯一编号重复了
     */
    SN_REPEAT(201,"档案唯一编号重复了"),
    // =
    /**
     * 某个参数的数据量过长
     */
    PARAM_LONG(202,"某个参数的数据量过长"),
    /**
     * 档案唯一编号重复了或某个参数的数据量过长
     */
    SN_REPEAT_OR_PARAM_LONG(203,"档案唯一编号重复了或某个参数的数据量过长"),

    /**
     * 档案唯一编号不存在
     */
    SN_DOES_NOT_EXIST(204,"档案唯一编号不存在"),


    /**
     * location 参数无效
     */
    LOCATION_INVALID_ARGUMENT(255,"location 参数无效"),
    /**
     * type 参数无效
     */
    TYPE_INVALID_ARGUMENT(256,"type 参数无效"),
    /**
     * 档案模板名称 参数无效
     */
    TEMPLATE_NAME_INVALID_ARGUMENT(257,"档案模板名称 参数无效"),
    /**
     * 参数无效
     */
    DOC_INFO(258,"docInfo 参数无效"),

    ;

    private Integer code;

    private String msg;
}
