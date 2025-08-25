package com.nineshadow.arch.controller;

import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.nineshadow.arch.entity.ArchDict;
import com.nineshadow.arch.entity.ArchDictItem;
import com.nineshadow.arch.service.IArchDictItemService;
import com.nineshadow.arch.service.IArchDictService;
import com.nineshadow.arch.service.IArchTableFieldService;
import com.nineshadow.arch.vo.Result;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.*;

/**
 * *@Class:  ArchDictController
 * *@author: xkn
 * *@create: 2022-07-14 10:28
 **/
@RestController
@RequestMapping("/system/dict")
public class ArchDictController {
    @Autowired
    private IArchDictService dictService;
    @Autowired
    private IArchDictItemService dictItemService;
    @Autowired
    private IArchTableFieldService tableFieldService;

    /**
     * 获取字典列表
     *
     * @return
     */
    @GetMapping("list")
    public Result<?> list() {
        return Result.OK("查询字典成功", dictService.list());
    }

    /**
     * 新建字典
     */
    @PostMapping("createDict")
    public Result<?> createDict(String dictName) {
        if (StringUtils.isBlank(dictName)) {
            return Result.error("请输入字典名称");
        }
        ArchDict dict = dictService.getByDictName(dictName);
        if (Objects.nonNull(dict)) {
            return Result.error("新建字典失败，字典已存在");
        }
        dict = new ArchDict();
        dict.setDictName(dictName);
        dictService.save(dict);
        return Result.OK("新建字典成功");
    }

    /**
     * 删除字典
     *
     * @parm id 字典id
     */
    @DeleteMapping("deleteById")
    public Result<?> deleteById(@RequestParam Integer dictId) {
        if (tableFieldService.countByDictId(dictId) > 0) {
            return Result.error("删除失败，字典已被使用");
        }
        dictService.removeById(dictId);
        return Result.OK("删除字典成功");
    }

    /**
     * 删除字典项
     *
     * @param dictItems
     * @return
     */
    @PostMapping("deleteDictItemByIds")
    public Result<?> deleteDictItemByIds(@RequestBody String dictItems) {
        List<Integer> items = JSON.parseArray(dictItems, Integer.class);
        dictItemService.removeBatchByIds(items);
        return Result.OK("删除订单项成功");
    }

    /**
     * 根据字典id获取字典项
     *
     * @param dictId   字典id
     * @param pageNo
     * @param pageSize
     * @return
     */
    @GetMapping("getDictById")
    public Result<?> getDictById(@RequestParam Integer dictId,
                                 @RequestParam(name = "pageNo", defaultValue = "1") Integer pageNo,
                                 @RequestParam(name = "pageSize", defaultValue = "10") Integer pageSize) {
//        IPage<ArchDictItem> page = new Page<>(pageNo,pageSize);
        return Result.OK("获取字典项成功", dictItemService.getByDictId(new Page<>(pageNo, pageSize), dictId));
    }

    /**
     * 保存字典项
     *
     * @param item
     * @return
     */
    @PostMapping("createDictItem")
    public Result<?> createDictItem(@RequestBody String item) {
        List<ArchDictItem> items = JSON.parseArray(item, ArchDictItem.class);
        items.forEach(i -> {
            if (Objects.nonNull(i.getDictId()) && StringUtils.isNotBlank(i.getValue())) {
                dictItemService.saveOrUpdate(i);
            }
        });
        return Result.OK("保存字典项成功");
    }
}
