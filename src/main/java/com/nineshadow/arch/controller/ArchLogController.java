package com.nineshadow.arch.controller;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchLog;
import com.nineshadow.arch.service.IArchLogService;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

/**
 * *@Class:  ArchLogController
 * *@author: xkn
 * *@create: 2022-07-21 15:43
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
@Slf4j
@RestController
@RequestMapping("system/log")
public class ArchLogController {
    @Autowired
    private IArchLogService logService;

    /**
     * 查下操作记录
     *
     * @return
     */
    @GetMapping("list")
    public Result<?> list(String number,
                          String bgenTime,
                          String endTime,
                          @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                          @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
        IPage<ArchLog> page = new Page<>(pageNo, pageSize);
        LambdaQueryWrapper<ArchLog> query = new LambdaQueryWrapper<>();
        query.orderByDesc(ArchLog::getCreateTime);
        if (StringUtils.isNotBlank(number)) {
            query.like(ArchLog::getNumber, number);
        }
        if (StringUtils.isNotBlank(bgenTime)) {
            query.gt(ArchLog::getCreateTime, bgenTime);
        }
        if (StringUtils.isNotBlank(endTime)) {
            query.lt(ArchLog::getCreateTime, endTime);
        }
        return Result.OK("查询操作记录成功", logService.page(page, query));
    }
}
