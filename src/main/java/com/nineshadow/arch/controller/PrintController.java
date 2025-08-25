package com.nineshadow.arch.controller;

import com.nineshadow.arch.entity.ArchFrame;
import com.nineshadow.arch.entity.ArchPrint;
import com.nineshadow.arch.enums.IPrint;
import com.nineshadow.arch.param.print.ListTemplatePrintParam;
import com.nineshadow.arch.param.print.PositionBarCodePrintingParm;
import com.nineshadow.arch.param.print.PrintParam;
import com.nineshadow.arch.param.print.TemplatePrintParam;
import com.nineshadow.arch.service.IArchFrameService;
import com.nineshadow.arch.service.IArchPrintService;
import com.nineshadow.arch.utils.BarcodeGenerator;
import com.nineshadow.arch.utils.PrintService;
import com.nineshadow.arch.utils.QrCodeGenerator;
import com.nineshadow.arch.vo.Result;
import com.nineshadow.arch.vo.print.PrintResult;
import com.nineshadow.arch.vo.print.PrintVo;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;
import java.util.stream.Collectors;

/**
 * 打印功能
 */
@Slf4j
@RestController
@RequestMapping("print")
public class PrintController {
    @Autowired
    private IArchPrintService archPrintService;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private PrintService printService;
    /**
     * 查询模板
     * @param mouldType 模板 0-档案模板 1-位置模板
     * @param styleType 样式 0-条码 1-二维码
     * @return
     */
    @GetMapping("select")
    public Result<PrintVo> select(Integer mouldType,Integer styleType){
        if (Objects.isNull(mouldType) || Objects.isNull(styleType)){
            return Result.error("模板和样式不能为空");
        }
        PrintVo print = archPrintService.getByTemplateAndStyle(mouldType,styleType);
        return Result.OK("查询成功",print);
    }

    /**
     * 保存或更新
     * @param vo
     * @return
     */
    @PostMapping("saveOrUpdate")
    public Result<?> saveOrUpdate(@RequestBody PrintVo vo) {
        ArchPrint print = vo.toArchPrint();
        print.setApply(IPrint.APPLY);
        archPrintService.updateUseByTemplate(IPrint.NO_APPLY,vo.getDataParams().getMouldType());
        archPrintService.saveOrUpdate(print);
        return Result.OK("保存成功");
    }

    /**
     * 测设模板打印
     * @param vo
     * @return
     */
    @PostMapping("printTest")
    public Result<String> printTest(@RequestBody PrintVo vo) {
        String base64;
        List<String> titles = new ArrayList<>();
        for (Integer type:vo.getDataParams().getText()) {
            switch (type){
                case 0:
                    titles.add("档案名称");
                    break;
                case 1:
                    titles.add("档案条码");
                    break;
                case 2:
                    titles.add("盒标题");
                    break;
                case 3:
                    titles.add("盒条码");
                    break;
            }
        }
        String address = "";
        if (IPrint.TEMPLATE_POSITION.equals(vo.getDataParams().getMouldType())){
            address = "测试A库房-1组-1区-1列-1层-1节";
        }
        if (IPrint.STYLE_BAR_CODE.equals(vo.getDataParams().getStyleType())){
            base64 = BarcodeGenerator.barcodeBase64(vo.getStyleParams().getWidth(),vo.getStyleParams().getLength(),vo.getStyleParams().getFontSize(),
                    titles,"A-0123456789",address,vo.getStyleParams().getAlignType(),vo.getStyleParams().getLetterSpacing(),
                    vo.getStyleParams().getMarginTop(),vo.getStyleParams().getMarginLeft(),vo.getStyleParams().getPaddingTop(),vo.getStyleParams().getPaddingLeft());
        } else {
            base64 = QrCodeGenerator.qrCodeBase64(vo.getStyleParams().getWidth(),vo.getStyleParams().getLength(),vo.getStyleParams().getFontSize(),
                    titles,"A-0123456789",address,vo.getStyleParams().getAlignType(),vo.getStyleParams().getLetterSpacing(),
                    vo.getStyleParams().getMarginTop(),vo.getStyleParams().getMarginLeft(),vo.getStyleParams().getPaddingTop(),vo.getStyleParams().getPaddingLeft());
        }
        return Result.OK("保存成功",base64);
    }
    /**
     * 位置条码打印
     * @param ids 位置条码ID
     * @return
     */
    @PostMapping("positionBarCodePrinting")
    public Result<String> positionBarCodePrinting(@RequestBody PositionBarCodePrintingParm param){
        PrintVo print = new PrintVo();
        print.initByArchPrint(archPrintService.getApplyByTemplate(IPrint.TEMPLATE_POSITION));
        if (Objects.isNull(print.getId())){
            return Result.error("未设置打印模板");
        }
        List<ArchFrame> frames = frameService.listByIds(param.getIds());
        log.info("查询需要打印的架体成功");
        List<PrintParam> params = frames.stream().map(m -> new PrintParam(print, null, m.getCode(), m.getValue())).collect(Collectors.toList());
        log.info("生成打印成功");
        PrintResult result = printService.print(params);
        if ("ok".equals(result.getStatus())){
            return Result.OK("位置条码打印成功",result.getDesc());
        } else {
            return Result.error(result.getDesc());
        }
    }

    /**
     * 档案模板打印
     * @param templatePrintParams 打印内容
     * @return
     */
    @PostMapping("ArchiveTemplatePrinting")
    public Result<String> ArchiveTemplatePrinting(@RequestBody ListTemplatePrintParam templatePrintParams){
        PrintVo print = new PrintVo();
        print.initByArchPrint(archPrintService.getApplyByTemplate(IPrint.TEMPLATE_ARCHIVE));
        if (Objects.isNull(print.getId())){
            return Result.error("未设置打印模板");
        }
        List<PrintParam> params = templatePrintParams.getTemplatePrintParams().stream().map(m->{
            List<String> titles = new ArrayList<>();
            for (Integer type:print.getDataParams().getText()) {
                switch (type){
                    case 0:
                        titles.add(m.getNAME());
                        break;
                    case 1:
                        titles.add(m.getSN());
                        break;
                    case 2:
                        titles.add(m.getBOX_TITLE());
                        break;
                    case 3:
                        titles.add(m.getBOX_CODE());
                        break;
                }
            }
            return new PrintParam(print,titles, IPrint.TYPE_RECORD_BAR_CODE.equals(print.getDataParams().getBarType())?m.getSN():m.getBOX_CODE(),null);
        }).collect(Collectors.toList());
        PrintResult result = printService.print(params);
        if ("ok".equals(result.getStatus())){
            return Result.OK("档案模板打印请求发送成功",result.getDesc());
        } else {
            return Result.error(result.getDesc());
        }
    }
}
