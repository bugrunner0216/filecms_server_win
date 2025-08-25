package com.nineshadow.arch.utils;

import cn.hutool.core.io.IoUtil;
import cn.hutool.extra.pinyin.PinyinUtil;
import cn.hutool.json.JSONUtil;
import cn.hutool.poi.excel.ExcelReader;
import cn.hutool.poi.excel.ExcelUtil;
import com.alibaba.fastjson2.JSON;
import com.nineshadow.arch.entity.ArchHardwareTask;
import com.nineshadow.arch.entity.ArchTableHead;
import com.nineshadow.arch.lanuch.HallServer;
import dm.jdbc.driver.DmdbNClob;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang.StringUtils;
import org.springframework.util.Assert;
import org.springframework.util.CollectionUtils;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.Reader;
import java.lang.reflect.Field;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.*;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/13
 */
@Slf4j
public class CommonUtils {
    public static final ThreadLocal<SimpleDateFormat> formatter = ThreadLocal.withInitial(() -> new SimpleDateFormat("HH:mm"));
    public static final String GENERATE_CODE = "generateCode";
    public static final String[] ZH_WEEK = {"星期一","星期二","星期三","星期四","星期五","星期六","星期日"};
    /**
     * 转拼音
     * @param tableNames
     * @return
     */
    public static List<String> toPingYing(List<String> tableNames){
        for (int i=0;i<tableNames.size();i++) {
            tableNames.set(i,PinyinUtil.getPinyin(tableNames.get(i), "_").toUpperCase());
        }
        return tableNames;
    }

    /**
     * 集合拆分
     * @param list
     * @param chunkSize
     * @return
     * @param <T>
     */
    public static <T> List<List<T>> splitList(List<T> list, int chunkSize) {
        List<List<T>> subLists = new ArrayList<>();
        for (int i = 0; i < list.size(); i += chunkSize) {
            int endIndex = Math.min(i + chunkSize, list.size());
            subLists.add(list.subList(i, endIndex));
        }
        return subLists;
    }
    /**
     * 提取字符串中数字
     *
     * @param s
     * @return
     */
    public static Long extraNum(String s) {
        Pattern p = Pattern.compile("[^0-9]");
        Matcher matcher = p.matcher(s);
        long res = -1;
        try {
            res = Long.parseLong(matcher.replaceAll("").trim());
        } catch (Exception e) {
        }
        return res;
    }

    /**
     * 生成档案条码
     *
     * @return
     */
    public static synchronized String generateCode() {
        return BigInteger.valueOf(System.nanoTime()).toString(32).toUpperCase();
    }

    /**
     * object -> map 速度快点
     * <p>
     * {@link org.apache.commons.beanutils.BeanUtils#describe(Object)}
     * <p>
     * {@link org.springframework.cglib.beans.BeanMap#create(Object)}
     *
     * @param obj
     * @return
     * @throws IllegalAccessException
     */
    public static Map<String, Object> toMap(Object obj)  {
        Field[] fields = obj.getClass().getDeclaredFields();
        Map<String, Object> res = new LinkedHashMap<>(fields.length);
        for (Field field : fields) {
            field.setAccessible(true);
            try {
                res.put(field.getName(), field.get(obj));
            } catch (IllegalAccessException e) {
                throw new RuntimeException(e);
            }
        }
        return res;
    }

    /**
     * 通过tableId获取表名
     *
     * @param tableId
     * @return
     */
    public static String getTableNameById(Integer tableId) {
        Assert.isTrue(Objects.nonNull(tableId), "id不能为空");
        ArchTableHead archTableHead = HallServer.archTableHeadMapper.selectByPrimaryKey(tableId);
        Assert.isTrue(Objects.nonNull(archTableHead), "模板不存在");
        return PinyinUtil.getPinyin(archTableHead.getTableName(), "_").toUpperCase();
    }


    /**
     * xml转换为map
     *
     * @param file
     * @return
     * @throws IOException
     */
    public static Map<String, Object> xmlToMap(MultipartFile file) throws IOException {
        String xml = IoUtil.read(file.getInputStream(), StandardCharsets.UTF_8);
        return JSONUtil.parseFromXml(xml);
    }

    /**
     * txt转换为map
     *
     * @param file
     * @return
     * @throws IOException
     */
    public static List<Map<String, Object>> txtToMap(MultipartFile file) throws IOException {
        String txt = IoUtil.read(file.getInputStream(), StandardCharsets.UTF_8);
        txt = txt.replaceAll("\"", "");
        String[] rows = txt.split("\r\n");
        String[] titles = rows[0].split("\t");
        ArrayList<Map<String, Object>> res = new ArrayList<>(rows.length - 1);
        for (int i = 1; i < rows.length; i++) {
            String[] row = rows[i].split("\t");
            HashMap<String, Object> data = new HashMap<>(titles.length);
            for (int j = 0; j < titles.length; j++) {
                data.put(titles[j], row[j]);
            }
            res.add(data);
        }
        return res;
    }

