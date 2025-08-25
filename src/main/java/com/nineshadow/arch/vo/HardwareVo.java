package com.nineshadow.arch.vo;

import lombok.Data;

/**
 * *@Class:  HardwareVo
 * *@author: xkn
 * *@create: 2023-05-10 10:51
 **/
@Data
public class HardwareVo {
    /**
     * 命令码
     */
    private String cmd;
    /**
     * 请求状态 0-成功 1-失败
     */
    private Integer state;
    /**
     * 返回消息
     */
    private Object data;

    @Override
    public String toString() {
        return "HardwareVo{" +
                "cmd='" + cmd + '\'' +
                ", state=" + state +
                ", data=" + data +
                '}';
    }
}
