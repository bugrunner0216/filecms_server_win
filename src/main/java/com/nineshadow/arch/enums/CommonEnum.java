package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/23
 */
@AllArgsConstructor
@Getter
public enum CommonEnum {
    NO(0, "否"),
    YES(1, "是"),
    TWO(2,"二");
    ;
    private final Integer type;

    private final String desc;

}
