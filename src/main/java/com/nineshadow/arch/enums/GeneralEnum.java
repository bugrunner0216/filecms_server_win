package com.nineshadow.arch.enums;

import lombok.Getter;

/**
 * *@Class:  GeneralEnum
 * *@author: xkn
 * *@create: 2022-08-03 17:08
 * *                    _ooOoo_
 * *                   o8888888o
 * *                  88" . "88
 * *                   (| -_- |)
 * *                    O\ = /O
 * *               ____/`---'\____
 * *              .   ' \\| |// `.
 * *               / \\||| : |||// \
 * *             / _||||| -:- |||||- \
 * *               | | \\\ - /// | |
 * *             | \_| ''\---/'' | |
 * *              \ .-\__ `-` ___/-. /
 * *           ___`. .' /--.--\ `. . __
 * *        ."" '< `.___\_<|>_/___.' >'"".
 * *       | | : `- \`.;`\ _ /`;.`/ - ` : | |
 * *         \ \ `-. \_ __\ /__ _/ .-` / /
 * * ======`-.____`-.___\_____/___.-`____.-'======
 * *                    `=---='
 * *
 * * .............................................
 * *          佛祖保佑             永无BUG
 **/
@Getter
public enum GeneralEnum {
    ADMIN("admin", "管理员"),
    USER("user", "普通用户");
    private String key;
    private String value;

    GeneralEnum(String key, String value) {
        this.key = key;
        this.value = value;
    }
}
