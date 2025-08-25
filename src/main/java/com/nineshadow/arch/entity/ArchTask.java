package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;

import java.io.Serializable;
import java.util.Date;

@TableName("arch_task")
public class ArchTask implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 架体
     */
    private Integer frame;
    /**
     * 区
     */
    private Integer area;
    /**
     * 任务选项包括：0通风；1闭架；2关电源；3开电源；4备份数据
     */
    private Byte taskType;

    /**
     * 周重复次数
     */
    private String repeatTime;

    /**
     * 执行时间
     */
    private Date execTime;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    public void convertRepeatTime() {
        repeatTime = repeatTime.replace("星期一", "1");
        repeatTime = repeatTime.replace("星期二", "2");
        repeatTime = repeatTime.replace("星期三", "3");
        repeatTime = repeatTime.replace("星期四", "4");
        repeatTime = repeatTime.replace("星期五", "5");
        repeatTime = repeatTime.replace("星期六", "6");
        repeatTime = repeatTime.replace("星期日", "0");
    }

    private static final long serialVersionUID = 1L;

    public Integer getFrame() {
        return frame;
    }

    public void setFrame(Integer frame) {
        this.frame = frame;
    }

    public Integer getArea() {
        return area;
    }

    public void setArea(Integer area) {
        this.area = area;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Byte getTaskType() {
        return taskType;
    }

    public void setTaskType(Byte taskType) {
        this.taskType = taskType;
    }

    public String getRepeatTime() {
        return repeatTime;
    }

    public void setRepeatTime(String repeatTime) {
        this.repeatTime = repeatTime;
    }

    public Date getExecTime() {
        return execTime;
    }

    public void setExecTime(Date execTime) {
        this.execTime = execTime;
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
        sb.append(", taskType=").append(taskType);
        sb.append(", repeatTime=").append(repeatTime);
        sb.append(", execTime=").append(execTime);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
