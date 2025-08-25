package com.nineshadow.arch.vo;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;

/**
 * 模板表头数据
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/13
 */
@Data
public class TemplateColumn {
    /**
     * 标题
     */
    private String title;
    /**
     * 字段名
     */
    private String dataIndex;
    /**
     * 类型
     */
    private String type;
    /**
     * 统计数量
     */
    private Integer num;
    /**
     * 字典id
     */
    private Integer dictId;
    /**
     * 列宽
     */
    private Integer width;
    /**
     * 是否可见
     */
    private Byte visualFlag;

    /**
     * 是否可查 0否 1是
     */
    private Byte queryFlag;

    /**
     * 是否固定 0否 1是
     */
    private String fixed;

    /**
     * 是否排序
     */
    private Byte sorter;

    private Byte statisticFlag;
}
