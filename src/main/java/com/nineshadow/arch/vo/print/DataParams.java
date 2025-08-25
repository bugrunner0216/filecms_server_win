package com.nineshadow.arch.vo.print;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DataParams implements Serializable {
    //标题
    private List<Integer> text;
    //模板类型 0-档案 1-位置
    private Integer mouldType;
    //选择样式 0-条码 1-二维码
    private Integer styleType;
    //条码设置 码的类型 0-档案条码 1-位置条码 2-盒条码
    private Integer barType;
}
