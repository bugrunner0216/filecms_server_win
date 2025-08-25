package com.nineshadow.arch.vo;

import lombok.Data;

/**
 * *@Class:  FrameControlVo
 * *@author: xkn
 * *@create: 2023-06-15 15:09
 **/
@Data
public class FrameControlVo {
    //id
    public Integer id;
    //名称
    public String name;
    //是否通风
    public Boolean wind;
    //是否锁架
    public Boolean lock;
    //是否急停
    public Boolean stop;
    //节点全名称
    public String value;
}
