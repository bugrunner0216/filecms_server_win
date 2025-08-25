package com.nineshadow.arch.constant;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/19
 */
public interface TemplateDataStatusConstant {
    /**
     * 待上架
     */
    int NOT_SHELF = 0;
    /**
     * 在库
     */
    int SHELF = 1;
    /**
     * 外借中
     */
    int LEND = 2;
    /**
     * 外借超时
     */
    int TIMEOUT = 3;
    /**
     * 遗失
     */
    int LOSE = 4;
}
