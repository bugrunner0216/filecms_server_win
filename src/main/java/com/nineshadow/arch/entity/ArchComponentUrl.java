package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;
import java.util.List;

@Data
@TableName("arch_component_url")
public class ArchComponentUrl implements Serializable {

    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 组件id
     */
    private Integer componentId;

    /**
     * 后端接口
     */
    private String url;

    /**
     * 请求方式
     */
    private String method;

    /**
     * 备注
     */
    private String msg;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

}
