package com.nineshadow.arch.param.print;

import com.nineshadow.arch.enums.IPrint;
import com.nineshadow.arch.utils.BarcodeGenerator;
import com.nineshadow.arch.utils.QrCodeGenerator;
import com.nineshadow.arch.vo.print.PrintVo;
import lombok.Data;

import java.util.List;

@Data
public class PrintParam {
    /**
     * 图片
     */
    private String base64Data;
    /**
     *  //任务模式 预览/直接打印 preview/direct
     */
//    private String imageFormat;
    private String taskMode;
    /**
     * 用户
     */
    private String userID;

    private TaskInfo taskInfo;
    @Data
    public class TaskInfo{
        private String userId;
        private String type;
    }
    /**
     * @param print 打印配置
     * @param titles 标题
     * @param barcode 条码
     * @param address 地址
     * @return
     */
    public PrintParam(PrintVo print, List<String> titles, String barcode, String address){
        if (IPrint.STYLE_BAR_CODE.equals(print.getDataParams().getStyleType())){
            this.base64Data = BarcodeGenerator.barcodeBase64ByPrintVo(print,titles,barcode,address);
        } else {
            this.base64Data = QrCodeGenerator.qrCodeBase64ByPrintVo(print,titles,barcode,address);
        }
        this.taskMode = "direct";
        this.taskInfo = new TaskInfo();
        this.taskInfo.setType("info");
        this.taskInfo.setUserId("abc123456");
    }
}
