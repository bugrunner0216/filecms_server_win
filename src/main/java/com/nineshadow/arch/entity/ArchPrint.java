package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * 打印类
 */
@Data
@TableName("arch_print")
public class ArchPrint implements Serializable {

    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 是否使用 0-否 1-是
     */
    private Integer apply;
    /**
     * 模板 0-档案模板 1-位置模板
     */
    private Integer template;
    /**
     * 样式 0-条码 1-二维码
     */
    private Integer style;
    /**
     * 打印纸长度
     */
    private Integer length;
    /**
     * 打印纸宽度
     */
    private Integer width;
    /**
     * 条码选择 0-档案条码 1-位置条码 2-盒条码
     */
    private Integer type;
    /**
     * 条码上下偏移
     */
    private Integer codeTopShift;
    /**
     * 条码左右偏移
     */
    private Integer codeLiftShift;
    /**
     * 文字字段
     */
    private String fontName;
    /**
     * 对齐 0-居中 1-左对齐 2-右对齐
     */
    private Integer alignment;
    /**
     * 字体大小
     */
    private Integer fontSize;
    /**
     * 字体间距
     */
    private Integer fontInterval;
    /**
     * 字体上下偏移
     */
    private Integer fontTopShift;
    /**
     * 字体左右偏移
     */
    private Integer fontLiftShift;
    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private Date createTime;
    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

}
