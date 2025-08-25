package com.nineshadow.arch.utils;

import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.MultiFormatWriter;
import com.google.zxing.common.BitMatrix;
import com.nineshadow.arch.vo.print.PrintVo;
import dm.jdbc.util.StringUtil;
import lombok.NoArgsConstructor;
import org.apache.commons.lang.StringUtils;
import org.springframework.util.CollectionUtils;

import javax.imageio.ImageIO;
import java.awt.*;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.util.*;
import java.util.List;
import java.util.stream.Collectors;

@NoArgsConstructor
public class BarcodeGenerator {

    static String barcodeText  = "A-0123456789"; // 条码内容
    static String format = "png"; // 图片格式
    static int barCodeWidth = 60 * 5; // 条码图片宽度
    static int barCodeHeight = 10 * 5; // 条码图片高度
    static String outputFilePath  = "D:\\home\\test\\barcode.png"; // 保
    //头部字体
    static Font fontDown;
    //条码下字体
    static Font fontTop;
    static Map<EncodeHintType, Object> hints;

    static {
        try {
            // 设置二维码参数
            hints = new HashMap<>();
            hints.put(EncodeHintType.CHARACTER_SET, "UTF-8");// 将边距设置为 0，即无边距
            hints.put(EncodeHintType.MARGIN, 0);
//            fontTop = Font.createFont(Font.TRUETYPE_FONT,new File("C:\\Windows\\Fonts\\msyh.ttc"));
            fontTop = new Font("微软雅黑",Font.PLAIN,14);
            fontDown = new Font(Font.DIALOG, Font.PLAIN, 14);
//        } catch (FontFormatException e) {
//            throw new RuntimeException(e);
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    /*
    maven依赖
        <dependency>
            <groupId>com.google.zxing</groupId>
            <artifactId>core</artifactId>
            <version>3.4.0</version>
        </dependency>
        <dependency>
            <groupId>com.google.zxing</groupId>
            <artifactId>javase</artifactId>
            <version>3.4.0</version>
        </dependency>
     */
    public static void main(String[] args) {
//        barcode();
//        test();
        List<String> titles = new ArrayList<>();
        titles.add("档案条码");
        titles.add("A-0123456789");
        titles.add("位置条码");
        titles.add("A-0123456789");
        barcodeFile(75,100,20,titles,"A-0123456789","测试A库房-1组-1区-1列-1层-1节 测试A库房-1组-1区-1列-1层-1节 测试A库房-1组-1区-1列-1层-1节",0,1,0,0,0,0);
    }
    public static void barcode(){
        try {
            BitMatrix bitMatrix = new MultiFormatWriter().encode(barcodeText, BarcodeFormat.CODE_128, barCodeWidth, barCodeHeight);
            BufferedImage image = new BufferedImage(barCodeWidth, barCodeHeight, BufferedImage.TYPE_INT_RGB);
            for (int x = 0; x < barCodeWidth; x++) {
                for (int y = 0; y < barCodeHeight; y++) {
                    image.setRGB(x, y, bitMatrix.get(x, y) ? Color.BLACK.getRGB() : Color.WHITE.getRGB());
                }
            }
            File outputFile = new File(outputFilePath);
            ImageIO.write(image, format, outputFile);

            System.out.println("条码已生成并保存为 " + outputFilePath);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    public static void test(){
        try {
            int width =75 * 5; // 图片宽度
            int height =100 * 5; // 图片高度
            BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
            Graphics2D graphics = image.createGraphics();
            // 设置抗锯齿属性
            graphics.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            // 设置背景颜色为白色
            graphics.setColor(Color.WHITE);
            graphics.fillRect(0, 0, width, height);
            // 设置文字字体和颜色
            Font font = fontTop.deriveFont(Font.PLAIN,20);
            graphics.setFont(font);
            graphics.setColor(Color.BLACK);

            // 绘制第一行文字
            String text = "档案条码  档案名称";
            FontMetrics fontMetrics = graphics.getFontMetrics();
            // 计算文字的宽度和高度
            int textWidth = fontMetrics.stringWidth(text);
            int textHeight = fontMetrics.getHeight();
            // 计算文字的位置使其水平和垂直居中
            int x = (width - textWidth) / 2;
            int y = textHeight + 20;
            graphics.drawString(text, x, y);
            //绘制条码
            x = (width - barCodeWidth) / 2;
            y = y + 20; //与上面文字的间隔
            BitMatrix bitMatrix = new MultiFormatWriter().encode(barcodeText, BarcodeFormat.CODE_128, barCodeWidth, barCodeHeight,hints);
            for (int codeX = 0; codeX < barCodeWidth; codeX++) {
                for (int codeY = 0; codeY < barCodeHeight; codeY++) {
                    image.setRGB(codeX + x, codeY + y, bitMatrix.get(codeX, codeY) ? Color.BLACK.getRGB() : Color.WHITE.getRGB());
                }
            }

            // 设置文字字体和颜色
            graphics.setFont(fontDown);
            graphics.setColor(Color.BLACK);
            fontMetrics = graphics.getFontMetrics();
            //下面条码
//            text = "A-0123456789";
            text = barcodeText;
            // 计算文字的宽度和高度
            textWidth = fontMetrics.stringWidth(text);
            textHeight = fontMetrics.getHeight();
            // 计算文字的位置使其水平和垂直居中
            x = (width - textWidth) / 2;
            y = y + barCodeHeight+textHeight;
            graphics.drawString(text, x, y);
            File outputFile = new File("D:\\home\\test\\test.png");
            ImageIO.write(image, format, outputFile);
        } catch (Exception e){
            e.printStackTrace();
        }
    }

    /**
     * 创建条码
     * @param width          总宽度
     * @param height         总高度
     * @param fontSize       字体大小
     * @param titles          标题
     * @param barcode        条码
     * @param textAlign      对齐方式 0-居中 1-左对齐 2-右对齐
     * @param gap            字体间距
     * @param codeTop 码上下偏移
     * @param codeLeft 码左右偏移
     * @param textTop 字体上下偏移
     * @param textLeft 字体左右偏移
     */
    public static void barcodeFile(Integer width, Integer height, Integer fontSize, List<String> titles, String barcode, String address,
                                   Integer textAlign, Integer gap, Integer codeTop,Integer codeLeft,Integer textTop,Integer textLeft){
        try {
            width *= 5; // 图片宽度
            height *= 5; // 图片高度
            BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
            Graphics2D graphics = image.createGraphics();
            // 设置抗锯齿属性
            graphics.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            // 设置背景颜色为白色
            graphics.setColor(Color.WHITE);
            graphics.fillRect(0, 0, width, height);
            // 设置文字字体和颜色
            Font font = fontTop.deriveFont(Font.PLAIN,fontSize);// new Font(Font.MONOSPACED, Font.PLAIN,fontSize);
            graphics.setFont(font);
            graphics.setColor(Color.BLACK);

            // 绘制第一行文字
            FontMetrics fontMetrics = graphics.getFontMetrics();
            String gapStr = String.join("", Collections.nCopies(gap, " "));
            int x = 0;
            int y = 0;
            int textWidth = 0;
            int textHeight = fontMetrics.getHeight();
            //标题
            if (!CollectionUtils.isEmpty(titles)){
                y = textTop-fontMetrics.getDescent();//去除下边距
                String titleStr = "";
                for (int i = 0;i <= titles.size()-1;i++) {
                    titleStr += titles.get(i) + gapStr;
                    // 计算文字的宽度和高度
                    textWidth = fontMetrics.stringWidth(i==titles.size()-1 ? titleStr:titleStr + titles.get(i+1));
                    if (i+1 == titles.size() || textWidth > width) {
                        titleStr = titleStr.substring(0,titleStr.lastIndexOf(gapStr));
                        textWidth = fontMetrics.stringWidth(titleStr);
                        // 计算文字的位置
                        switch (textAlign){
                            case 0:
                                x = (width - textWidth) / 2;
                                break;
                            case 1:
                                x = 0;
                                break;
                            case 2:
                                x = width - textWidth;
                                break;
                        }
                        x += textLeft;
                        y += textHeight;
                        graphics.drawString(titleStr, x, y);
                        titleStr = "";
                    }
                }
            }

            //计算图片宽高
            int barCodeWidth = (int) (width * 0.8);
            int barCodeHeight = barCodeWidth/3;
            //绘制条码
//            x = (width - barCodeWidth) / 2;
            x = codeLeft;
            y = y + codeTop+1; //与上面文字的间隔
            if (y+barCodeHeight <= height) {
                BitMatrix bitMatrix = new MultiFormatWriter().encode(barcode, BarcodeFormat.CODE_128, barCodeWidth, barCodeHeight,hints);
                for (int codeX = 0; codeX < barCodeWidth; codeX++) {
                    for (int codeY = 0; codeY < barCodeHeight; codeY++) {
                        image.setRGB(codeX + x, codeY + y, bitMatrix.get(codeX, codeY) ? Color.BLACK.getRGB() : Color.WHITE.getRGB());
                    }
                }
            }
            // 设置文字字体和颜色
            graphics.setFont(fontDown);
            graphics.setColor(Color.BLACK);
            fontMetrics = graphics.getFontMetrics();
            //下面条码
            y += barCodeHeight;
            y = drawString(barcode,graphics,fontMetrics,y,width);
//            textWidth = fontMetrics.stringWidth(barcode);
//            textHeight = fontMetrics.getHeight();
//            x = (width - textWidth) / 2;
//            y = y + textHeight;
//            graphics.drawString(barcode, x, y);
            //位置
            if (StringUtils.isNotBlank(address)){
                drawString(address,graphics,fontMetrics,y,width);
            }
            File outputFile = new File("D:\\home\\test\\test2.png");
            ImageIO.write(image, format, outputFile);
        } catch (Exception e){
            System.out.println("生成条码失败");
            e.printStackTrace();
        }
    }

    /**
     * 生成条码，转base64
     * @param vo 打印配置
     * @param titles 标题
     * @param barcode 条码
     * @param address 地址
     * @return
     */
    public static String barcodeBase64ByPrintVo(PrintVo vo, List<String> titles, String barcode, String address) {
        return barcodeBase64(vo.getStyleParams().getWidth(),vo.getStyleParams().getLength(),vo.getStyleParams().getFontSize(),
                titles,barcode,address,vo.getStyleParams().getAlignType(),vo.getStyleParams().getLetterSpacing(),
                vo.getStyleParams().getMarginTop(),vo.getStyleParams().getMarginLeft(),vo.getStyleParams().getPaddingTop(),vo.getStyleParams().getPaddingLeft());
    }
    /**
     * 生成条码，转base64
     * @param width          总宽度
     * @param height         总高度
     * @param fontSize       字体大小
     * @param titles          标题
     * @param barcode        条码
     * @param textAlign      对齐方式 0-居中 1-左对齐 2-右对齐
     * @param gap            字体间距
     * @param codeTop 码上下偏移
     * @param codeLeft 码左右偏移
     * @param textTop 字体上下偏移
     * @param textLeft 字体左右偏移
     */
    public static String barcodeBase64(Integer width, Integer height, Integer fontSize, List<String> titles, String barcode, String address,
                                     Integer textAlign, Integer gap, Integer codeTop,Integer codeLeft,Integer textTop,Integer textLeft){
        try {
            width *= 5; // 图片宽度
            height *= 5; // 图片高度
            BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
            Graphics2D graphics = image.createGraphics();
            // 设置抗锯齿属性
            graphics.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);
            // 设置背景颜色为白色
            graphics.setColor(Color.WHITE);
            graphics.fillRect(0, 0, width, height);
            // 设置文字字体和颜色
            Font font = fontTop.deriveFont(Font.PLAIN,fontSize);// new Font(Font.MONOSPACED, Font.PLAIN,fontSize);
            graphics.setFont(font);
            graphics.setColor(Color.BLACK);

            // 绘制第一行文字
            FontMetrics fontMetrics = graphics.getFontMetrics();
            String gapStr = String.join("", Collections.nCopies(gap, " "));
            int x = 0;
            int y = 0;
            int textWidth = 0;
            int textHeight = fontMetrics.getHeight();
            //标题
            if (!CollectionUtils.isEmpty(titles)){
                y = textTop-fontMetrics.getDescent();
                String titleStr = "";
                for (int i = 0;i <= titles.size()-1;i++) {
                    titleStr += titles.get(i) + gapStr;
                    // 计算文字的宽度和高度
                    textWidth = fontMetrics.stringWidth(i==titles.size()-1 ? titleStr:titleStr + titles.get(i+1));
                    if (i+1 == titles.size() || textWidth > width) {
                        titleStr = titleStr.substring(0,titleStr.lastIndexOf(gapStr));
                        textWidth = fontMetrics.stringWidth(titleStr);
                        // 计算文字的位置
                        switch (textAlign){
                            case 0:
                                x = (width - textWidth) / 2;
                                break;
                            case 1:
                                x = 0;
                                break;
                            case 2:
                                x = width - textWidth;
                                break;
                        }
                        x += textLeft;
                        y += textHeight;
                        graphics.drawString(titleStr, x, y);
                        titleStr = "";
                    }
                }
            }

            //计算图片宽高
            int barCodeWidth = (int) (width * 0.8);
            int barCodeHeight = barCodeWidth/3;
            //绘制条码
            x = codeLeft;
            y = y + codeTop + 1; //与上面文字的间隔
            if (y+barCodeHeight <= height) {
                BitMatrix bitMatrix = new MultiFormatWriter().encode(barcode, BarcodeFormat.CODE_128, barCodeWidth, barCodeHeight,hints);
                for (int codeX = 0; codeX < barCodeWidth; codeX++) {
                    for (int codeY = 0; codeY < barCodeHeight; codeY++) {
                        image.setRGB(codeX + x, codeY + y, bitMatrix.get(codeX, codeY) ? Color.BLACK.getRGB() : Color.WHITE.getRGB());
                    }
                }
            }
            // 设置文字字体和颜色
            graphics.setFont(fontDown);
            graphics.setColor(Color.BLACK);
            fontMetrics = graphics.getFontMetrics();
            //下面条码
            y += barCodeHeight;
            y = drawString(barcode,graphics,fontMetrics,y,width);
            //位置
            if (StringUtils.isNotBlank(address)){
                drawString(address,graphics,fontMetrics,y,width);
            }
            ByteArrayOutputStream baos = new ByteArrayOutputStream();
            ImageIO.write(image, format, baos);
            return "data:image/png;base64," + Base64.getEncoder().encodeToString(baos.toByteArray());
        } catch (Exception e){
            System.out.println("生成条码失败");
            e.printStackTrace();
        }
        return null;
    }
    /**
     * 画文字
     * @param text
     * @param graphics
     * @param fontMetrics
     * @param y
     * @param width
     */
    private static int drawString(String text,Graphics2D graphics,FontMetrics fontMetrics,int y,int width){
        int textHeight = fontMetrics.getHeight();
        int textWidth;
        int x;
        String fontText;
        do {
            //获取需要写入的字体
            fontText = getTextByWidth(text,fontMetrics,width);
            text = text.substring(fontText.length());
            textWidth = fontMetrics.stringWidth(fontText);
            x = (width - textWidth) / 2;
            y = y + textHeight;
            graphics.drawString(fontText, x, y);
        }while (StringUtils.isNotBlank(text));
        return y;
    }

    /**
     * 获取每行要展示的文字
     * @param text
     * @param fontMetrics
     * @param width
     * @return
     */
    private static String getTextByWidth(String text,FontMetrics fontMetrics,int width){
        StringBuilder builder = new StringBuilder();
        for (char str:text.toCharArray()) {
            if (width <= fontMetrics.stringWidth(builder.toString()+str)){
                break;
            }
            builder.append(str);
        }
        return builder.toString();
    }

}
