package com.nineshadow.arch.constant;

import java.util.LinkedHashMap;
import java.util.Map;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/1/12
 */
public interface TemplateHeadersConstant {
    /**
     * 自定义模板表头
     */
    Map<String, String> DEFINE_TITLES_MAP = new LinkedHashMap<String, String>() {{
        put("档案名称", "NAME");
        put("档案条码", "SN");
        put("盒条码", "BOX_CODE");
        put("盒标题", "BOX_TITLE");
    }};
    /**
     * 档案模板表头
     */
    Map<String, String> ARCH_TITLES_MAP = new LinkedHashMap<String, String>() {{
        put("档案名称", "NAME");
        put("档案条码", "SN");
        put("盒条码", "BOX_CODE");
        put("盒标题", "BOX_TITLE");
        put("创建时间","CREATE_TIME");
        put("类型", "TYPE");
        put("介质", "MEDIUM");
        put("保密级别", "SECRECY_LEVEL");
        put("有效期", "VALID_TIME");
        put("正文页数", "MAIN_PAGE");
        put("附件页数", "SUB_PAGE");
        put("责任人","DUTYER");
    }};
    /**
     * 物证模板表头
     */
    Map<String, String> PROOF_TITLES_MAP = new LinkedHashMap<String, String>() {{
        put("物证名称", "NAME");
        put("物证识别码", "SN");
        put("盒条码", "BOX_CODE");
        put("盒标题", "BOX_TITLE");
        put("案件名称","CASE_NAME");
        put("经办人","OPERATE_USER");
        put("经办时间","OPERATE_TIME");
        put("有效期","VALID_TIME");
        put("保密级别","SECRECY_LEVEL");
        put("责任人","DUTYER");
    }};
    /**
     * 图书模模板表头
     */
    Map<String, String> LIB_TITLES_MAP = new LinkedHashMap<String, String>() {{
        put("书名", "NAME");
        put("图书条码", "SN");
        put("盒标题", "BOX_TITLE");
        put("盒条码", "BOX_CODE");
        put("ISBN号","ISBN");
        put("索书号", "NO");
        put("作者","AUTHOR");
        put("出版社","PUBLISHER");
    }};
}
