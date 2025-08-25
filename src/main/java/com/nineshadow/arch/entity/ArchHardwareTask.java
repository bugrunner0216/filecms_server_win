package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.util.Date;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/6/14
 */
@TableName("arch_hardware_task")
@Data
public class ArchHardwareTask {

    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 编号
     */
    private Integer taskNumber;

    private Integer tableId;

    private Integer rowId;

    private Integer dataId;

    private String taskDesc;
    /**
     * 是否已执行 0_待执行 1_已执行 2-已操作
     */
    private Integer status;

    private Date createTime;

    private Date updateTime;

    private Long taskTimestamp;

    private String taskDesc2;
}
