package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import java.util.Objects;

@Data
@TableName("arch_frame")
public class ArchFrame implements Serializable,Comparable<ArchFrame> {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 根节点id
     */
    private Integer rootId;

    /**
     * 架体类型 0库 1组 2区 3列 4节层
     */
    private Byte type;

    /**
     * 父节点id
     */
    private Integer parentId;

    /**
     * 节点名称 (库/组/区/列/节)
     */
    private String name;
    /**
     * 节点编号
     */
    private Integer nameNumber;
    /**
     * 内部列号
     */
    private Integer insideColumnNumber;
    /**
     * 层
     */
    private String tier;
    /**
     * 层号
     */
    private Integer tierNumber;
    /**
     * 节点全名称
     */
    private String value;
    /**
     * 数字全名称
     */
    private String valueNumber;
    /**
     * 条码
     */
    private String code;

    /**
     * 存放数量
     */
    private Integer num;
    /**
     * 是否开架 0_否 1_是
     */
    private Integer openFlag;
    /**
     * 是否锁架 0_否 1_是
     */
    private Integer lockFlag;
    /**
     * 开架时的相邻列
     */
    private String openColumn;
    /**
     * 是否固定列
     */
    private Integer fixedColumn;
    /**
     * 架体位置 0-左侧 1-右侧 2-中间
     */
    private Integer position;
    /**
     * 面类型 0-双面柜 1-左面柜 2-右面柜
     */
    private Integer faceType;
    /**
     * 列位置
     当前功能需要登录才*/
    private String positionColumn;


    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    //    @JsonInclude(JsonInclude.Include.NON_EMPTY)
    @TableField(exist = false)
    private List<ArchFrame> archFrames;
    @TableField(exist = false)
    private List<ArchFrame> children;
    @TableField(exist = false)
    private List<ArchTableHead> templates;
    /**
     * 顺序 0-先节后层 1-先层后节
     */
    @TableField(exist = false)
    private Integer frameType;
    /**
     * 顺序 0-自上而下 1-自下而上
     */
    @TableField(exist = false)
    private Integer orderType;

    @Override
    public int compareTo(ArchFrame o) {
//        if (Objects.equals(this.getFixedColumn(), o.getFixedColumn()))
//        {
//            String s1 = this.getValue().replace("左", "a").replace("右", "b");
//            String s2 = o.getValue().replace("左", "a").replace("右", "b");
//            return s1.compareTo(s2);
//        }
        return o.getFixedColumn() - this.getFixedColumn();
    }
}
