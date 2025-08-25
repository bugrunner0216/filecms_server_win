package com.nineshadow.arch.entity;

import lombok.Data;

import java.util.Date;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Data
public class BaseDo {
    private String id;
    private Date createTime;
    private Date updateTime;
}
