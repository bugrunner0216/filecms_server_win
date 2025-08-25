package com.nineshadow.arch.vo.print;

import lombok.Data;

@Data
public class PrintResult {
    /**
     * ok, err
     */
    private String status;
    /**
     * 对于错误状态的说明
     */
    private String desc;
    /**
     * 预览模式的链接地址
     */
    private String previewUrl;
}
