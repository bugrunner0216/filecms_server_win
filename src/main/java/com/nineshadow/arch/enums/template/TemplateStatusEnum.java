package com.nineshadow.arch.enums.template;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.Getter;

/**
 * @author xkn
 * @date 2023年10月17日 17:21
 */
@Getter
@AllArgsConstructor
public enum TemplateStatusEnum {
    //在库状态 0待上架 1-在库 2-外借中 3-外借超时 4-遗失
    TO_BE_LISTED(0,"待上架"),
    IN_STOCK(1,"在库"),
    ON_LOAN(2,"外借中"),
    LOAN_OVERTIME(3,"外借超时"),
    LOSS(4,"遗失"),
    ;
    private Integer key;
    private String val;
}