    /**
     * excel转换为map
     *
     * @param file
     * @return
     */
    public static List<Map<String, Object>> excelToMap(MultipartFile file) throws IOException {
        ExcelReader reader = ExcelUtil.getReader(file.getInputStream());
        // huTool读取excel 1：表示表格头所在行，2：从第几行开始读取，2147483647：行的最大值
        return reader.readAll();//ArchBrowser.class
    }

    /**
     * 拼接sql
     *
     * @param tableName
     * @param saveFlag
     * @param map         POST请求体
     * @param orderBy
     * @param orderDirect
     * @return
     */
    public static String spliceSql4Post(String tableName, Integer saveFlag, Map<String, Object> map, String orderBy, String orderDirect) {
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT * FROM ")
                .append(tableName)
                .append(" WHERE DELETE_FLAG = 0 ");
        if (saveFlag != 2) {
            sb.append("AND SAVE_FLAG = ").append(saveFlag);
        }
        for (String s : map.keySet()) {
            SqlInjectUtils.filterContent(s);
            if (Objects.nonNull(map.get(s))) {
                SqlInjectUtils.filterContent(JSON.toJSONString(map.get(s)));
                if (s.toUpperCase().contains("TIME") && !CollectionUtils.isEmpty((Collection<?>) map.get(s))) {
                    List<String> o = (List<String>) map.get(s);
                    sb.append(" AND ").append(s).append(" >= '").append(o.get(0)).append("'")
                            .append(" AND ").append(s).append(" <= '").append(o.get(1)).append("'");
                } else if (!(map.get(s) instanceof Collection) && StringUtils.isNotBlank(map.get(s).toString())) {
                    sb.append(" AND ").append(s);
//                            .append(" = '").append(map.get(s)).append("'")
                    if ("POSITION".equals(s)){
                        sb.append(" = '").append(map.get(s)).append("'");
                    } else {
                        sb.append(" LIKE CONCAT('%','").append(map.get(s)).append("','%')");
                    }
                }
            }
        }
        sb.append(" ORDER BY ").append(orderBy).append(" ").append(orderDirect);
//        log.info("spliceSql4Post: sql  -> {}", sb);
        return sb.toString();
    }

    /**
     * 拼接sql
     *
     * @param tableName
     * @param saveFlag
     * @param map       GET请求参数
     * @return
     */
    public static String spliceSql4Get(String tableName, Integer saveFlag, Map<String, String[]> map) {
        if (map.isEmpty()) {
            return StringUtils.EMPTY;
        }
        StringBuilder sb = new StringBuilder();
        sb.append("SELECT * FROM ")
                .append(tableName)
                .append(" WHERE DELETE_FLAG = 0 ");
        if (saveFlag != 2) {
            sb.append("AND SAVE_FLAG = ").append(saveFlag);
        }
        for (String s : map.keySet()) {
            SqlInjectUtils.filterContent(s);
            if (Objects.nonNull(map.get(s))) {
                SqlInjectUtils.filterContent(JSON.toJSONString(map.get(s)));
                if (s.toUpperCase().contains("TIME") && map.get(s).length > 1) {
                    sb.append(" AND ").append(s).append(" >= '").append(map.get(s)[0]).append("'")
                            .append(" AND ").append(s).append(" <= '").append(map.get(s)[1]).append("'");
                } else {
                    //TODO mysql修改
//                    log.info("mysql修改");
                    sb.append(" AND ").append(s)
//                            .append(" = '").append(map.get(s)[0]).append("'")
                            .append(" LIKE CONCAT('%','").append(map.get(s)[0]).append("','%')")
                    ;//.append(" LIKE CONCAT('%','").append(map.get(s)[0]).append("','%')");
                }
            }
        }
//        log.info("spliceSql4Get: sql -> {}", sb);
        return sb.toString();
    }

    /**
     * 处理大文本
     * @param list
     */
    public static void handleLargeText(List<HashMap<String,Object>> list){
        list.parallelStream().forEach(i->{
            //处理大文本
            for (String key:i.keySet()) {
                if (i.get(key) instanceof DmdbNClob) {
                    try(Reader reader = ((DmdbNClob) i.get(key)).getCharacterStream()){
                        i.put(key, IOUtils.toString(reader));
                    } catch (Exception e){
                        e.printStackTrace();
                    }
                }
            }
        });
    }

    /**
     * 获取今日是星期几
     * @return 中文 星期一到星期日
     */
    public static String getToDayZhWeek(){
        return ZH_WEEK[getToDayWeek()-1];
    }

    /**
     * 获取今日是星期几
     * @return 数字 1-7
     */
    public static Integer getToDayWeek(){
        DayOfWeek dayOfWeek = LocalDate.now().getDayOfWeek();
        return dayOfWeek.getValue();
    }

    /**
     * 获取时分
     * @param date
     * @return
     */
    public static String getHHmm(Date date){
        return formatter.get().format(date);
    }
}
