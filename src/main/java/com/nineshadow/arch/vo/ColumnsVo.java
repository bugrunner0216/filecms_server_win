package com.nineshadow.arch.vo;

import lombok.Data;
import sun.rmi.runtime.Log;

import java.util.List;

/**
 * *@Class:  ColumnsVo
 * *@author: xkn
 * *@create: 2023-05-22 12:27
 **/
@Data
public class ColumnsVo {
    private Integer id;

    //总节数
//    private Integer area_row;
    //总层数
//    private Integer area_layer;

    //列左边节数
    private Integer row_left;
    /**
     * 左侧节信息
     */
    private List<LayerNode> row_left_info;
    //左边每节对应层数
    private List<Integer> layer_left;
    //右边多少节
    private Integer row_right;
    /**
     * 右侧节信息
     */
    private List<LayerNode> row_right_info;
    //右边每节对应层数
    private List<Integer> layer_right;
    //固定列列号
    private Integer dynamicId;

    //全名称
    private String value;
    //当前区域第几列
    private String name;
    //是否处于开架状态
    private Boolean openFlag;
    //当open字段为true时生效，当前列与哪个相邻列之间进行开架
    private String openColumn;
    //当前列借出档案量
    private Long top;
    //当前档案存放占比
    private String center;
    //当前列存放档案数量
    private Long bottom;
    //区域档案盒数组，包含该区域所有档案盒
    private List<ArchiveBoxsVo> archiveBoxs;
    //是否固定列 0-否 1-是
    private Integer fixedColumn;
}
