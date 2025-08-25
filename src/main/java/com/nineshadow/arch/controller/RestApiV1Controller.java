package com.nineshadow.arch.controller;

import com.nineshadow.arch.domain.RestApiV1Domain;
import com.nineshadow.arch.enums.DualArchiveTypeEnum;
import com.nineshadow.arch.enums.ResultStatusEnum;
import com.nineshadow.arch.param.v1.DualArchiveParam;
import com.nineshadow.arch.vo.Result;
import org.apache.commons.lang.StringUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Objects;

@RestController
@RequestMapping("v1")
public class RestApiV1Controller {
    @Autowired
    private RestApiV1Domain restApiV1Domain;

    @PostMapping("DualArchive")
    public Integer dualArchive(@RequestBody DualArchiveParam param){
        if (StringUtils.isBlank(param.getSn())){
            return ResultStatusEnum.SN_DOES_NOT_EXIST.getCode();
        }
        if (Objects.isNull(param.getType())){
            return ResultStatusEnum.TYPE_INVALID_ARGUMENT.getCode();
        }
        if (StringUtils.isBlank(param.getTemplateName())){
            return ResultStatusEnum.TEMPLATE_NAME_INVALID_ARGUMENT.getCode();
        }
        try {
            return restApiV1Domain.dualArchive(param);
        } catch (Exception e){
            return ResultStatusEnum.FAIL.getCode();
        }
//        return ResultStatusEnum.WIN.getCode();
    }
}
