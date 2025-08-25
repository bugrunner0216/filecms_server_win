package com.nineshadow.arch.enums;

/**
 * *@Class:  RoleEnum
 * *@author: xkn
 * *@create: 2022-08-02 10:50
 * *                                                 __----~~~~~~~~~~~------___
 * *                                   .  .   ~~//====......          __--~ ~~
 * *                   -.            \_|//     |||\\  ~~~~~~::::... /~
 * *                ___-==_       _-~o~  \/    |||  \\            _/~~-
 * *        __---~~~.==~||\=_    -_--~/_-~|-   |\\   \\        _/~
 * *    _-~~     .=~    |  \\-_    '-~7  /-   /  ||    \      /
 * *  .~       .~       |   \\ -_    /  /-   /   ||      \   /
 * * /  ____  /         |     \\ ~-_/  /|- _/   .||       \ /
 * * |~~    ~~|--~~~~--_ \     ~==-/   | \~--===~~        .\
 * *          '         ~-|      /|    |-~\~~       __--~~
 * *                      |-~~-_/ |    |   ~\_   _-~            /\
 * *                           /  \     \__   \/~                \__
 * *                       _--~ _/ | .-~~____--~-/                  ~~==.
 * *                      ((->/~   '.|||' -_|    ~~-/ ,              . _||
 * *                                 -_     ~\      ~~---l__i__i__i--~~_/
 * *                                 _-~-__   ~)  \--______________--~~
 * *                               //.-~~~-~_--~- |-------~~~~~~~~
 * *                                      //.-~~~--\
 * *                               神兽保佑
 * *                              代码无BUG!
 **/
public enum RoleEnum {
    JURISDICTION(0, "无权限"),
    READ_ONLY(1, "只读"),
    ALL_PERMISSIONS(2, "所有权限"),
    ;
    private Integer key;
    private String value;

    RoleEnum(Integer key, String value) {
        this.key = key;
        this.value = value;
    }
    public static RoleEnum getByKey(Integer key){
        for (RoleEnum role:values()){
            if (role.getKey().equals(key)){
                return role;
            }
        }
        return JURISDICTION;
    }
    public Integer getKey() {
        return key;
    }

    public String getValue() {
        return value;
    }
}
