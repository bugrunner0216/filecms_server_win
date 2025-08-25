package com.nineshadow.arch.vo;

import lombok.Data;

import javax.validation.constraints.NotNull;
import java.util.Date;

/**
 * 外借未归还记录
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/25
 */
@Data
public class LendNotReturnMsg {
    /**
     * id
     */
    @NotNull
    private Integer id;

    /**
     * 数据id
     */
    @NotNull
    private Integer dataId;
    /**
     * 表id
     */
    @NotNull
    private Integer tableId;
    /**
     * 档案条码
     */
    private String sn;
    /**
     * 名称
     */
    private String name;
    /**
     * 借阅人
     */
    private String browserName;
    /**
     * 借阅时间
     */
    private Date browserTime;
    /**
     * 库名
     */
    private String lib;
    /**
     * 位置
     */
    private String position;
}
