package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.io.Serializable;
import java.util.Date;

@TableName("arch_open_control")
public class ArchOpenControl implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    private Byte addFlag;

    private Byte editFlag;

    private Byte deleteFlag;

    private Byte shelfFlag;

    private Byte outShelfFlag;

    private Byte lendFlag;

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

    public Byte getShelfFlag() {
        return shelfFlag;
    }

    public void setShelfFlag(Byte shelfFlag) {
        this.shelfFlag = shelfFlag;
    }

    public Byte getOutShelfFlag() {
        return outShelfFlag;
    }

    public void setOutShelfFlag(Byte outShelfFlag) {
        this.outShelfFlag = outShelfFlag;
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
        sb.append(", shelfFlag=").append(shelfFlag);
        sb.append(", outShelfFlag=").append(outShelfFlag);
        sb.append(", lendFlag=").append(lendFlag);
        sb.append(", returnFlag=").append(returnFlag);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}