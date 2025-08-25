package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

/**
 * *@Class:  ArchGroupRole 小组权限表
 * *@author: xkn
 * *@create: 2022-07-27 17:14
 **/
@Data
@TableName("arch_group_role")
public class ArchGroupRole implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer groupId;

    private Integer roleId;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;
}
