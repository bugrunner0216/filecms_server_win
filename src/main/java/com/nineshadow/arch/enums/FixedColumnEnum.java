package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/6/1
 */
@Getter
@AllArgsConstructor
public enum FixedColumnEnum {
    NO(0, "无"),
    EXCLUDE(1,"独占固定列"),
    SHARE(2, "共享固定列"),
    ;

    private final Integer type;

    private final String desc;

}
