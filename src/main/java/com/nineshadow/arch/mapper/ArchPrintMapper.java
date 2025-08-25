package com.nineshadow.arch.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.nineshadow.arch.entity.ArchPrint;
import com.nineshadow.arch.vo.print.PrintVo;
import javafx.scene.shape.Arc;
import org.apache.ibatis.annotations.Param;

public interface ArchPrintMapper extends BaseMapper<ArchPrint> {
    /**
     * 获取打印设置
     * @param template 模板 0-档案模板 1-位置模板
     * @param style    样式 0-条码 1-二维码
     * @return
     */
    ArchPrint getByTemplateAndStyle(@Param("template") Integer template, @Param("style") Integer style);

    /**
     * 获取使用中的模板
     * @param template 模板 0-档案模板 1-位置模板
     * @return
     */
    ArchPrint getApplyByTemplate(@Param("template") Integer template);
}
