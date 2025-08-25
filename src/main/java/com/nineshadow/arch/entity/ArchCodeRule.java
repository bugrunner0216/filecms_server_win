package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.io.Serializable;
import java.util.Date;

@TableName("arch_code_rule")
public class ArchCodeRule implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 盒条码首字母
     */
    private String boxCodeFirst;

    /**
     * 盒条码长度
     */
    private Integer boxCodeLength;

    /**
     * 档案条码首字母
     */
    private String archCodeFirst;

    /**
     * 档案条码长度
     */
    private Integer archCodeLength;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getBoxCodeFirst() {
        return boxCodeFirst;
    }

    public void setBoxCodeFirst(String boxCodeFirst) {
        this.boxCodeFirst = boxCodeFirst;
    }

    public Integer getBoxCodeLength() {
        return boxCodeLength;
    }

    public void setBoxCodeLength(Integer boxCodeLength) {
        this.boxCodeLength = boxCodeLength;
    }

    public String getArchCodeFirst() {
        return archCodeFirst;
    }

    public void setArchCodeFirst(String archCodeFirst) {
        this.archCodeFirst = archCodeFirst;
    }

    public Integer getArchCodeLength() {
        return archCodeLength;
    }

    public void setArchCodeLength(Integer archCodeLength) {
        this.archCodeLength = archCodeLength;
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
        sb.append(", boxCodeFirst=").append(boxCodeFirst);
        sb.append(", boxCodeLength=").append(boxCodeLength);
        sb.append(", archCodeFirst=").append(archCodeFirst);
        sb.append(", archCodeLength=").append(archCodeLength);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
