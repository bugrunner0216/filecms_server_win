package com.nineshadow.arch.thirtypart.entity;

import lombok.Data;

import java.util.List;

/**
 * 返回参数
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/18
 */
@Data
public class ReturnParamEntity {
    /**
     * 温度 2字节放大了十倍的补码表示的有符号温度数据（避开小数点）
     */
    private int temp;
    /**
     * 湿度 湿度数据（0-100%）
     */
    private int humidity;
    /**
     * pm2.5 0 ～ 999μg/ ㎥
     */
    private int pm2;
    /**
     * pm10 0 ～ 999μg/ ㎥
     */
    private int pm10;
    /**
     * Co2 0 ～ 2000ppm
     */
    private int co2;
    /**
     * 甲醛 1~1500 μg/m3（即0.001 ～ 1.50mg/ ㎥）
     */
    private int formaldehyde;
    /**
     * TVOC 125-600ppb
     */
    private int tvoc;
    /**
     * 预留扩充
     */
    private int reserve;
    /**
     * 列号 0表示固定列，靠固定列依次为1,2,3，，，如果为0xFF表示该区所有列
     */
    private int rowId;
    /**
     * 类型 1---管理软件命令；2---机器人等外设命令；3---本地操作；4---语音识别器
     */
    private int type;
    /**
     * 0- 请求任务刷新（前端再次发送批量任务） 1-打开number任务编号的档案
     * 2- 对任务标号number进行 标记已执行操作  3- 对任务编号number进行载入操作
     * 4- 对任务进行全部删除操作
     */
    private int resTypeCode;
    /**
     * 编号
     */
    private int number;
    /**
     * 版本号
     */
    private int version;
    /**
     * 列号列表
     */
    private List rowIdList;
    /**
     * 告警类型
     */
    private int warningType;
    /**
     * 异常类型 0--其它原因；1--通讯故障；2--机械锁定；3--架内有人；4---上电未做初始关闭；5--拉杆保护。
     */
    private int exceptionType;
    /**
     * 该列通道开启长度 0-100百分比值
     */
    private int openingLength;
    /**
     * 查询类型
     */
    private int queryType;
    /**
     * 查询数据
     */
    private List queryData;
    /**
     * 节
     */
    private int sectionId;
    /**
     * 层
     */
    private int layerId;
    /**
     * 序号
     */
    private int index;
    /**
     * 整区位置
     */
    private List allPos;
}
