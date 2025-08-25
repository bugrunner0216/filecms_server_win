package com.nineshadow.arch.annotation;


/**
 * 属性校验
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/25
 */
@SuppressWarnings("rawtypes")
public @interface FieldCheck {
    /**
     * 校验字段
     * @return
     */
    String fieldName();

    /**
     * 非空校验
     * @return
     */
    boolean check() default false;

    Class fillClass() default Void.class;

    String fillMethod() default "";
}
