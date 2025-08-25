package com.nineshadow.arch.enums.common;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;

/**
 * @author xkn
 * @date 2023年09月26日 19:59
 */
@Getter
@AllArgsConstructor
public enum Ox65Enum {
    /**
     * 档案名称查询
     */
    TYPE_1(1,"名称查询"),
    /**
     * 档案条码查询
     */
    TYPE_2(2,"编号查询"),
    TYPE_3(3,"本列在库（停用）"),
    TYPE_4(4,"本列借出（停用）"),
    TYPE_5(5,"打开上一次查询结果的列"),
    TYPE_6(6,"查询上一次查询的第一页"),
    TYPE_7(7,"查询上一次查询的上一页"),
    TYPE_8(8,"查询上一次查询的下一页"),
    TYPE_9(9,"查询上一次查询的最后页"),
    /**
     * 本列左测刷新请求
     */
    TYPE_10(10,"本列左测刷新请求"),
    /**
     * 本列右侧刷新请求
     */
    TYPE_11(11,"本列右侧刷新请求"),
    ;
    private Integer type;

    private String msg;

    public static Ox65Enum getByType(Integer type){
        for (Ox65Enum ox65Enum:values()) {
            if (ox65Enum.getType().equals(type)){
                return ox65Enum;
            }
        }
        throw new RuntimeException("未知的类型");
    }
}
