package com.nineshadow.arch.annotation;

import java.lang.annotation.*;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/25
 */
@Documented
@Retention(RetentionPolicy.RUNTIME)
@Target({ElementType.METHOD,ElementType.PARAMETER})
public @interface FieldsCheck {
    FieldCheck[] value() default {};
}
