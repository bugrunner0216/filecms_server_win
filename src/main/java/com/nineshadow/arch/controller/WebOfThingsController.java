package com.nineshadow.arch.controller;

import com.nineshadow.arch.vo.Result;
import lombok.Data;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * *@Class:  WebOfThingsController
 * *@author: xkn
 * *@create: 2022-08-08 15:24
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
@RestController
@RequestMapping("webOfThings")
public class WebOfThingsController {
    /**
     * 写标签
     */
    @PostMapping("writeLabel")
    public Result<?> writeLabel(){
        return Result.error("写标签功能开发中");
    }
    /**
     * 打印
     */
    @PostMapping("print")
    public Result<?> print(){
        return Result.error("打印功能开发中");
    }
    /**
     * 同步描述
     */
    @PostMapping("synchronizationDescription")
    public Result<?> synchronizationDescription(){
        return Result.error("同步描述功能开发中");
    }
    /**
     * 语音播报
     */
    @PostMapping("voiceAnnouncements")
    public Result<?> voiceAnnouncements(){
        return Result.error("语音播报功能开发中");
    }
    /**
     * 编辑
     */
    @PostMapping("edit")
    public Result<?> edit(){
        return Result.error("编辑印功能开发中");
    }

}
