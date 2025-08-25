package com.nineshadow.arch.utils;

import lombok.extern.slf4j.Slf4j;

import java.util.regex.Pattern;

/**
 * sql注入处理具类
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/5
 */
@Slf4j
public class SqlInjectUtils {
    private final static String XSS_STR = "and |exec |insert |select |delete |update |create |drop |count |chr |mid |master |truncate |char |declare |;|or |+|user()";
    private final static String SHOW_TABLES = "show\\s+tables";

    /**
     * sql注入过滤处理，遇到注入关键字抛异常
     *
     * @param value
     * @return
     */
    public static void filterContent(String value) {
        if (value == null || "".equals(value)) {
            return;
        }
        // 统一转为小写
        value = value.toLowerCase();
        value = value.replaceAll("/\\*.*\\*/", "");

        String[] xssArr = XSS_STR.split("\\|");
        for (String s : xssArr) {
            if (value.contains(s)) {
                log.error("请注意，存在SQL注入关键词---> {}", s);
                log.error("请注意，值可能存在SQL注入风险!---> {}", value);
                throw new RuntimeException("请注意，值可能存在SQL注入风险!--->" + value);
            }
        }
        if (Pattern.matches(SHOW_TABLES, value)) {
            throw new RuntimeException("请注意，值可能存在SQL注入风险!--->" + value);
        }
    }

    /**
     * sql注入过滤处理，遇到注入关键字抛异常
     *
     * @param values
     * @return
     */
    public static void filterContent(String[] values) {
        String[] xssArr = XSS_STR.split("\\|");
        for (String value : values) {
            if (value == null || "".equals(value)) {
                return;
            }
            // 统一转为小写
            value = value.toLowerCase();
            value = value.replaceAll("/\\*.*\\*/", "");

            for (String s : xssArr) {
                if (value.contains(s)) {
                    log.error("请注意，存在SQL注入关键词---> {}", s);
                    log.error("请注意，值可能存在SQL注入风险!---> {}", value);
                    throw new RuntimeException("请注意，值可能存在SQL注入风险!--->" + value);
                }
            }
            if (Pattern.matches(SHOW_TABLES, value)) {
                throw new RuntimeException("请注意，值可能存在SQL注入风险!--->" + value);
            }
        }
    }
}
