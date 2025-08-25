package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import javax.validation.constraints.NotNull;
import java.io.Serializable;
import java.util.Date;

@Data
@AllArgsConstructor
@NoArgsConstructor
@Builder
@TableName("arch_frame_control")
public class ArchFrameControl implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer areaId;
    /**架体id*/
    private Integer frameId;

    /**急停开关*/
    private Byte scramFlag;

    /**语音开关*/
    private Byte soundFlag;

    /**是否解锁 0-未锁 1-解锁*/
    private Byte lockFlag;

    /**是否通风*/
    private Byte ventilateFlag;

    /**
     * 是否闭架
     */
    private Byte closeFlag;

    /**超过阈值是否自动通风*/
    private Byte overloadVentilateFlag;

    /**是否启用报警*/
    private Byte alarmFlag;

    /**ip地址*/
//    @NotNull(message = "请填写IP！")
    private String ethIp;

    /**端口*/
//    @NotNull(message = "请填写端口！")
    private Integer ethPort;

    private Date createTime;

    private Date updateTime;

    /**
     * 电子标牌方向
     */
    private int billboardType;
    /**
     * 无人自动熄灭液晶屏背光时间
     */
    private int backlightTime;
    /**
     * 架内无人自动关闭时间
     */
    private int autoCloseTime;
    /**
     * 开架补偿
     */
    private int openCompensate;
    /**
     * 运行时间保护
     */
    private int maxRunTime;
    /**
     * 正常列号显示亮度
     */
    private int normalBrightness;
    /**
     * 空闲列号显示亮度
     */
    private int idleBrightness;
    /**
     * 超限保护距离
     */
    private int maxProtectDistance;
    /**
     * 温湿度上传时间间隔
     */
    private int tempUploadInterval;
    /**
     * 温度告警上限
     */
    private int maxTemp;
    /**
     * 湿度告警上限
     */
    private int maxHumidity;
}
