package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import com.nineshadow.arch.service.Group1;
import com.nineshadow.arch.service.Group2;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

@TableName("arch_user_group")
public class ArchUserGroup implements Serializable {
    @TableId(type = IdType.AUTO)
    @NotNull(message = "请提供用户id", groups = {Group2.class})
    private Integer id;

    /**
     * 名称
     */
    @NotBlank(message = "请输入用户组名称", groups = {Group1.class, Group2.class})
    private String name;

    /**
     * 描述
     */
    @TableField("`describe`")
    private String describe;

    /**
     * 是否是系统管理组
     */
    private Byte systemFlag;

//    /**角色id*/
//    private Integer roleId;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescribe() {
        return describe;
    }

    public void setDescribe(String describe) {
        this.describe = describe;
    }

    public Byte getSystemFlag() {
        return systemFlag;
    }

    public void setSystemFlag(Byte systemFlag) {
        this.systemFlag = systemFlag;
    }

//    public Integer getRoleId() {
//        return roleId;
//    }
//
//    public void setRoleId(Integer roleId) {
//        this.roleId = roleId;
//    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    public Date getUpdateTime() {
        return updateTime;
    }

    public void setUpdateTime(Date updateTime) {
        this.updateTime = updateTime;
    }

    @Override
    public String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append(getClass().getSimpleName());
        sb.append(" [");
        sb.append("Hash = ").append(hashCode());
        sb.append(", id=").append(id);
        sb.append(", name=").append(name);
        sb.append(", describe=").append(describe);
        sb.append(", systemFlag=").append(systemFlag);
//        sb.append(", roleId=").append(roleId);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
