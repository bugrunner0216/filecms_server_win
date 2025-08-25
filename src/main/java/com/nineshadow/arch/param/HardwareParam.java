package com.nineshadow.arch.param;

import lombok.Builder;
import lombok.Data;

/**
 * *@Class:  HardwareParam 硬件请求参数
 * *@author: xkn
 * *@create: 2023-05-09 16:00
 **/
@Data
@Builder
public class HardwareParam {
    /**
     * 区号
     */
    private Integer area;
    /**
     * 命令码
     */
    private String cmd;
    /**
     * 描述
     */
    private String desc;
    /**
     * 请求内容
     */
    private Object params;
}
