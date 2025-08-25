package com.nineshadow.arch.dto;

import lombok.Data;

/**
 * @author xkn
 * @date 2023年09月26日 16:33
 */
@Data
public class TemplateDto {

    private String name;

    private String sn;

    private Integer status;

    /**
     * 转0xF5状态
     * @return
     */
    public void toF5State() {
        status -= 1;
        if (status > 1){
            status = 1;
        }
    }
}
