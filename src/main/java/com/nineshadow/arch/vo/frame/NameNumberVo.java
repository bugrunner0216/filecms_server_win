package com.nineshadow.arch.vo.frame;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 名称和编号
 */
@Data
@AllArgsConstructor
@NoArgsConstructor
public class NameNumberVo {
    /**
     * 名称
     */
    private String name;
    /**
     * 编号
     */
    private Integer nameNumber;
}
