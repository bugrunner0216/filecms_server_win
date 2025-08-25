package com.nineshadow.arch.vo;

import lombok.Data;

import java.util.List;

/**
 * *@Class:  WarehouseVo 库房相关信息表
 * *@author: xkn
 * *@create: 2023-05-22 12:02
 **/
@Data
public class WarehouseVo {
    private Integer id;
    //库房名（库房标识）
    private String name;
    //库房温度
    private Integer temperature;
    //库房湿度
    private Integer humidity;
    //团体数组，一个库房会有多个团体（组）
    private List<GroupVo> groups;
}
