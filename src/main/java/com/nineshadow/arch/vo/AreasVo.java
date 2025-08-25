package com.nineshadow.arch.vo;

import lombok.Data;
import sun.rmi.runtime.Log;

import java.util.List;

/**
 * *@Class:  AreasVo 区域
 * *@author: xkn
 * *@create: 2023-05-22 12:09
 **/
@Data
public class AreasVo extends FrameControlVo {
    //区域在库量
    private Long instore;
    //区域外借量
    private Long loan;
    //区域总列数
    private Integer area_column;
    //区域总节数
    private Integer area_row;
    //区域总层数
    private Integer area_layer;
    //与当前区域公用固定列的区域名（区域标识）
    private String name1;
    //当前区域所有列数组
    private List<ColumnsVo> columns;

    public AreasVo(FrameControlVo vo) {
        this.id = vo.id;
        this.name = vo.name;
        this.wind = vo.wind;
        this.lock = vo.lock;
        this.stop = vo.stop;
        this.value = vo.value;
    }
}
