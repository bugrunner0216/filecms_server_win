package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchPrint;
import com.nineshadow.arch.vo.print.PrintVo;

public interface IArchPrintService extends IService<ArchPrint> {
    /**
     * 获取打印配置
     * @param template 模板 0-档案模板 1-位置模板
     * @param style    样式 0-条码 1-二维码
     * @return
     */
    PrintVo getByTemplateAndStyle(Integer template, Integer style);

    /**
     * 更新使用状态
     * @param apply 是否使用 0-否 1-是
     * @param template 模板 0-档案模板 1-位置模板
     */
    void updateUseByTemplate(Integer apply, Integer template);

    /**
     * 获取使用中的模板
     * @param template 模板 0-档案模板 1-位置模板
     * @return
     */
    ArchPrint getApplyByTemplate(Integer template);

}
