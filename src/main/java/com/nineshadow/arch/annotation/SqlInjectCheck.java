package com.nineshadow.arch.annotation;

import com.nineshadow.arch.enums.SqlCheckEnum;

import java.lang.annotation.*;

/**
 * sql注入检查
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/26
 */
@Target({ElementType.PARAMETER, ElementType.METHOD})
@Retention(RetentionPolicy.RUNTIME)
@Documented
public @interface SqlInjectCheck {
    SqlCheckEnum value() default SqlCheckEnum.VALUE;
}
