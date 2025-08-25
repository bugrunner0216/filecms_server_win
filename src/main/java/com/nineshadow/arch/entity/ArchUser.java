package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import com.nineshadow.arch.service.Group2;
import lombok.Data;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

@Data
@TableName("arch_user")
public class ArchUser implements Serializable {
    private static final long serialVersionUID = 1L;
    @NotNull(message = "请提供用户id", groups = {Group2.class})
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 账号
     */
    @NotBlank(message = "请提供用户账户")
    @TableField("number")
    private String number;

    /**
     * 登录密码
     */
    @NotBlank(message = "请提供用户密码")
    private String password;

    /**
     * 头像
     */
    private String icon;

    /**
     * 备注
     */
    private String note;

    /**
     * 名称
     */
    private String name;

    /**
     * 手机号
     */
    private String phone;
    /**
     * 性别
     */
    private String sex;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    @TableField(exist = false)
    private String groupName;

    @Override
    public String toString() {
        return "ArchUser{" +
                "id=" + id +
                ", number='" + number + '\'' +
                ", password='" + password + '\'' +
                ", icon='" + icon + '\'' +
                ", note='" + note + '\'' +
                ", name='" + name + '\'' +
                ", phone='" + phone + '\'' +
                ", sex='" + sex + '\'' +
                ", createTime=" + createTime +
                ", updateTime=" + updateTime +
                ", groupName='" + groupName + '\'' +
                '}';
    }
}
