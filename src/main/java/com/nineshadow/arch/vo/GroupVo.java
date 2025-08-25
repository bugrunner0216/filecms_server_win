package com.nineshadow.arch.vo;

import lombok.Data;

import java.util.List;

/**
 * *@Class:  GroupVo 组
 * *@author: xkn
 * *@create: 2023-06-15 14:27
 **/
@Data
public class GroupVo extends FrameControlVo{
    //区域数组，包含当前库下所有区域
    private List<AreasVo> areas;
    //当前区域固定列信息
    private FixedColumnVo fixedColumn;

    public GroupVo(FrameControlVo vo) {
        this.id = vo.id;
        this.name = vo.name;
        this.wind = vo.wind;
        this.lock = vo.lock;
        this.stop = vo.stop;
        this.value = vo.value +"-"+vo.name;
    }
}
