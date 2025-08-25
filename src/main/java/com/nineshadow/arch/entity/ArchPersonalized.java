package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

@TableName("arch_personalized")
public class ArchPersonalized implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 用户id
     */
    private Integer userId;

    /**
     * 表id
     */
    @NotNull
    private Integer tableId;

    /**
     * 标题
     */
    @NotNull
    private String title;

    /**
     * 列宽
     */
    private Integer width;

    /**
     * 是否可见 0否 1是
     */
    private Byte visualFlag;

    /**
     * 是否可查 0否 1是
     */
    private Byte queryFlag;

    /**
     * 是否固定 0否 1是
     */
    private Byte fixed;

    /**
     * 是否排序
     */
    private Byte sorter;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Integer getTableId() {
        return tableId;
    }

    public void setTableId(Integer tableId) {
        this.tableId = tableId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public Integer getWidth() {
        return width;
    }

    public void setWidth(Integer width) {
        this.width = width;
    }

    public Byte getVisualFlag() {
        return visualFlag;
    }

    public void setVisualFlag(Byte visualFlag) {
        this.visualFlag = visualFlag;
    }

    public Byte getQueryFlag() {
        return queryFlag;
    }

    public void setQueryFlag(Byte queryFlag) {
        this.queryFlag = queryFlag;
    }

    public Byte getFixed() {
        return fixed;
    }

    public void setFixed(Byte fixed) {
        this.fixed = fixed;
    }

    public Byte getSorter() {
        return sorter;
    }

    public void setSorter(Byte sorter) {
        this.sorter = sorter;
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
        sb.append(", userId=").append(userId);
        sb.append(", tableId=").append(tableId);
        sb.append(", title=").append(title);
        sb.append(", width=").append(width);
        sb.append(", visualFlag=").append(visualFlag);
        sb.append(", queryFlag=").append(queryFlag);
        sb.append(", fixed=").append(fixed);
        sb.append(", sorter=").append(sorter);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
