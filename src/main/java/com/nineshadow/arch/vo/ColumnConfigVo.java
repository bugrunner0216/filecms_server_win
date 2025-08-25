package com.nineshadow.arch.vo;

import com.baomidou.mybatisplus.annotation.TableField;
import lombok.Builder;
import lombok.Data;

/**
 * *@Class:  ColumnConfigVo 列自由配置
 * *@author: xkn
 * *@create: 2023-06-19 17:22
 **/
@Data
//@Builder
public class ColumnConfigVo {
    /**
     * 列id
     */
    private Integer id;
    /**
     * 列名称
     */
    private String name;
    /**
     * 面类型 0-双面柜 1-左面柜 2-右面柜
     */
    private Integer faceType;
    /**
     * 内部列号
     */
    @TableField(exist = false)
    private Integer columnNumber;
    /**
     * 列类型 0-固定列 1-左活动列 2-右活动列
     */
    @TableField(exist = false)
    private Integer columnType;
    /**
     * 左节数
     */
    @TableField(exist = false)
    private Integer leftSibling;
    /**
     * 右节数
     */
    @TableField(exist = false)
    private Integer rightSibling;
    /**
     * 左层数
     */
    @TableField(exist = false)
    private Integer leftLayer;
    /**
     * 右层数
     */
    @TableField(exist = false)
    private Integer rightLayer;
}
