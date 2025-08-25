package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.conditions.update.UpdateWrapper;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchPrint;
import com.nineshadow.arch.mapper.ArchPrintMapper;
import com.nineshadow.arch.service.IArchPrintService;
import com.nineshadow.arch.vo.print.PrintVo;
import lombok.extern.slf4j.Slf4j;
import org.apache.ibatis.annotations.Update;
import org.springframework.stereotype.Service;

import java.util.Objects;

@Slf4j
@Service
public class ArchPrintServiceImpl extends ServiceImpl<ArchPrintMapper,ArchPrint> implements IArchPrintService {

    @Override
    public PrintVo getByTemplateAndStyle(Integer template, Integer style) {
        ArchPrint print = baseMapper.getByTemplateAndStyle(template, style);
        PrintVo vo = new PrintVo();
        if (Objects.isNull(print)){
            print = new ArchPrint();
            print.setTemplate(template);
            print.setStyle(style);
        }
        vo.initByArchPrint(print);
        return vo;
    }

    @Override
    public void updateUseByTemplate(Integer apply, Integer template) {
        update(new LambdaUpdateWrapper<ArchPrint>().set(ArchPrint::getApply,apply).eq(ArchPrint::getTemplate,template));
    }

    @Override
    public ArchPrint getApplyByTemplate(Integer template) {
        return baseMapper.getApplyByTemplate(template);
    }

}
