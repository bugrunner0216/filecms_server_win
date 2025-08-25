package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
@TableName("arch_table_field")
public class ArchTableField implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 表id
     */
    @NotNull(message = "模板不能为空")
    private Integer tableId;

    /**
     * 标题
     */
    @NotBlank(message = "标题不能为空")
    private String title;

    /**
     * 列宽
     */
    @NotNull(message = "列宽不能为空")
    private Integer width;

    /**
     * 字段名
     */
    @NotBlank(message = "列名不能为空")
    private String fieldName;

    /**
     * 字段类型
     */
    @NotBlank(message = "数据类型不能为空")
    private String fieldType;

    /**
     * 是否合并单元格 0否 1是
     */
    private Byte mergeFlag;

    /**
     * 是否统计 0否 1是
     */
    private Byte statisticFlag;

    /**
     * 字典id
     */
    private Integer dictId;

    private Date createTime;

    private Date updateTime;

    public void handleFieldName() {
        this.fieldName = this.fieldName.toUpperCase();
    }

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getTableId() {
        return tableId;
    }

    public void setTableId(Integer tableHeadId) {
        this.tableId = tableHeadId;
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

    public String getFieldName() {
        return fieldName;
    }

    public void setFieldName(String fieldName) {
        this.fieldName = fieldName;
    }

    public String getFieldType() {
        return fieldType;
    }

    public void setFieldType(String fieldType) {
        this.fieldType = fieldType;
    }

    public Byte getMergeFlag() {
        return mergeFlag;
    }

    public void setMergeFlag(Byte mergeFlag) {
        this.mergeFlag = mergeFlag;
    }

    public Byte getStatisticFlag() {
        return statisticFlag;
    }

    public void setStatisticFlag(Byte statisticFlag) {
        this.statisticFlag = statisticFlag;
    }

    public Integer getDictId() {
        return dictId;
    }

    public void setDictId(Integer dictId) {
        this.dictId = dictId;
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
        sb.append(", tableHeadId=").append(tableId);
        sb.append(", title=").append(title);
        sb.append(", width=").append(width);
        sb.append(", fieldName=").append(fieldName);
        sb.append(", fieldType=").append(fieldType);
        sb.append(", mergeFlag=").append(mergeFlag);
        sb.append(", statisticFlag=").append(statisticFlag);
        sb.append(", dictId=").append(dictId);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
