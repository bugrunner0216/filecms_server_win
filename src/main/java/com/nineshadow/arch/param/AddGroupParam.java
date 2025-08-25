package com.nineshadow.arch.param;

import com.nineshadow.arch.entity.ArchFrameSetting;
import com.nineshadow.arch.service.Group1;
import com.nineshadow.arch.service.Group2;
import lombok.Data;

import javax.validation.constraints.NotNull;

/**
 * *@Class:  AddGroupParam
 * *@author: xkn
 * *@create: 2023-07-26 14:14
 **/
@Data
public class AddGroupParam extends ArchFrameSetting {
    /**
     * 库房ID
     */
    @NotNull(message = "库房ID不能为空",groups = {Group1.class, Group2.class})
    private Integer roomId;
}
