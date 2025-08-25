package com.nineshadow.arch.enums;

import lombok.Getter;

import java.util.Arrays;
import java.util.Collections;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * 模板类型
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/1/12
 */
@Getter
public enum TemplateTypeEnums {
    DEFINE(0,"自定义模板"),
    ARCH(1,"档案模板"),
    PROOF(2,"物证模板"),
    LIB(3,"图书模板"),
    ;
    private final Integer type;

    private final String desc;

    TemplateTypeEnums(Integer type, String desc) {
        this.type = type;
        this.desc = desc;
    }

    public static final Map<Integer, TemplateTypeEnums> TYPE_ENUM_MAP = Collections.unmodifiableMap(
            Arrays.stream(TemplateTypeEnums.values()).collect(Collectors.toMap(TemplateTypeEnums::getType, item -> item))
    );
}
