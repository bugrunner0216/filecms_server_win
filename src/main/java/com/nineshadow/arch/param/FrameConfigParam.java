package com.nineshadow.arch.param;

import com.nineshadow.arch.vo.ColumnConfigVo;
import lombok.Data;

import java.util.List;

/**
 * *@Class:  FrameConfigParam
 * *@author: xkn
 * *@create: 2023-06-25 9:58
 **/
@Data
public class FrameConfigParam {
    /**
     * 小组id
     */
    private Integer groupId;
    /**
     * 配置内容
     */
    private List<ColumnConfigVo> configVos;
}
