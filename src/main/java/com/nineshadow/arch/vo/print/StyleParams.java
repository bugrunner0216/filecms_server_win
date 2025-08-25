package com.nineshadow.arch.vo.print;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

/**
 * 打印参数配置
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class StyleParams implements Serializable {
    //打印纸长度
    private Integer length;
    //打印纸宽度
    private Integer width;
    //字体大小
    private Integer fontSize;
    //字体上下偏移
    private Integer paddingTop;
    //字体左右偏移
    private Integer paddingLeft;
    //字体间距
    private Integer letterSpacing;
    //对齐 0-居中 1-左对齐 2-右对齐
    private Integer alignType;
    //条码上下偏移
    private Integer marginTop;
    //条码左右偏移
    private Integer marginLeft;
}
