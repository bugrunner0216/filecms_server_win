package com.nineshadow.arch.controller;

import cn.hutool.core.util.ObjectUtil;
import com.alibaba.fastjson.JSONArray;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchBrowser;
import com.nineshadow.arch.service.IArchBrowserService;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * *@Class:  ArchBrowserController
 * *@author: xkn
 * *@create: 2022-07-18 10:10
 **/
@Slf4j
@RestController
@RequestMapping("system/browser")
public class ArchBrowserController {
    @Autowired
    private IArchBrowserService browserService;

    /**
     * 新建外借人
     *
     * @param browser
     * @return
     */
    @PostMapping("add")
    public Result<?> add(@RequestBody ArchBrowser browser) {
        if (StringUtils.isBlank(browser.getNum())) {
            return Result.error("请输入卡号");
        }
//        if (StringUtils.isBlank(browser.getName())) {
//            return Result.error("请输入姓名");
//        }
//        if (StringUtils.isBlank(browser.getCardId())) {
//            return Result.error("请输入身份证");
//        }
//        if (StringUtils.isBlank(browser.getPhone())) {
//            return Result.error("请输入电话");
//        }
        if (ObjectUtil.isNotNull(browserService.getByNum(browser.getNum()))) {
            return Result.error("卡号已存在");
        }
        return Result.OK("新建外借人成功", browserService.save(browser));
    }

    /**
     * 外借人员列表
     *
     * @param num      卡号
     * @param name     姓名
     * @param idCard   身份证
     * @param phone    手机号
     * @param pageNo   当前页
     * @param pageSize 每页显示条数
     * @return
     */
    @GetMapping("list")
    public Result<?> list(String num,
                          String name,
                          String idCard,
                          String phone,
                          @RequestParam(defaultValue = "1") Integer pageNo,
                          @RequestParam(defaultValue = "10") Integer pageSize) {
        LambdaQueryWrapper<ArchBrowser> query = new LambdaQueryWrapper<>();
        if (StringUtils.isNotBlank(num)) {
            query.like(ArchBrowser::getNum, num);
        }
        if (StringUtils.isNotBlank(name)) {
            query.like(ArchBrowser::getName, name);
        }
        if (StringUtils.isNotBlank(phone)) {
            query.like(ArchBrowser::getPhone, phone);
        }
        if (StringUtils.isNotBlank(idCard)) {
            query.like(ArchBrowser::getCardId, idCard);
        }
        query.orderByDesc(ArchBrowser::getCreateTime);
        IPage<ArchBrowser> page = new Page<>(pageNo, pageSize);
        return Result.OK("外借人员列表", browserService.page(page, query));
    }

    /**
     * 保存外借人员信息
     *
     * @param json
     * @return
     */
    @PostMapping("updateBatch")
    public Result<?> updateBatch(@RequestBody String json) {
        List<ArchBrowser> items = JSONArray.parseArray(json, ArchBrowser.class);
        browserService.updateBatchById(items);
        return Result.OK("保存外借人员信息成功");
    }

    /**
     * 导入
     */
    @PostMapping("importBrowser")
    public Result<?> importBrowser(@RequestParam(value = "file") MultipartFile multipartFile,
                                   HttpServletResponse response) {
        try {
            browserService.importData(multipartFile, response);
        } catch (Exception e) {
            log.error("外借人员导入失败：{}", e.getMessage());
            return Result.error("外借人员导入失败", e.getMessage());
        }
        return Result.OK("外借人员列表成功");
    }

    public static void main(String[] args) {
        System.out.println();
    }
}
