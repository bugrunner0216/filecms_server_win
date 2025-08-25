package com.nineshadow.arch.enums.template;

import lombok.AllArgsConstructor;
import lombok.Getter;

/**
 * @author xkn
 * @date 2023年10月17日 17:51
 */
@Getter
@AllArgsConstructor
public enum ArchivesDistributeEnum {
    IN_STOCK("在库","档案库房在库档案统计"),
    ON_LOAN("外借中","档案库房外借档案统计"),
    LOSS("遗失","档案库房丢失档案统计"),
    ;
    private String key;
    private String value;
}
