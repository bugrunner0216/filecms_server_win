package com.nineshadow.arch.param.frame.control;

import com.nineshadow.arch.entity.ArchFrameControl;
import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * @author xkn
 * @date 2023年09月19日 10:37
 */
@Data
public class FrameControlParam extends ArchFrameControl {

    /**
     * 操作类型 0-急停 1-语音开关 2-解锁/锁架 3-通风 4-闭架 5-保存 6-开启电源 7-关闭电源
     */
    @NotNull(message = "请指定操作类型")
    private Integer type;
}
