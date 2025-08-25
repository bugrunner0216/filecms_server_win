package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;

@Data
@TableName("arch_frame_data")
public class ArchFrameData implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 架体id
     */
    private Integer frameId;

    /**
     * 表id
     */
    private Integer tableId;

    /**
     * 盒条码
     */
    private String boxCode;

    /**
     * 数据id
     */
    private Integer dataId;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;

}
