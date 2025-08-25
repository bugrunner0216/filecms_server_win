package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;

import java.io.Serializable;
import java.util.Date;

@TableName("arch_open_frame_control")
public class ArchOpenFrameControl implements Serializable {
    @TableId(type = IdType.AUTO)
    private Integer id;

    /**
     * 开架 0否 1是
     */
    private Byte openShelfFlag;

    /**
     * 闭架
     */
    private Byte closeShelfFlag;

    /**
     * 通风
     */
    private Byte airFlag;

    /**
     * 停止
     */
    private Byte stopFlag;

    /**
     * 定位
     */
    private Byte positionFlag;

    /**
     * 发布公告
     */
    private Byte announceFlag;

    /**
     * 温湿度设置
     */
    private Byte humitureSetFlag;

    /**
     * 挤压保护
     */
    private Byte protectFlag;

    /**
     * 防挤压力度
     */
    private Integer protectPower;

    /**
     * 行程设置
     */
    private Byte scheduleFlag;

    /**
     * 温湿度获取
     */
    private Byte humitureAcquireFlag;

    /**
     * 空气质量
     */
    private Byte airQualityFlag;

    /**
     * 语音播报
     */
    private Byte soundFlag;

    /**
     * 系统锁定
     */
    private Byte systemLockFlag;

    /**
     * 设置标牌
     */
    private Byte flagSetFlag;

    /**
     * 电源关闭
     */
    private Byte powerCloseFlag;

    /**
     * 速度参数
     */
    private Byte speedFlag;

    /**
     * 刷新架体数据
     */
    private Byte flushFlag;

    private Date createTime;

    private Date updateTime;

    private static final long serialVersionUID = 1L;

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Byte getOpenShelfFlag() {
        return openShelfFlag;
    }

    public void setOpenShelfFlag(Byte openShelfFlag) {
        this.openShelfFlag = openShelfFlag;
    }

    public Byte getCloseShelfFlag() {
        return closeShelfFlag;
    }

    public void setCloseShelfFlag(Byte closeShelfFlag) {
        this.closeShelfFlag = closeShelfFlag;
    }

    public Byte getAirFlag() {
        return airFlag;
    }

    public void setAirFlag(Byte airFlag) {
        this.airFlag = airFlag;
    }

    public Byte getStopFlag() {
        return stopFlag;
    }

    public void setStopFlag(Byte stopFlag) {
        this.stopFlag = stopFlag;
    }

    public Byte getPositionFlag() {
        return positionFlag;
    }

    public void setPositionFlag(Byte positionFlag) {
        this.positionFlag = positionFlag;
    }

    public Byte getAnnounceFlag() {
        return announceFlag;
    }

    public void setAnnounceFlag(Byte announceFlag) {
        this.announceFlag = announceFlag;
    }

    public Byte getHumitureSetFlag() {
        return humitureSetFlag;
    }

    public void setHumitureSetFlag(Byte humitureSetFlag) {
        this.humitureSetFlag = humitureSetFlag;
    }

    public Byte getProtectFlag() {
        return protectFlag;
    }

    public void setProtectFlag(Byte protectFlag) {
        this.protectFlag = protectFlag;
    }

    public Integer getProtectPower() {
        return protectPower;
    }

    public void setProtectPower(Integer protectPower) {
        this.protectPower = protectPower;
    }

    public Byte getScheduleFlag() {
        return scheduleFlag;
    }

    public void setScheduleFlag(Byte scheduleFlag) {
        this.scheduleFlag = scheduleFlag;
    }

    public Byte getHumitureAcquireFlag() {
        return humitureAcquireFlag;
    }

    public void setHumitureAcquireFlag(Byte humitureAcquireFlag) {
        this.humitureAcquireFlag = humitureAcquireFlag;
    }

    public Byte getAirQualityFlag() {
        return airQualityFlag;
    }

    public void setAirQualityFlag(Byte airQualityFlag) {
        this.airQualityFlag = airQualityFlag;
    }

    public Byte getSoundFlag() {
        return soundFlag;
    }

    public void setSoundFlag(Byte soundFlag) {
        this.soundFlag = soundFlag;
    }

    public Byte getSystemLockFlag() {
        return systemLockFlag;
    }

    public void setSystemLockFlag(Byte systemLockFlag) {
        this.systemLockFlag = systemLockFlag;
    }

    public Byte getFlagSetFlag() {
        return flagSetFlag;
    }

    public void setFlagSetFlag(Byte flagSetFlag) {
        this.flagSetFlag = flagSetFlag;
    }

    public Byte getPowerCloseFlag() {
        return powerCloseFlag;
    }

    public void setPowerCloseFlag(Byte powerCloseFlag) {
        this.powerCloseFlag = powerCloseFlag;
    }

    public Byte getSpeedFlag() {
        return speedFlag;
    }

    public void setSpeedFlag(Byte speedFlag) {
        this.speedFlag = speedFlag;
    }

    public Byte getFlushFlag() {
        return flushFlag;
    }

    public void setFlushFlag(Byte flushFlag) {
        this.flushFlag = flushFlag;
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
        sb.append(", openShelfFlag=").append(openShelfFlag);
        sb.append(", closeShelfFlag=").append(closeShelfFlag);
        sb.append(", airFlag=").append(airFlag);
        sb.append(", stopFlag=").append(stopFlag);
        sb.append(", positionFlag=").append(positionFlag);
        sb.append(", announceFlag=").append(announceFlag);
        sb.append(", humitureSetFlag=").append(humitureSetFlag);
        sb.append(", protectFlag=").append(protectFlag);
        sb.append(", protectPower=").append(protectPower);
        sb.append(", scheduleFlag=").append(scheduleFlag);
        sb.append(", humitureAcquireFlag=").append(humitureAcquireFlag);
        sb.append(", airQualityFlag=").append(airQualityFlag);
        sb.append(", soundFlag=").append(soundFlag);
        sb.append(", systemLockFlag=").append(systemLockFlag);
        sb.append(", flagSetFlag=").append(flagSetFlag);
        sb.append(", powerCloseFlag=").append(powerCloseFlag);
        sb.append(", speedFlag=").append(speedFlag);
        sb.append(", flushFlag=").append(flushFlag);
        sb.append(", createTime=").append(createTime);
        sb.append(", updateTime=").append(updateTime);
        sb.append(", serialVersionUID=").append(serialVersionUID);
        sb.append("]");
        return sb.toString();
    }
}
