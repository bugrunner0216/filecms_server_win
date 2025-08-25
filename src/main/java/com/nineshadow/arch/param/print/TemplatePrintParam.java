package com.nineshadow.arch.param.print;

import com.fasterxml.jackson.annotation.JsonFormat;
import com.fasterxml.jackson.annotation.JsonProperty;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class TemplatePrintParam implements Serializable {
    /**
     * 档案名称
     */
    @JsonProperty("NAME")
    private String NAME;
    /**
     * 档案条码
     */
    @JsonProperty("SN")
    private String SN;
    /**
     * 盒标题
     */
    @JsonProperty("BOX_TITLE")
    private String BOX_TITLE;
    /**
     * 盒条码
     */
    @JsonProperty("BOX_CODE")
    private String BOX_CODE;
}
