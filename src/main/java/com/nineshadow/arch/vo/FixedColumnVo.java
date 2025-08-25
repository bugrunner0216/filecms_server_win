package com.nineshadow.arch.vo;

import lombok.Builder;
import lombok.Data;

import java.util.List;

/**
 * *@Class:  FixedColumnVo 固定列信息
 * *@author: xkn
 * *@create: 2023-06-15 14:42
 **/
@Data
@Builder
public class FixedColumnVo {
    //固定列左边节数
    private Integer row_left;
    //固定列左边每节对应层数
    private List<Integer> layer_left;
    //固定列右边多少节
    private Integer row_right;
    //固定列右边每节对应层数
    private List<Integer> layer_right;
    //固定列列号
    private Integer dynamicId;
    //固定列id
    private Integer id;
    //固定列名称
    private String name;
    //固定列档案信息
    private List<ArchiveBoxsVo> archiveBoxs;
}
