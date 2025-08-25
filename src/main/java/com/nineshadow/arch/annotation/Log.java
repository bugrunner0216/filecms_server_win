package com.nineshadow.arch.annotation;

import java.lang.annotation.*;

/**
 * 日志
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/6/29
 */
@Documented
@Target({ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
public @interface Log {

    String value();

}
