package com.nineshadow.arch.enums;

/**
 * 打印
 */
public interface IPrint {
    //TODO 模板 0-档案模板 1-位置模板
    /**
     * 模板-档案模板
     */
    Integer TEMPLATE_ARCHIVE = 0;
    /**
     * 模板-位置模板
     */
    Integer TEMPLATE_POSITION = 1;

    //TODO 选择样式 0-条码 1-二维码
    /**
     * 选择样式-条码
     */
    Integer STYLE_BAR_CODE = 0;
    /**
     * 选择样式-二维码
     */
    Integer STYLE_QR_CODE = 1;
    //TODO 对齐 0-居中 1-左对齐 2-右对齐
    /**
     * 对齐-居中
     */
    Integer ALIGN_CENTER = 0;
    /**
     * 对齐-左对齐
     */
    Integer ALIGN_LEFT = 1;
    /**
     * 对齐-右对齐
     */
    Integer ALIGN_RIGHT = 2;
    //TODO 类型 0-档案条码 1-位置条码 2-盒条码
    /**
     * 类型-档案条码
     */
    Integer TYPE_RECORD_BAR_CODE = 0;
    /**
     * 类型-位置条码
     */
    Integer TYPE_POSITION_BAR_CODE = 1;
    /**
     * 类型-盒条码
     */
    Integer TYPE_BOX_BAR_CODE = 2;

    //是否使用
    Integer NO_APPLY = 0;
    Integer APPLY = 1;
}
