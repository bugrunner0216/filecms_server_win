package com.nineshadow.arch.enums;

import com.nineshadow.arch.constant.TemplateHeadersConstant;
import lombok.Getter;

import java.util.Arrays;
import java.util.Collections;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/1/12
 */
@Getter
public enum TemplateHeadersEnums {

    DEFINE_TEMPLATE_HEADERS(TemplateTypeEnums.DEFINE, TemplateHeadersConstant.DEFINE_TITLES_MAP),
    ARCH_TEMPLATE_HEADERS(TemplateTypeEnums.ARCH, TemplateHeadersConstant.ARCH_TITLES_MAP),
    PROOF_TEMPLATE_HEADERS(TemplateTypeEnums.PROOF, TemplateHeadersConstant.PROOF_TITLES_MAP),
    LIB_TEMPLATE_HEADERS(TemplateTypeEnums.LIB, TemplateHeadersConstant.LIB_TITLES_MAP),
    ;
    /**
     * 模板类型
     * {@link TemplateTypeEnums}
     */
    private final TemplateTypeEnums type;
    /**
     * 模板必备表头
     * {@link TemplateHeadersConstant}
     */
    private final Map<String, String> headers;

    TemplateHeadersEnums(TemplateTypeEnums type, Map<String, String> headers) {
        this.type = type;
        this.headers = headers;
    }

    public static final Map<Integer, TemplateHeadersEnums> TYPE_ENUM_MAP = Collections.unmodifiableMap(
            Arrays.stream(TemplateHeadersEnums.values()).collect(Collectors.toMap(item -> item.type.getType(), item -> item))
    );
}
