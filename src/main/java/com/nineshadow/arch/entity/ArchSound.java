package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
@TableName("arch_sound")
public class ArchSound implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 架体id
     */
    private Integer frameId;
    /**
     * 区id
     */
    private Integer areaId;

    /**
     * 架体称呼
     */
    private String frameAlias;

    /**
     * 物品称呼
     */
    private String goodsAlias;

    /**
     * 本地打开描述
     */
    private String localOpenDesc;

    /**
     * 本地关闭描述
     */
    private String localCloseDesc;

    /**
     * 远程打开描述
     */
    private String remoteOpenDesc;

    /**
     * 远程关闭描述
     */
    private String remoteCloseDesc;
    /**
     * 选中状态 0-否 1-是
     */
    private Integer type;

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

    public Integer getFrameId() {
        return frameId;
    }

    public void setFrameId(Integer frameId) {
        this.frameId = frameId;
    }

    public String getFrameAlias() {
        return frameAlias;
    }

    public void setFrameAlias(String frameAlias) {
        this.frameAlias = frameAlias;
    }

    public String getGoodsAlias() {
        return goodsAlias;
    }

    public void setGoodsAlias(String goodsAlias) {
        this.goodsAlias = goodsAlias;
    }

    public String getLocalOpenDesc() {
        return localOpenDesc;
    }

    public void setLocalOpenDesc(String localOpenDesc) {
        this.localOpenDesc = localOpenDesc;
    }

    public String getLocalCloseDesc() {
        return localCloseDesc;
    }

    public void setLocalCloseDesc(String localCloseDesc) {
        this.localCloseDesc = localCloseDesc;
    }

    public String getRemoteOpenDesc() {
        return remoteOpenDesc;
    }

    public void setRemoteOpenDesc(String remoteOpenDesc) {
        this.remoteOpenDesc = remoteOpenDesc;
    }

    public String getRemoteCloseDesc() {
        return remoteCloseDesc;
    }

    public void setRemoteCloseDesc(String remoteCloseDesc) {
        this.remoteCloseDesc = remoteCloseDesc;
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
        sb.append(", frameId=").append(frameId);
        sb.append(", frameAlias=").append(frameAlias);
        sb.append(", goodsAlias=").append(goodsAlias);
        sb.append(", localOpenDesc=").append(localOpenDesc);
        sb.append(", localCloseDesc=").append(localCloseDesc);
        sb.append(", remoteOpenDesc=").append(remoteOpenDesc);
        sb.append(", remoteCloseDesc=").append(remoteCloseDesc);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
