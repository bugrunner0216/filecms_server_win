package com.nineshadow.arch;


import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.nineshadow.arch.service.IArchTemplateService;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.time.DateUtils;
import org.apache.poi.hssf.util.HSSFColor;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.junit.jupiter.api.Test;
import org.junit.runner.RunWith;
import org.mybatis.generator.api.MyBatisGenerator;
import org.mybatis.generator.config.Configuration;
import org.mybatis.generator.config.xml.ConfigurationParser;
import org.mybatis.generator.internal.DefaultShellCallback;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.junit4.SpringRunner;

import java.io.File;
import java.io.InputStream;
import java.util.*;
import java.util.regex.Pattern;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/8/16
 */
@Slf4j
public class CommonTest {

    @Test
    public void test6() {
        int[] ints = new int[10];
        System.out.println(IntStream.of(ints).boxed().collect(Collectors.toList()));
    }

    @Test
    public void test5() {
        String s = "cyh-01组-02区-1673882550808列-1673882551168节-2层";
        String[] strings = s.split("-");
        Pattern p = Pattern.compile("[^0-9]");
        List<Long> list = Arrays.asList(strings).subList(2, strings.length)
                .stream()
                .map(CommonUtils::extraNum)
                .collect(Collectors.toList());
        System.out.println(list);
    }


    @Test
    public void test4() {
        System.out.println(new Date().getDay());
        System.out.println(DateUtils.truncate(new Date(), Calendar.DATE));
    }

    @Test
    public void testExec() throws Exception{
        //MBG 执行过程中的警告信息
        List<String> warnings = new ArrayList<String>();
        //当生成的代码重复时，覆盖原代码
        boolean overwrite = true;
        //读取我们的 MBG 配置文件
        InputStream is = CommonUtils.class.getResourceAsStream("/generatorConfig.xml");
        ConfigurationParser cp = new ConfigurationParser(warnings);
        Configuration config = cp.parseConfiguration(is);
        is.close();

        DefaultShellCallback callback = new DefaultShellCallback(overwrite);
        //创建 MBG
        MyBatisGenerator myBatisGenerator = new MyBatisGenerator(config, callback, warnings);
        //执行生成代码
        myBatisGenerator.generate(null);
        //输出警告信息
        for (String warning : warnings) {
            log.warn(warning);
        }
    }

    @Test
    public void test() {
        System.out.println(CommonUtils.generateCode());
//        System.out.println(RandomStringUtils.randomNumeric(6));
        ExcelWriter writer = ExcelUtil.getWriter();
        writer.setDestFile(new File("D:\\code\\svn_arch\\src\\test\\java\\com\\nineshadow\\arch\\1.xls"));
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                writer.getOrCreateCell(i,j).setCellValue( i + "," + j);
            }
        }
        CellStyle cellStyle = writer.createCellStyle(0, 0);
        cellStyle.setFillForegroundColor(HSSFColor.HSSFColorPredefined.RED.getIndex());
        cellStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        writer.flush();
    }

    public static void main(String[] args) {
    }
}
