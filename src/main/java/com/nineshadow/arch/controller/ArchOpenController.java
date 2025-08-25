package com.nineshadow.arch.controller;

import com.nineshadow.arch.entity.ArchOpenControl;
import com.nineshadow.arch.entity.ArchOpenFrameControl;
import com.nineshadow.arch.entity.ArchOpenPhoneControl;
import com.nineshadow.arch.mapper.ArchOpenControlMapper;
import com.nineshadow.arch.mapper.ArchOpenFrameControlMapper;
import com.nineshadow.arch.mapper.ArchOpenPhoneControlMapper;
import com.nineshadow.arch.vo.Result;
import org.springframework.web.bind.annotation.*;

import javax.annotation.Resource;

/**
 * 开放接口
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/28
 */
@RestController
@RequestMapping("/open")
public class ArchOpenController {

    @Resource
    private ArchOpenControlMapper archOpenControlMapper;
    @Resource
    private ArchOpenFrameControlMapper archOpenFrameControlMapper;
    @Resource
    private ArchOpenPhoneControlMapper archOpenPhoneControlMapper;

    @GetMapping("/arch")
    public Object getArchControl() {
        ArchOpenControl res = archOpenControlMapper.selectByPrimaryKey(1);
        return Result.OK(res);
    }

    @PutMapping("/arch")
    public Object updateArchControl(@RequestBody ArchOpenControl archOpenControl) {
        archOpenControlMapper.updateByPrimaryKeySelective(archOpenControl);
        return Result.OK("更新成功");
    }

    @GetMapping("/frame")
    public Object getFrameControl() {
        ArchOpenFrameControl res = archOpenFrameControlMapper.selectByPrimaryKey(1);
        return Result.OK(res);
    }

    @PutMapping("/frame")
    public Object updateFrameControl(@RequestBody ArchOpenFrameControl archOpenFrameControl) {
        archOpenFrameControlMapper.updateByPrimaryKeySelective(archOpenFrameControl);
        return Result.OK("更新成功");
    }

    @GetMapping("/phone")
    public Object getPhoneControl() {
        ArchOpenPhoneControl res = archOpenPhoneControlMapper.selectByPrimaryKey(1);
        return Result.OK(res);
    }

    @PutMapping("/phone")
    public Object updatePhoneControl(@RequestBody ArchOpenPhoneControl archOpenPhoneControl) {
        archOpenPhoneControlMapper.updateByPrimaryKey(archOpenPhoneControl);
        return Result.OK("更新成功");
    }
}
