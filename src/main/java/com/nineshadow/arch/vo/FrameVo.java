package com.nineshadow.arch.vo;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2023/5/30
 */
@Data
@NoArgsConstructor
public class FrameVo {
    private Integer id;
    private String name;
    private Integer rootId;
    @JsonInclude(JsonInclude.Include.NON_EMPTY)
    private List<FrameVo> children;

    public FrameVo(Integer id, String name, Integer rootId) {
        this.id = id;
        this.name = name;
        this.rootId = rootId;
    }
}
