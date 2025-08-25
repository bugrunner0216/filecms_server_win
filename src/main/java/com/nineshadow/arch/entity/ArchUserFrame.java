package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * *@Class:  ArchUserFrame
 * *@author: xkn
 * *@create: 2022-07-19 14:10
 **/
@Data
@TableName("arch_user_frame")
public class ArchUserFrame implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 用户id
     */
    private Integer userId;
    /**
     * 架体id
     */
    private Integer frameId;
    /**
     * 顺序 0-先节后层 1-先层后节
     */
    private Integer type;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

}
