package com.nineshadow.arch.param.print;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.io.Serializable;
import java.util.List;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class ListTemplatePrintParam implements Serializable {
    private List<TemplatePrintParam> templatePrintParams;
}
