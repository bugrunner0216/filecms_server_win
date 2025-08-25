package com.nineshadow.arch.enums;

import lombok.AllArgsConstructor;
import lombok.Getter;

import java.util.Arrays;
import java.util.Collections;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/22
 */
@AllArgsConstructor
@Getter
public enum TaskTypeEnum {

    WIND(0, "通风"),
    CLOSE_FRAME(1, "闭架"),
    /**
     * 关闭电源
     */
    CLOSE_POWER(2, "关电源"),
    /**
     * 开通电源
     */
    OPEN_POWER(3, "开电源"),
    COPY_DATA(4, "备份数据"),

    ;

    private final Integer type;

    private final String desc;

    public static final Map<Integer, TaskTypeEnum> TYPE_ENUM_MAP = Collections.unmodifiableMap(
            Arrays.stream(TaskTypeEnum.values()).collect(Collectors.toMap(TaskTypeEnum::getType, item -> item))
    );

    public static TaskTypeEnum getByType(Integer taskType) {
        for (TaskTypeEnum typeEnum:values()) {
            if (typeEnum.getType().equals(taskType)){
                return typeEnum;
            }
        }
        return null;
    }
}
