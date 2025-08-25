package com.nineshadow.arch.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;
import lombok.extern.slf4j.Slf4j;

import java.util.Date;

/**
 * *@Class:  ArchUserGroupLog
 * *@author: xkn
 * *@create: 2022-07-27 10:36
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
@Data
@TableName("arch_user_group_log")
public class ArchUserGroupLog {
    @TableId(type = IdType.AUTO)
    private Integer id;

    private Integer userId;

    private Integer groupId;

    @TableField(fill = FieldFill.INSERT)
    private Date createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private Date updateTime;
}
