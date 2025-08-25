package com.nineshadow.arch.vo;

import lombok.Data;

/**
 * *@Class:  LayerNode
 * *@author: xkn
 * *@create: 2023-05-29 17:33
 **/
@Data
public class LayerNode {
    /**
     * 层
     */
    private Integer layers;
    /**
     * 名称
     */
    private String name;
    /**
     * 节
     */
    private Integer sections;
}
