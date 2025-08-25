package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import com.nineshadow.arch.service.Group1;
import com.nineshadow.arch.service.Group2;
import lombok.Data;
import org.apache.commons.lang3.StringUtils;

import javax.validation.constraints.NotBlank;
import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

/**
 * 架体配置
 */
@TableName("arch_frame_setting")
@Data
public class ArchFrameSetting implements Serializable {
    private static final long serialVersionUID = 1L;

    @TableId(type = IdType.AUTO)
    private Integer id;

    /**架体列数*/
    @NotNull(message = "请输入架体列数", groups = {Group1.class, Group2.class})
    private Integer columns;

    /**架体节数*/
    @NotNull(message = "请输入架体节数", groups = {Group1.class, Group2.class})
    private Integer node;
    /**
     * 架体层数
     */
    @NotNull(message = "请输入架体层数", groups = {Group1.class, Group2.class})
    private Integer layer;

    /**节层顺序 0节层 1层节*/
    @NotNull(message = "请选择节层顺序", groups = {Group2.class})
    private Integer orderType;

    /**容量*/
    @NotNull(message = "请输入每层容量", groups = {Group1.class, Group2.class})
    private Integer num;
    /**
     * 左侧名称
     */
//    @NotBlank(message = "请输入左侧名称", groups = {Group1.class, Group2.class})
    private String leftName;
    /**
     * 右侧名称
     */
//    @NotBlank(message = "请输入右侧名称", groups = {Group1.class, Group2.class})
    private String rightName;
    /**
     * 节点顺序	0 U形排列 1 Z形排列
     */
    @NotNull(message = "请输入节点顺序", groups = {Group1.class, Group2.class})
    private Integer nodeOrder;
    /**
     *层名顺序	0 自上而下 1 自下而上
     */
    @NotNull(message = "请输入层名顺序", groups = {Group1.class, Group2.class})
    private Integer storeyNameOrder;

    /**
     * 面类型 0-双面柜 1-左面柜 2-右面柜
     */
    @NotNull(message = "请输入默认面类型", groups = {Group1.class, Group2.class})
    private Integer faceType;

    /**
     * 用户id（废弃，团体Id）
     */
    private Integer userId;

    /**
     * 创建时间
     */
    @TableField(fill = FieldFill.INSERT)
    private Date createTime;
    /**
     * 更新时间
     */
    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;

    /**
     * 获取位置称呼
     * @param position 架体位置 0-左侧 1-右侧 2-中间
     * @return
     */
    public String getNameByPosition(Integer position) {
        if(StringUtils.isBlank(leftName) || StringUtils.isBlank(rightName)){
            return "";
        }
        return position.equals(0)?leftName:rightName;
    }
}
