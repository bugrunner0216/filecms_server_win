package com.nineshadow.arch.vo.print;

import com.alibaba.fastjson.JSONArray;
import com.nineshadow.arch.entity.ArchPrint;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.apache.commons.lang.StringUtils;
import org.springframework.util.CollectionUtils;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import java.util.Objects;

@Data
@NoArgsConstructor
@AllArgsConstructor
public class PrintVo implements Serializable {
    /**
     * ID
     */
    private Integer id;
    /**
     * 基本类型
     */
    private DataParams dataParams;
    /**
     * 打印参数配置
     */
    private StyleParams styleParams;

    /**
     * 根据打印表获取的数据初始化内容
     *
     * @param print
     */
    public void initByArchPrint(ArchPrint print) {
        this.id = print.getId();
        this.dataParams = DataParams.builder()
                .mouldType(print.getTemplate())
                .styleType(print.getStyle())
                .barType(print.getType())
                .build();
        this.styleParams = StyleParams.builder()
                .length(print.getLength())
                .width(print.getWidth())
                .fontSize(print.getFontSize())
                .paddingTop(print.getFontTopShift())
                .paddingLeft(print.getFontLiftShift())
                .letterSpacing(print.getFontInterval())
                .alignType(print.getAlignment())
                .marginTop(print.getCodeTopShift())
                .marginLeft(print.getCodeLiftShift())
                .build();
        if (StringUtils.isNotBlank(print.getFontName())) {
            try {
                this.dataParams.setText(JSONArray.parseArray(print.getFontName(), Integer.class));
            } catch (Exception e) {
                System.out.println("文字字段转换异常");
            }
        } else {
            this.dataParams.setText(new ArrayList<>());
        }
    }

    /**
     * 转TDO
     *
     * @return
     */
    public ArchPrint toArchPrint() {
        ArchPrint print = new ArchPrint();
        print.setId(this.id);
        if (Objects.nonNull(dataParams)) {
            print.setTemplate(this.dataParams.getMouldType());
            print.setStyle(this.dataParams.getStyleType());
            print.setType(this.dataParams.getBarType());
            if (!CollectionUtils.isEmpty(this.dataParams.getText())) {
                print.setFontName(JSONArray.toJSONString(this.dataParams.getText()));
            }
        }
        if (Objects.nonNull(styleParams)) {
            print.setLength(this.styleParams.getLength());
            print.setWidth(this.styleParams.getWidth());
            print.setFontSize(this.styleParams.getFontSize());
            print.setFontTopShift(this.styleParams.getPaddingTop());
            print.setFontLiftShift(this.styleParams.getPaddingLeft());
            print.setFontInterval(this.styleParams.getLetterSpacing());
            print.setAlignment(this.styleParams.getAlignType());
            print.setCodeTopShift(this.styleParams.getMarginTop());
            print.setCodeLiftShift(this.styleParams.getMarginLeft());
        }
        return print;
    }
}
