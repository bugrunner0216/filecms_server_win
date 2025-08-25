package com.nineshadow.arch.param.ox;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * 档案刷新
 * @author xkn
 * @date 2023年10月15日 10:48
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FrameRefreshDto {
    /**
     * 存放档案
     */
    private Long inTheLibrary;
    /**
     * 借出
     */
    private Long lend;
}
