package com.nineshadow.arch.vo;

import lombok.Data;

/**
 * *@Class:  Statistics
 * *@author: xkn
 * *@create: 2023-05-22 10:14
 **/
@Data
public class StatisticsVo {
    //总列数
    private Integer total_column;
    //总容量
    private Integer total_capacity;
    //档案量
    private Integer total_archive;
    //在库量
    private Long total_instore;
    //出库量
    private Long total_outstore;
    //待上架
    private Long total_listed;
}
