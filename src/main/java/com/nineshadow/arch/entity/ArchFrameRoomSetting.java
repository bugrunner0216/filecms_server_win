package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.fasterxml.jackson.annotation.JsonFormat;
import com.nineshadow.arch.enums.PositionEnum;
import lombok.Data;
import org.apache.commons.lang.StringUtils;
import org.springframework.format.annotation.DateTimeFormat;

import java.io.Serializable;
import java.util.Date;
import java.util.Objects;

/**
 * 库房配置
 */
@Data
@TableName("arch_frame_room_setting")
public class ArchFrameRoomSetting implements Serializable {
    /**
     * id
     */
    @TableId(type = IdType.AUTO)
    private Integer id;
    /**
     * 库房ID
     */
    private Integer frameId;
    /**
     * 库房名称
     */
    private String name;
    /**
     * 位置 0默认 1自定义
     */
    private Integer position;
    /**
     * 区
     */
    private String area;
    /**
     * 列
     */
    private String cols;
    /**
     * 节
     */
    private String knob;
    /**
     * 层
     */
    private String storey;
    /**
     * 创建时间
     */
    @JsonFormat(timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date createTime;
    /**
     * 更新时间
     */
    @JsonFormat(timezone = "GMT+8", pattern = "yyyy-MM-dd HH:mm:ss")
    @DateTimeFormat(pattern = "yyyy-MM-dd HH:mm:ss")
    private Date updateTime;
    /**
     * 前端给的节
     */
    @TableField(exist = false)
    private String section;
    public void addDefultValue() {
        if (Objects.isNull(getPosition())){
            setPosition(PositionEnum.LEFT_SIDE.getKey());
        }
        if (StringUtils.isBlank(getArea())) {
            setArea("区");
        }
        if (StringUtils.isBlank(getCols())) {
            setCols("列");
        }
        if (StringUtils.isBlank(getStorey())) {
            setStorey("层");
        }
        if (StringUtils.isNotBlank(getKnob())){
            setSection(getKnob());
        }
        if (StringUtils.isBlank(getSection())) {
            setSection("节");
            setKnob(getSection());
        }
        setUpdateTime(new Date());
    }
}
