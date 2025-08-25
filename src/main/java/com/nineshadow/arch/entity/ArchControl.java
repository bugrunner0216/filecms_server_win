package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.io.Serializable;
import java.util.Date;

@TableName("arch_control")
public class ArchControl implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 添加标识 0否 1是
     */
    private Byte addFlag;

    /**
     * 编辑标识
     */
    private Byte editFlag;

    /**
     * 删除标识
     */
    private Byte deleteFlag;

    /**
     * 上架标识
     */
    private Byte putonFlag;

    /**
     * 下架标识
     */
    private Byte putoffFlag;

    /**
     * 外借标识
     */
    private Byte lendFlag;

    /**
     * 归还标识
     */
    private Byte returnFlag;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Byte getAddFlag() {
        return addFlag;
    }

    public void setAddFlag(Byte addFlag) {
        this.addFlag = addFlag;
    }

    public Byte getEditFlag() {
        return editFlag;
    }

    public void setEditFlag(Byte editFlag) {
        this.editFlag = editFlag;
    }

    public Byte getDeleteFlag() {
        return deleteFlag;
    }

    public void setDeleteFlag(Byte deleteFlag) {
        this.deleteFlag = deleteFlag;
    }

    public Byte getPutonFlag() {
        return putonFlag;
    }

    public void setPutonFlag(Byte putonFlag) {
        this.putonFlag = putonFlag;
    }

    public Byte getPutoffFlag() {
        return putoffFlag;
    }

    public void setPutoffFlag(Byte putoffFlag) {
        this.putoffFlag = putoffFlag;
    }

    public Byte getLendFlag() {
        return lendFlag;
    }

    public void setLendFlag(Byte lendFlag) {
        this.lendFlag = lendFlag;
    }

    public Byte getReturnFlag() {
        return returnFlag;
    }

    public void setReturnFlag(Byte returnFlag) {
        this.returnFlag = returnFlag;
    }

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
        sb.append(", addFlag=").append(addFlag);
        sb.append(", editFlag=").append(editFlag);
        sb.append(", deleteFlag=").append(deleteFlag);
        sb.append(", putonFlag=").append(putonFlag);
        sb.append(", putoffFlag=").append(putoffFlag);
        sb.append(", lendFlag=").append(lendFlag);
        sb.append(", returnFlag=").append(returnFlag);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
