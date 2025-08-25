package com.nineshadow.arch.vo;

import lombok.Data;

import java.util.Date;

/**
 * 温湿度
 * @author xkn
 * @date 2023年10月29日 17:36
 */
@Data
public class HumitureVo {
    private Integer id;

    /**
     * 温度
     */
    private Double temperature;

    /**
     * 湿度
     */
    private Integer humidity;

    /**
     * 架体id
     */
    private Integer frameId;

    private Date createTime;

    private Date updateTime;
}
