package com.nineshadow.arch.service.impl;

import cn.dev33.satoken.stp.StpUtil;
import cn.hutool.core.date.DateUtil;
import cn.hutool.core.lang.Assert;
import cn.hutool.extra.pinyin.PinyinUtil;
import cn.hutool.json.JSONArray;
import cn.hutool.json.JSONObject;
import cn.hutool.poi.excel.ExcelReader;
import cn.hutool.poi.excel.ExcelUtil;
import cn.hutool.poi.excel.ExcelWriter;
import com.alibaba.fastjson.JSON;
import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.core.conditions.update.LambdaUpdateWrapper;
import com.baomidou.mybatisplus.core.metadata.IPage;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.constant.FrameTypeConstant;
import com.nineshadow.arch.constant.LendStatusConstant;
import com.nineshadow.arch.constant.TemplateDataStatusConstant;
import com.nineshadow.arch.dto.TemplateDto;
import com.nineshadow.arch.dto.vo.UnifyQueryVo;
import com.nineshadow.arch.entity.*;
import com.nineshadow.arch.enums.*;
import com.nineshadow.arch.enums.template.TemplateStatusEnum;
import com.nineshadow.arch.lanuch.HallServer;
import com.nineshadow.arch.mapper.*;
import com.nineshadow.arch.service.*;
import com.nineshadow.arch.thirtypart.entity.ArchInfoOpenEntity;
import com.nineshadow.arch.thirtypart.enums.CmdEnum;
import com.nineshadow.arch.thirtypart.util.ThirtyUtil;
import com.nineshadow.arch.utils.CommonUtils;
import com.nineshadow.arch.utils.SpringContextUtils;
import com.nineshadow.arch.vo.ArchiveBoxsVo;
import com.nineshadow.arch.vo.LayerNode;
import com.nineshadow.arch.vo.LendNotReturnMsg;
import com.nineshadow.arch.vo.Result;
import dm.jdbc.driver.DmdbNClob;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.compress.utils.Lists;
import org.apache.commons.io.IOUtils;
import org.apache.commons.lang.StringUtils;
import org.apache.ibatis.annotations.Param;
import org.apache.poi.hssf.util.HSSFColor;
import org.apache.poi.ss.usermodel.CellStyle;
import org.apache.poi.ss.usermodel.FillPatternType;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.MediaType;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.CollectionUtils;
import org.springframework.util.MimeTypeUtils;
import org.springframework.web.multipart.MultipartFile;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.time.LocalDateTime;
import java.util.*;
import java.util.stream.Collectors;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/11
 */
@Slf4j
@Service
public class ArchTemplateServiceImpl implements IArchTemplateService {

    @Autowired
    private IArchTableFieldService archTableFieldService;
    @Resource
    private TemplateMapper templateMapper;
    @Resource
    private ArchTableHeadMapper archTableHeadMapper;
    @Resource
    private ArchDictItemMapper archDictItemMapper;
    @Resource
    private ArchFrameMapper archFrameMapper;
    @Resource
    private ArchFrameDataMapper archFrameDataMapper;
    @Resource
    private ArchLendRecordMapper archLendRecordMapper;
    @Resource
    private ArchRecycleMapper archRecycleMapper;
    @Autowired
    private IArchFrameDataService archFrameDataService;
    @Autowired
    private IArchBrowserService archBrowserService;
    @Autowired
    private IArchFrameService archFrameService;
    @Resource
    private ArchTableFieldMapper archTableFieldMapper;
    @Resource
    private ArchTableColumnsMapper archTableColumnsMapper;
    @Autowired
    private RedisTemplate<String, Object> redisTemplate;
    @Autowired
    private ThirtyUtil thirtyUtil;
    @Autowired
    private IArchFrameDataService frameDataService;
    @Autowired
    private IArchFrameService frameService;
    @Autowired
    private IArchFrameSettingService frameSettingService;

    @Transactional
    @Override
    public void generateTemplate(Integer tableId, List<ArchTableField> tableFields) {
        String tableName = CommonUtils.getTableNameById(tableId);
        templateMapper.generateTable(tableName, tableFields);
        tableFields.stream().forEach(i->{
            //添加注释
            addFieldComments(tableName,i.getFieldName(),chickDictToVarchar(i.getFieldType()),i.getTitle());
            archTableFieldService.save(i);
        });
        templateMapper.addBots(tableName,tableName+"SN","SN");
        templateMapper.addBots(tableName,tableName+"POSITION","POSITION");
    }

    @Override
    public void changeField(String tableName, String fieldName, ArchTableField archTableField) {
        templateMapper.changeField(tableName, fieldName, archTableField);
    }

    @Override
    public void deleteField(String tableName, String fieldName) {
        templateMapper.deleteField(tableName, fieldName);
    }

    @Override
    public void addField(String tableName, ArchTableField archTableField) {
        templateMapper.addField(tableName, archTableField);
    }

    @Override
    public void addData(String tableName, Map<String, Object> data) {
        templateMapper.addData(tableName, data);
    }

    @Override
    public void editData(String tableName, Map<String, Object> data) {
        Object id = data.get("ID");
        Map<String, Object> map = templateMapper.listByIds(tableName, Collections.singletonList((Integer) id)).get(0);
        if (!Objects.equals(map.get("SN"), data.get("SN"))) {
            Assert.isTrue(!CommonConstant.SNS.contains(data.get("SN")), "档案条码不可重复");
        }
        data.remove("ID");
        templateMapper.editData(tableName, id, data);
        CommonConstant.SNS.remove(map.get("SN"));
        redisTemplate.opsForSet().remove(CommonConstant.ARCH_SNS, map.get("SN"));
        CommonConstant.SNS.add(data.get("SN"));
        redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, data.get("SN"));
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + data.get("SN"));
    }

    @Override
    public void page(Page<HashMap<String, Object>> page, String tableName, String orderBy, String orderDirect, Map<String, Object> map, Integer saveFlag) {
        String sql = CommonUtils.spliceSql4Post(tableName, saveFlag, map, orderBy, orderDirect);
        templateMapper.page(page, sql);
    }

    @Override
    public void deleteTemplate(String tableName) {
        templateMapper.deleteTemplate(tableName);
    }

    @Transactional(rollbackFor = RuntimeException.class)
    @Override
    public void importData(Integer tableId, MultipartFile multipartFile, HttpServletResponse response) throws IOException {
        String originalFilename = multipartFile.getOriginalFilename();
        String tableName = CommonUtils.getTableNameById(tableId);
        if (originalFilename.endsWith("xls") || originalFilename.endsWith("xlsx")) {
            // todo 导入新加 '存放位置(position)'
            List<ArchTableField> tableFieldList = archTableFieldService.list(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
            Map<String, Field> fieldMap = tableFieldList.parallelStream().collect(Collectors.toMap(ArchTableField::getTitle, item -> {
                Field field = new Field();
                field.setName(item.getFieldName());
                if (Objects.equals(item.getFieldType(), "dict")) {
                    List<ArchDictItem> archDictItems = archDictItemMapper.selectList(new LambdaQueryWrapper<ArchDictItem>().eq(ArchDictItem::getDictId, item.getDictId()).select(ArchDictItem::getValue));
                    if (!archDictItems.isEmpty()) {
                        List<String> list = archDictItems.stream().map(ArchDictItem::getValue).collect(Collectors.toList());
                        field.setType("dict:" + String.join(",", list));
                    }
                } else {
                    field.setType(item.getFieldType());
                }
                return field;
            }));
            InputStream inputStream = multipartFile.getInputStream();
            ExcelReader reader = ExcelUtil.getReader(inputStream);
            ExcelWriter writer = reader.getWriter();
            List<Object> titles = reader.readRow(0);
            boolean tempFlag = false;
            for (int i = 0; i < titles.size(); i++) {
                String s = titles.get(i).toString();
                //删除为空的标题
                if (StringUtils.isBlank(s)){
                    titles.remove(i);
                    continue;
                }
                if (!fieldMap.containsKey(s) && !Objects.equals("存放位置", s)) {
                    CellStyle cellStyle = writer.createCellStyle(i, 0);
                    cellStyle.setFillForegroundColor(HSSFColor.HSSFColorPredefined.RED.getIndex());
                    cellStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                    tempFlag = true;
                }
            }
            if (tempFlag) {
                response.setStatus(HttpServletResponse.SC_OK);
                response.setHeader("Content-Disposition", "attachment;filename=错误提示.xls");
                response.setContentType(MimeTypeUtils.APPLICATION_OCTET_STREAM_VALUE);
                writer.flush(response.getOutputStream(), true);
                return;
            }
            ArrayList<Map<String, Object>> maps = new ArrayList<>(reader.getRowCount() - 1);
            ArrayList<ArchFrameData> frameDataArrayList = new ArrayList<>(reader.getRowCount() - 1);
            boolean dataMistakeFlag = false;
            HashSet<Object> set = new HashSet<>(reader.getRowCount() - 1);
            PositionAllNodeStr positionAllNode = new PositionAllNodeStr();
            // 读取行
            for (int i = 1; i < reader.getRowCount(); i++) {
                List<Object> rowData = reader.readRow(i);
                HashMap<String, Object> datas = new HashMap<>(rowData.size());
                // 检查行内数据是否符合格式
                for (int j = 0; j < rowData.size(); j++) {
                    try {
                        Object title = titles.get(j);
                        String columnData = "";
                        if (Objects.nonNull(rowData.get(j))){
                            columnData = rowData.get(j).toString();
                        }
                        ArchFrameData archFrameData = new ArchFrameData();
                        // 存放位置特殊处理
                        if (Objects.equals("存放位置", title) && StringUtils.isNotBlank(columnData)) {
                            ArchFrame frame = frameService.getByValue(FrameEnum.NODAL_LAYER.getKey().intValue(), positionAllNode.addframeValue(columnData).toFrameStr());
                            if (Objects.isNull(frame)){
                                //查列
                                frame = frameService.getByValue(FrameEnum.AREA.getIntKey(),positionAllNode.getFrame()+"-"+positionAllNode.getArea());
                                if (Objects.nonNull(frame)) {
                                    //中间固定列特殊处理
                                    frame = frameService.getFixedColumnByGroupId(frame.getParentId());
                                    if (Objects.nonNull(frame)) {
                                        positionAllNode.setColumn(frame.getName());
                                        frame = frameService.getByValue(FrameEnum.NODAL_LAYER.getKey().intValue(), positionAllNode.toFrameStr());
                                    }
                                }
                            }
                            Assert.isTrue(Objects.nonNull(frame), "存放位置处数据有问题");
                            datas.put("POSITION", frame.getId());
                            datas.put("SAVE_FLAG", 1);
                            archFrameData.setTableId(tableId);
                            archFrameData.setFrameId(frame.getId());
                            archFrameData.setBoxCode(datas.getOrDefault("BOX_CODE", "").toString());
//                            frameDataArrayList.add(archFrameData);
                        }
                        frameDataArrayList.add(archFrameData);
                        Field field = fieldMap.get(title.toString());
                        if (Objects.nonNull(field)) {
                            if (field.type.contains("dict")) {
                                Assert.isTrue(field.type.contains(columnData), title + "处字典格式不正确");
                                datas.put(field.name, columnData);
                            } else if (field.type.contains("int")) {
                                int data = Integer.parseInt(columnData);
                                datas.put(field.name, data);
                            } else if (field.type.contains("datetime")) {
                                Date data = DateUtil.parse(columnData).toJdkDate();
                                datas.put(field.name, data);
                            } else {
                                datas.put(field.name, columnData);
                            }
                            if (Objects.equals(field.getName(), "SN")) {
                                Assert.isFalse(CommonConstant.SNS.contains(columnData), title + "处数据唯一不可重复");
                                CommonConstant.SNS.add(columnData);
                                set.add(columnData);
                            }
                        }
                    } catch (Exception e) {
                        log.error("数据校验失败",e);
                        CellStyle cellStyle = writer.createCellStyle(j, i);
                        cellStyle.setFillForegroundColor(HSSFColor.HSSFColorPredefined.RED.getIndex());
                        cellStyle.setFillPattern(FillPatternType.SOLID_FOREGROUND);
                        dataMistakeFlag = true;
                        break;
                    }
                }
                maps.add(datas);
            }
            if (dataMistakeFlag) {
                CommonConstant.SNS.removeAll(set);
                response.setStatus(HttpServletResponse.SC_OK);
                response.setHeader("Content-Disposition", String.format("attachment;filename=%s.xls", URLEncoder.encode("错误提示", StandardCharsets.UTF_8.name())));
                response.setContentType(MimeTypeUtils.APPLICATION_OCTET_STREAM_VALUE);
                writer.flush(response.getOutputStream(), true);
            } else {
                for (int i = 0; i < maps.size(); i++) {
                    templateMapper.addData(tableName, maps.get(i));
                    if (Objects.nonNull(maps.get(i).get("SAVE_FLAG"))) {
                        Integer maxId = templateMapper.selectMaxId(tableName);
                        ArchFrameData archFrameData = frameDataArrayList.get(i);
                        archFrameData.setDataId(maxId);
                        archFrameDataService.save(archFrameData);
                    }
                }
                redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
                SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
            }
        } else if (originalFilename.endsWith("xml")) {
            Map<String, Object> xml = CommonUtils.xmlToMap(multipartFile);
            JSONObject records = (JSONObject) xml.get("RECORDS");
            JSONArray record = records.getJSONArray("RECORD");
            HashSet<Object> set = new HashSet<Object>(record.size());
            for (Object o : record) {
                Map<String, Object> map = (Map<String, Object>) o;
                Assert.isFalse(CommonConstant.SNS.contains(map.get("SN").toString())
                        || set.contains(map.get("SN").toString()), "档案条码重复");
                set.add(map.get("SN").toString());
                map.remove("ID");
                templateMapper.addData(tableName, map);
            }
            CommonConstant.SNS.addAll(set);
            redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
            SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
        } else if (originalFilename.endsWith("txt")) {
            List<Map<String, Object>> maps = CommonUtils.txtToMap(multipartFile);
            HashSet<Object> set = new HashSet<>(maps.size());
            for (Map<String, Object> map : maps) {
                Assert.isFalse(CommonConstant.SNS.contains(map.get("SN").toString())
                        || set.contains(map.get("sn")), "档案条码重复");
                set.add(map.get("SN"));
                map.remove("ID");
                templateMapper.addData(tableName, map);
            }
            CommonConstant.SNS.addAll(set);
            redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
            SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
        }
    }

    @Transactional
    @Override
    public void loseData(List<LendNotReturnMsg> msgs) {
        Set<String> set = msgs.stream().map(msg -> {
            ArchLendRecord archLendRecord = new ArchLendRecord();
            archLendRecord.setId(msg.getId());
            archLendRecord.setStatus(LendStatusConstant.LOSE);
            archLendRecordMapper.updateById(archLendRecord);
            String tableName = CommonUtils.getTableNameById(msg.getTableId());
            updateStatus(tableName, Collections.singletonList(msg.getDataId().toString()), TemplateDataStatusConstant.LOSE);
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, msg.getDataId().toString());
            return baseInfo.getSn();
        }).collect(Collectors.toSet());
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
    }

    @Transactional
    @Override
    public void returnData(String name, List<LendNotReturnMsg> msgs) {
        Set<String> set = msgs.stream().map(msg -> {
            ArchLendRecord archLendRecord = new ArchLendRecord();
            archLendRecord.setId(msg.getId());
            archLendRecord.setReturnPerson(name);
            archLendRecord.setReturnTime(new Date());
            archLendRecord.setStatus(LendStatusConstant.RETURN);
            archLendRecordMapper.updateById(archLendRecord);
            String tableName = CommonUtils.getTableNameById(msg.getTableId());
            updateStatus(tableName, Collections.singletonList(msg.getDataId().toString()), TemplateDataStatusConstant.SHELF);
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, msg.getDataId().toString());
            return baseInfo.getSn();
        }).collect(Collectors.toSet());
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
    }

    @Override
    public Page<Map<String, Object>> listLendMsg(Page<ArchLendRecord> page, Integer tableId, String begin, String end, Integer status, String reason) {
        Page<Map<String, Object>> res = new Page<>();
        Page<ArchLendRecord> lendRecordPage = archLendRecordMapper.selectPage(page, new LambdaQueryWrapper<ArchLendRecord>()
                .eq(ArchLendRecord::getTableId, tableId)
                .gt(StringUtils.isNotBlank(begin), ArchLendRecord::getBrowsingTime, begin)
                .le(StringUtils.isNotBlank(end), ArchLendRecord::getBrowsingTime, end)
                .eq(Objects.nonNull(status), ArchLendRecord::getStatus, status)
                .like(StringUtils.isNotBlank(reason), ArchLendRecord::getBrowsingReason, reason));
        res.setPages(lendRecordPage.getPages());
        res.setTotal(lendRecordPage.getTotal());
        if (!lendRecordPage.getRecords().isEmpty()) {
            List<Map<String, Object>> list = lendRecordPage.getRecords().stream().map(ArchLendRecord::toLendMsg).collect(Collectors.toList());
            res.setRecords(list);
        }
        return res;
    }

    @Override
    public void exportLendMsg(List<List<String>> datas, HttpServletResponse response) throws IOException {
        ExcelWriter writer = ExcelUtil.getWriterWithSheet("1");
        for (int i = 0; i < datas.size(); i++) {
            for (int j = 0; j < datas.get(i).size(); j++) {
                writer.getOrCreateCell(j, i).setCellValue(datas.get(i).get(j));
            }
        }
        response.setStatus(HttpServletResponse.SC_OK);
        response.setHeader("Content-Disposition", "attachment;filename=外借报表.xls");
        response.setContentType(ExcelUtil.XLS_CONTENT_TYPE);
        writer.flush(response.getOutputStream());
    }

    @Override
    public Map<String, Integer> statisticByTableId(Integer tableId) {
        List<ArchTableField> fieldList = archTableFieldService.list(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
        String tableName = CommonUtils.getTableNameById(tableId);
        HashMap<String, Integer> res = new HashMap<>(fieldList.size());
        Map<String, String[]> parameterMap = SpringContextUtils.getHttpServletRequest().getParameterMap();
        String spliceSql = CommonUtils.spliceSql4Get(tableName, 1, parameterMap);
        for (ArchTableField archTableField : fieldList) {
            Integer num = templateMapper.statisticNum(spliceSql, tableName, archTableField.getFieldName());
            res.put(archTableField.getFieldName(), num);
        }
        return res;
    }

    @Override
    public Integer importTemplate(Integer frameId, String templateName, Integer type, MultipartFile multipartFile) throws IOException {
        ExcelReader reader = ExcelUtil.getReader(multipartFile.getInputStream());
        TemplateHeadersEnums templateHeadersEnums = TemplateHeadersEnums.TYPE_ENUM_MAP.get(type);
        Assert.isTrue(Objects.nonNull(templateHeadersEnums), "模板类型不符合");
        Map<String, String> headers = templateHeadersEnums.getHeaders();
        int rowCount = reader.getRowCount();
        Assert.isTrue(rowCount > 0, "表格缺少数据");
        List<Object> titles = reader.readRow(0);
        Assert.isTrue(titles.containsAll(headers.keySet()), "表格缺少必要字段");
        ArchTableHead tableHead = ArchTableHead.builder()
                .tableName(templateName)
                .frameId(frameId)
                .type(type.byteValue())
                .build();
        archTableHeadMapper.insert(tableHead);
        ArrayList<ArchTableField> archTableFields = new ArrayList<>(titles.size());
        for (int i = 0; i < titles.size(); i++) {
            String fieldName;
            if (headers.containsKey(titles.get(i).toString())) {
                fieldName = headers.get(titles.get(i).toString());
            } else {
                fieldName = PinyinUtil.getPinyin(titles.get(i).toString(), "_").toUpperCase();
            }
            ArchTableField tableField = ArchTableField.builder()
                    .tableId(tableHead.getId())
                    .title(titles.get(i).toString())
                    .fieldName(fieldName)
                    .fieldType("varchar(255)")
                    .width(200)
                    .build();
            archTableFields.add(tableField);
            reader.getOrCreateCell(i, 0).setCellValue(fieldName);
        }
        HashSet<Object> set = new HashSet<>();
        List<Map<String, Object>> maps = reader.readAll();
        try {
            for (Map<String, Object> data : maps) {
                if (set.contains(data.get("SN")) || CommonConstant.SNS.contains(data.get("SN"))) {
                    throw new RuntimeException("档案条码重复");
                }
                set.add(data.get("SN"));
            }
            generateTemplate(tableHead.getId(), archTableFields);
        } catch (Exception e) {
            archTableHeadMapper.deleteByPrimaryKey(tableHead.getId());
            throw new RuntimeException(e.getMessage());
        }
        for (Map<String, Object> data : maps) {
            addData(PinyinUtil.getPinyin(templateName, "_"), data);
        }
        if (!set.isEmpty()) {
            CommonConstant.SNS.addAll(set);
            redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
        }
        return tableHead.getId();
    }

    @Override
    public List<Map<String, Object>> listLendMsgByIds(List<String> ids) {
        List<Map<String, Object>> res = null;
        List<ArchLendRecord> records = archLendRecordMapper.selectList(new LambdaQueryWrapper<ArchLendRecord>()
                .in(ArchLendRecord::getId, ids));
        if (!records.isEmpty()) {
            res = records.stream().map(ArchLendRecord::toLendMsg).collect(Collectors.toList());
        }
        return res;
    }

    @Override
    public List<LendNotReturnMsg> listLendNotReturnMsgByIds(List<String> strings) {
        List<LendNotReturnMsg> res = null;
        List<ArchLendRecord> records = archLendRecordMapper.selectList(new LambdaQueryWrapper<ArchLendRecord>()
                .in(ArchLendRecord::getId, strings));
        if (!records.isEmpty()) {
            res = records.stream().map(ArchLendRecord::toLendNotReturnMsg).collect(Collectors.toList());
        }
        return res;
    }

    @Override
    public List<Map<String, Object>> listMergeData(IPage page, String tableName, String boxCode, String boxTitle) {
        List<Map<String, Object>> boxCodes = templateMapper.listBoxCodes(page, tableName, boxCode, boxTitle);
        if (!boxCodes.isEmpty()) {
            for (Map<String, Object> map : boxCodes) {
                List<Map<String, Object>> res = templateMapper.listByBoxCode(tableName, map.get("BOX_CODE"));
                res.forEach(item -> {
                    if (Objects.nonNull(item.get("POSITION"))) {
                        String position = item.get("POSITION").toString();
                        if (StringUtils.isNotBlank(position) && StringUtils.isNumeric(position)) {
                            item.put("POSITION", archFrameService.getById(Integer.parseInt(position)).getValue());
                        }
                    }
                });
                map.put("children", res);
            }
        }
        return boxCodes;
    }

    @Transactional
    @Override
    public Result addTemplateData(Integer tableId, List<Map<String, Object>> datas) {
        String tableName = CommonUtils.getTableNameById(tableId);
        HashSet<Object> set = new HashSet<>();
        for (Map<String, Object> data : datas) {
            if (set.contains(data.get("SN")) || CommonConstant.SNS.contains(data.get("SN"))) {
                return Result.error("档案条码重复");
            }
            set.add(data.get("SN"));
        }
        for (Map<String, Object> data : datas) {
            addData(tableName, data);
        }
        CommonConstant.SNS.addAll(set);
        redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
        return Result.OK("添加成功");
    }

    @Override
    public Result listTemplateData(Integer tableId, Map<String, Object> map) {
        String tableName = CommonUtils.getTableNameById(tableId);
        Integer pageNo = (Integer) map.getOrDefault("pageNo", 1);
        map.remove("pageNo");
        Integer pageSize = (Integer) map.getOrDefault("pageSize", 10);
        map.remove("pageSize");
        String orderBy = (String) map.getOrDefault("orderBy", "ID");
        map.remove("orderBy");
        String orderDirect = (String) map.getOrDefault("orderDirect", "DESC");
        map.remove("orderDirect");
        Integer saveFlag = (Integer) map.getOrDefault("saveFlag", 0);
        map.remove("saveFlag");
        //TODO 3d跳转web查询位置信息
        Map<String, Object> is3DData = (Map<String, Object>)map.getOrDefault("__is3d_data", null);
        map.remove("__is3d_data");
        //根据位置查询
        if (Objects.nonNull(is3DData)){
            String position = (String) is3DData.getOrDefault("position", null);
            if (StringUtils.isNotBlank(position)) {
                map.put("POSITION", position);
            }
        }

        Page<HashMap<String, Object>> page = new Page<>(pageNo.longValue(), pageSize.longValue());
//        CommonUtils.spliceQuery(map);
        page(page, tableName, orderBy, orderDirect, map, saveFlag);
        if (!page.getRecords().isEmpty()) {
            page.getRecords().forEach(item -> {
                if (Objects.nonNull(item.get("POSITION"))) {
                    String position = item.get("POSITION").toString();
                    if (StringUtils.isNotBlank(position) && StringUtils.isNumeric(position)) {
                        ArchFrame arch = archFrameService.getById(Integer.parseInt(position));
                        item.put("POSITION", Objects.nonNull(arch) ? arch.getValue() : "");
                    }
                }
            });
        }
        CommonUtils.handleLargeText(page.getRecords());
        return Result.OK(page);
    }

    @Transactional
    @Override
    public Result addTemplateField(Integer tableId, List<ArchTableField> archTableFields) {
        archTableFields.forEach(ArchTableField::handleFieldName);
        String tableName = CommonUtils.getTableNameById(tableId);
        List<ArchTableField> list = archTableFieldMapper.selectList(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
        if (!list.isEmpty()) {
            List<String> fieldNames = list.stream().map(ArchTableField::getFieldName).collect(Collectors.toList());
            for (ArchTableField field : archTableFields) {
                if (fieldNames.contains(field.getFieldName())) {
                    return Result.error("列名不可重复");
                }
            }
        }
        StringBuilder sb = new StringBuilder();
        for (ArchTableField archTableField : archTableFields) {
            archTableFieldMapper.insert(archTableField);
            if (Objects.equals(archTableField.getFieldType(), "dict")) {
                archTableField.setFieldType("varchar(255)");
            }
            addField(tableName, archTableField);
            //添加注释
            addFieldComments(tableName,archTableField.getFieldName(),chickDictToVarchar(archTableField.getFieldType()),archTableField.getTitle());
            sb.append(",").append(archTableField.getFieldName());
        }
        ArchTableColumns archTableColumns = archTableColumnsMapper.selectByTableId(tableId);
        if (Objects.nonNull(archTableColumns)) {
            archTableColumns.setColumns(archTableColumns.getColumns() + sb.toString());
            archTableColumnsMapper.updateByPrimaryKeySelective(archTableColumns);
        }
        ArchTableHead archTableHead = HallServer.archTableHeadMapper.selectByPrimaryKey(tableId);
        SpringContextUtils.setRequestAttachLog("模板" + archTableHead.getTableName() + "进行了修改");
        return Result.OK("添加成功");
    }

    @Transactional
    @Override
    public void deleteTemplateField(Integer tableId, List<ArchTableField> archTableFields) {
        String tableName = CommonUtils.getTableNameById(tableId);
        ArchTableColumns archTableColumns = archTableColumnsMapper.selectByTableId(tableId);
        List<String> columns = null;
        if (Objects.nonNull(archTableColumns)) {
            columns = Arrays.asList(archTableColumns.getColumns().split(","));
        }
        for (ArchTableField archTableField : archTableFields) {
            archTableFieldMapper.deleteByPrimaryKey(archTableField.getId());
            deleteField(tableName, archTableField.getFieldName());
            if (Objects.nonNull(columns)) {
                columns.remove(archTableField.getFieldName());
            }
        }
        if (Objects.nonNull(columns)) {
            archTableColumns.setColumns(String.join(",", columns));
            archTableColumnsMapper.updateByPrimaryKeySelective(archTableColumns);
        }
        ArchTableHead archTableHead = HallServer.archTableHeadMapper.selectByPrimaryKey(tableId);
        SpringContextUtils.setRequestAttachLog("模板" + archTableHead.getTableName() + "进行了修改");
    }

    @Transactional
    @Override
    public Result changeTemplateField(Integer tableId, List<ArchTableField> newTableFields) {
        newTableFields.forEach(ArchTableField::handleFieldName);
        String tableName = CommonUtils.getTableNameById(tableId);
        ArchTableColumns archTableColumns = archTableColumnsMapper.selectByTableId(tableId);
        List<String> columns = null;
        if (Objects.nonNull(archTableColumns)) {
            columns = Arrays.asList(archTableColumns.getColumns().split(","));
        }
        List<ArchTableField> list = archTableFieldMapper.selectList(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
        if (!list.isEmpty()) {
            Map<String, Integer> map = list.stream().collect(Collectors.toMap(ArchTableField::getFieldName, ArchTableField::getId));
            for (ArchTableField field : newTableFields) {
                if (map.containsKey(field.getFieldName()) && !map.get(field.getFieldName()).equals(field.getId())) {
                    return Result.error("列名不可重复!");
                }
            }
        }
        // new -> old
        HashMap<ArchTableField, ArchTableField> map = new HashMap<>(newTableFields.size());
        try {
            for (ArchTableField newTableField : newTableFields) {
                ArchTableField oldTableField = archTableFieldMapper.selectByPrimaryKey(newTableField.getId());
                // changeField(tableName, oldFieldName, newTableField);
                dmChangeField(tableName, oldTableField, newTableField);
                map.put(newTableField, oldTableField);
                if (Objects.nonNull(columns)) {
                    columns.set(columns.indexOf(oldTableField.getFieldName()), newTableField.getFieldName());
                }
            }
            for (ArchTableField archTableField : newTableFields) {
                archTableFieldMapper.updateByPrimaryKeySelective(archTableField);
                if (Objects.equals(archTableField.getFieldType(), "dict")) {
                    archTableField.setFieldType("varchar(255)");
                }
            }
        } catch (Exception e) {
            if (!map.isEmpty()) {
                for (Map.Entry<ArchTableField, ArchTableField> entry : map.entrySet()) {
                    // changeField(tableName, entry.getKey(), entry.getValue());
                    dmChangeField(tableName, entry.getKey(), entry.getValue());
                }
            }
            log.error("模板属性更新失败",e);
            throw new RuntimeException("模板属性更改失败");
        }
        if (Objects.nonNull(columns)) {
            archTableColumns.setColumns(String.join(",", columns));
            archTableColumnsMapper.updateByPrimaryKeySelective(archTableColumns);
        }
        if (!map.isEmpty()) {
            ArchTableHead archTableHead = HallServer.archTableHeadMapper.selectByPrimaryKey(tableId);
            SpringContextUtils.setRequestAttachLog("模板" + archTableHead.getTableName() + "进行了修改");
        }
        return Result.OK("修改成功");
    }

    /**
     * dm 修改字段 (varchar修改为text报错
     *
     * @param tableName
     * @param oldArchTableField
     * @param archTableField
     */
    private void dmChangeField(String tableName, ArchTableField oldArchTableField, ArchTableField archTableField) {
        if (!oldArchTableField.getFieldType().equals(archTableField.getFieldType())) {
            // 修改属性
            //如果是大文本，那么新建立一个字段，然后复制过来
            if (archTableField.getFieldType().equals("text") || oldArchTableField.getFieldType().equals("text")){
                //创建一个新字段
                ArchTableField cope = new ArchTableField();
                cope.setFieldName("COPY_FIELD");
                cope.setFieldType(archTableField.getFieldType());
                addField(tableName, cope);
                //复制老字段到新字段
                templateMapper.copyField(tableName,cope.getFieldName(),oldArchTableField.getFieldName());
                //删除老字段
                templateMapper.deleteField(tableName,oldArchTableField.getFieldName());
                //设置新字段名为老字段名
                templateMapper.renameFieldName(tableName, cope.getFieldName(), oldArchTableField.getFieldName());
            } else {
                templateMapper.modifyFieldType(tableName, oldArchTableField.getFieldName(), archTableField.getFieldType());
            }
        }
        if (!oldArchTableField.getFieldName().equals(archTableField.getFieldName())) {
            // 修改名称
            templateMapper.renameFieldName(tableName, oldArchTableField.getFieldName(), archTableField.getFieldName());
        }
        //添加备注
        if (!oldArchTableField.getTitle().equals(archTableField.getTitle())){
            addFieldComments(tableName,archTableField.getFieldName(),archTableField.getFieldType(),chickDictToVarchar(archTableField.getTitle()));
        }
    }

    @Transactional
    @Override
    public void deleteTemplate(Integer tableId) {
        String tableName = CommonUtils.getTableNameById(tableId);
        // 查询表是否存在
//        Integer num = templateMapper.checkTableExists(tableName);
//        if (num > 0) {
        String resultTableName = templateMapper.checkTableExists(tableName);
        if (StringUtils.isNotBlank(resultTableName)) {
            List<String> sns = templateMapper.getAllSns(tableName);
            deleteTemplate(tableName);
            if (!sns.isEmpty()) {
                CommonConstant.SNS.removeAll(sns);
                redisTemplate.opsForSet().remove(CommonConstant.ARCH_SNS, sns.toArray());
            }
        }
        archFrameDataService.removeByTableIdAndDataId(tableId,tableId);
        archTableHeadMapper.deleteByPrimaryKey(tableId);
        archTableFieldMapper.delete(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
        archLendRecordMapper.delete(new LambdaQueryWrapper<ArchLendRecord>().eq(ArchLendRecord::getTableId, tableId));
        archRecycleMapper.delete(new LambdaQueryWrapper<ArchRecycle>().eq(ArchRecycle::getTableId, tableId));
    }

    @Transactional
    @Override
    public Object addTemplate(ArchTableHead tableHead) {
        Assert.isTrue(TemplateHeadersEnums.TYPE_ENUM_MAP.containsKey(tableHead.getType().intValue()), "模板类型不符合");
        Long count = archTableHeadMapper.selectCount(
                new LambdaQueryWrapper<ArchTableHead>()
                        .eq(ArchTableHead::getTableName, tableHead.getTableName())
        );
        Assert.isTrue(count == 0, "模板名已存在!");
        archTableHeadMapper.insert(tableHead);
        generateTemplate(tableHead);
        return Result.OK(Collections.singletonMap("tableId", tableHead.getId()));
    }

    @Override
    public Result listLibWithTemplate() {
        List<ArchFrame> archFrames = archFrameMapper.selectList(
                new LambdaQueryWrapper<ArchFrame>()
                        .eq(ArchFrame::getType, FrameTypeConstant.LIB)
                        .in(!HallServer.archUserService.isAdmin(StpUtil.getLoginIdAsInt()), ArchFrame::getId, frameService.getrootIdsByUserId(StpUtil.getLoginIdAsInt(), RoleEnum.READ_ONLY.getKey()))
        );
        archFrames.forEach(archFrame -> {
            List<ArchTableHead> archTableHeads = archTableHeadMapper.selectList(
                    new LambdaQueryWrapper<ArchTableHead>()
                            .eq(ArchTableHead::getFrameId, archFrame.getId())
            );
            archFrame.setTemplates(archTableHeads);
        });
        return Result.OK(archFrames);
    }

    @Transactional
    @Override
    public void lendToUser(ArchLendRecord archLendRecord) {
        String tableName = CommonUtils.getTableNameById(archLendRecord.getTableId());
        List<String> datas = archLendRecord.getDatas();
        updateStatus(tableName, datas, TemplateDataStatusConstant.LEND);
        archLendRecord.setBrowsingTime(new Date());
        HashSet<String> set = new HashSet<>();
        for (int i = 0; i < datas.size(); i++) {
            archLendRecord.setId(null);
            BaseTemplateData data = templateMapper.getBaseInfo(tableName, datas.get(i));
            archLendRecord.setDataIds(datas.get(i));
            archLendRecord.setName(data.getName());
            archLendRecord.setSn(data.getSn());
            archLendRecordMapper.insert(archLendRecord);
            // 开架
            set.add(data.getSn());
//            open(archLendRecord.getTableId(), i + 1, data);
        }
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + String.join(",", set));
    }

    /**
     * 开架
     *
     * @param tableId 表id
     * @param index   索引
     * @param data    数据
     */
    private void open(Integer tableId, int index, BaseTemplateData data) {
        ArchFrame frame = frameService.getById(data.getPosition());
        if (Objects.nonNull(frame)) {
            open(index, frame.getValue(), data.getName(), data.getSn(), data.getId(), tableId);
        }
    }

    @Override
    public void open(int index, ArchFrame frame, String name, String sn) {
        log.info("开架{}",frame.getValueNumber());
        PositionAllNode positionAllNode = new PositionAllNode(frame.getValueNumber());
        Long count = frameDataService.countByFrameIds(Collections.singletonList(frame.getId()));
        //左侧的话就传从1开始的，右侧的话就穿从（128+1）开始的
        int num = frame.getPosition().equals(PositionEnum.LEFT_SIDE.getKey()) ? 0:128;
        String value = frame.getValue();
        LayerNode layerNode = frameService.getLayerNodeByIdAndType(frame.getParentId(), FrameEnum.COLUMN.getKey().intValue(),frame.getPosition());

        long countNum = num + positionAllNode.getSection();
        //TODO 2021-05-29 客户返回不对，不需要节的反转了
//        if (frame.getPosition().equals(PositionEnum.LEFT_SIDE.getKey())){
            //左测节号 = 测总节数 -（当前节号 - 1）
//            countNum =(int) (layerNode.getSections() - (countNum - 1));
//        }
        frame = frameService.getById(frame.getParentId());

        if (frame.getInsideColumnNumber() == 0 && FixedColumnEnum.SHARE.getType().equals(frame.getFixedColumn())){
            //取最小的区
            ArchFrame area = frameService.getById(frame.getParentId());
            area = frameService.getByParentIdOrderByInsideColumnNumber(area.getParentId());
            positionAllNode.setArea(area.getNameNumber().longValue());
        }
        ArchInfoOpenEntity entity = ArchInfoOpenEntity.builder()
                .index(index)
                .rowId(frame.getNameNumber())
                .sectionId(countNum)
                .sectionCount(layerNode.getSections())
                .layerId(positionAllNode.getLayer())
                .layerCount(layerNode.getLayers())
                .filePosition(value)
                .fileIndex(sn)
                .fileData(name)
                .totalCount(count)
                .build();
        // ParamDto paramDto = CmdEnum._0x64.toParamDto(1)
        //         .addParam("rowId", 0)
        //         .addParam("sectionId", 1)
        //         .addParam("layerId", 1)
        //         .addParam("sectionCount", 2)
        //         .addParam("layerCount", 5)
        //         .addParam("index", 1)
        //         .addParam("totalCount", 1)
        //         .addParam("fileIndex", "20230530")
        //         .addParam("filePosition", "1区1列右两节2层")
        //         .addParam("fileData", "文书档案");
        thirtyUtil.asynExecute(CmdEnum._0x64.toParamDto(positionAllNode.getArea().intValue()).addParam(entity));
    }

    @Override
    public Long countByTableNamesAndPositionAndStatus(List<String> tableNames, Integer position, int status) {
        if (CollectionUtils.isEmpty(tableNames)){
            return 0L;
        }
        return templateMapper.countByTableNamesAndPositionAndStatus(tableNames,position,status);
    }


    @Override
    public void open(int index, String position, String name, String sn, Integer id, Integer tableId) {
        ArchFrameData frameData = frameDataService.getOne(
                new LambdaQueryWrapper<ArchFrameData>()
                .eq(ArchFrameData::getTableId, tableId)
                .eq(ArchFrameData::getDataId, id).last("limit 1")
        );
        ArchFrame frame = frameService.getById(frameData.getFrameId());
        open(index,frame,name,sn);
    }

    @Override
    public List<ArchiveBoxsVo> listArchiveBoxs(Integer parentId, List<Integer> ids, List<String> leftRows, List<String> rightRows, List<String> tableNames) {
        if (CollectionUtils.isEmpty(ids) || CollectionUtils.isEmpty(tableNames)) {
            return new ArrayList<>();
        }
        List<ArchiveBoxsVo> list = templateMapper.listArchiveBoxs(ids, tableNames);
        list.forEach(ArchiveBoxsVo::fillTemplateField);
        // 查询左侧数据 查询右侧数据
        List<String> leftLayers = archFrameService.getLayersByParentIdAndPosition(parentId, PositionEnum.LEFT_SIDE.getKey());
        List<String> rightLayers = archFrameService.getLayersByParentIdAndPosition(parentId, PositionEnum.RIGHT_SIDE.getKey());

        list.parallelStream().forEach(i -> {
            if (PositionEnum.LEFT_SIDE.getKey().equals(i.getDirection())) {
                i.setRow(leftRows.indexOf(i.getName()) + 1);
                i.setLayer(leftLayers.indexOf(i.getRemark()) + 1);
            } else {
                i.setRow(rightRows.indexOf(i.getName()) + 1);
                i.setLayer(rightLayers.indexOf(i.getRemark()) + 1);
            }
        });
        return list;
    }

    @Override
    public List<TemplateDto> listByTableNamesAndPosition(List<String> tableNames, Integer position, int f5Type, int limit) {
        return templateMapper.listByTableNamesAndPosition(tableNames, position, f5Type, limit);
    }

    @Override
    public List<Map<String, Object>> listByTableNamesAndSnAndName(List<String> tables, String name, String sn) {
        return templateMapper.listByTableNamesAndSnAndName(tables, name, sn);
    }


    @Override
    public List<UnifyQueryVo> listUnifyQueryVo(List<String> tables, String name, String sn) {
        if (CollectionUtils.isEmpty(tables)){
            return null;
        }
        return templateMapper.listUnifyQueryVo(tables, name, sn);
    }

    /**
     * 生成模板
     *
     * @param tableHead
     */
    private void generateTemplate(ArchTableHead tableHead) {
        TemplateHeadersEnums templateHeadersEnums = TemplateHeadersEnums.TYPE_ENUM_MAP.get(tableHead.getType().intValue());
        Map<String, String> headers = templateHeadersEnums.getHeaders();
        ArrayList<ArchTableField> list = Lists.newArrayList();
        for (Map.Entry<String, String> entry : headers.entrySet()) {
            ArchTableField field = ArchTableField.builder()
                    .tableId(tableHead.getId())
                    .title(entry.getKey())
                    .fieldName(entry.getValue())
                    .fieldType("varchar(255)")
                    .width(200)
                    .build();
            list.add(field);
        }
        generateTemplate(tableHead.getId(), list);
    }

    @Override
    public void exportData(Integer tableId, List<Integer> ids, HttpServletResponse response) throws IOException {
        ExcelWriter writer = ExcelUtil.getWriterWithSheet("1");
        String tableName = CommonUtils.getTableNameById(tableId);
        List<ArchTableField> tableFieldList = archTableFieldService.list(new LambdaQueryWrapper<ArchTableField>().eq(ArchTableField::getTableId, tableId));
//      title -> fieldName
        List<String> title = tableFieldList.stream().map(ArchTableField::getTitle).collect(Collectors.toList());
        List<String> fieldNames = tableFieldList.stream().map(ArchTableField::getFieldName).collect(Collectors.toList());
        List<Map<String, Object>> datas = templateMapper.listByIds(tableName, ids);
        datas.forEach(map -> {
            for (String key : map.keySet()) {
                if (key.toUpperCase().contains("TIME")) {
                    // 对DateTime进行格式化
                    if (map.get(key) instanceof LocalDateTime) {
                        map.put(key, DateUtil.formatLocalDateTime((LocalDateTime) map.get(key)));
                    } else {
                        map.put(key, map.get(key));
                    }
                }
            }
        });
        for (int y = 0; y <= datas.size(); y++) {
            for (int x = 0; x < title.size(); x++) {
                if (y == 0) {
                    writer.getOrCreateCell(x, y).setCellValue(title.get(x));
                } else {
                    Object o = datas.get(y - 1).get(fieldNames.get(x));
                    writer.getOrCreateCell(x, y).setCellValue(Objects.toString(o, ""));
                }
            }
        }
        response.setStatus(HttpServletResponse.SC_OK);
        response.setHeader(
                "Content-Disposition",
                String.format("attachment;filename=%s.xls", URLEncoder.encode("档案数据", StandardCharsets.UTF_8.name()))
        );
        response.setContentType(MediaType.APPLICATION_OCTET_STREAM_VALUE);
        writer.flush(response.getOutputStream());
    }

    @Transactional
    @Override
    public void destroyData(Integer tableId, List<Map<String, Object>> datas) {
        ArchTableHead archTableHead = archTableHeadMapper.selectByPrimaryKey(tableId);
        String frameName = archFrameMapper.selectById(archTableHead.getFrameId()).getName();
        ArchRecycle archRecycle = new ArchRecycle();
        archRecycle.setTableId(tableId);
        archRecycle.setFrameName(frameName);
        archRecycle.setTableId(tableId);
        HashSet<String> set = new HashSet<>();
        for (int i = 0; i < datas.size(); i++) {
            Map<String, Object> data = datas.get(i);
            archRecycle.setId(null);
            archRecycle.setDataId((Integer) Objects.requireNonNull(data.get("ID")));
            archRecycle.setSn((String) Objects.requireNonNull(data.get("SN")));
            archRecycle.setName((String) Objects.requireNonNull(data.get("NAME")));
            archRecycleMapper.insert(archRecycle);
            String tableName = CommonUtils.getTableNameById(tableId);
            templateMapper.updateDeletedStatus(tableName, data.get("ID"), 1);
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, archRecycle.getDataId().toString());
            set.add(baseInfo.getSn());
//            open(tableId, i + 1, baseInfo);
        }
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
    }

    @Transactional
    @Override
    public void recoverRecycleData(List<ArchRecycle> archRecycles) {
        Set<String> set = archRecycles.stream().map(item -> {
            String tableName = CommonUtils.getTableNameById(item.getTableId());
            archRecycleMapper.deleteByPrimaryKey(item.getId());
            templateMapper.updateDeletedStatus(tableName, item.getDataId(), 0);
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, item.getDataId().toString());
            return baseInfo.getSn();
        }).collect(Collectors.toSet());
        CommonConstant.SNS.addAll(set);
        redisTemplate.opsForSet().add(CommonConstant.ARCH_SNS, set.toArray());
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + set.stream().reduce((i, j) -> i + "," + j).orElse(""));
    }

    @Override
    public void completeDeleteData (List<ArchRecycle> archRecycles) {
        List<Integer> ids = archRecycles.stream().map(ArchRecycle::getId).collect(Collectors.toList());
        archRecycleMapper.deleteBatchIds(ids);
        List<String> sns = archRecycles.stream().map(ArchRecycle::getSn).collect(Collectors.toList());
        CommonConstant.SNS.removeAll(sns);
        redisTemplate.opsForSet().remove(CommonConstant.ARCH_SNS, sns.toArray());
        for (ArchRecycle archRecycle:archRecycles) {
            String tableName = CommonUtils.getTableNameById(archRecycle.getTableId());
            if (StringUtils.isNotBlank(tableName)){
                frameDataService.removeByTableIdAndDataId(archRecycle.getTableId(),archRecycle.getDataId());
                templateMapper.removeTemplateAndId(tableName,archRecycle.getDataId());
            }
        }
        SpringContextUtils.setRequestAttachLog("相关档案条码: " + archRecycles.stream().map(ArchRecycle::getSn).reduce((i, j) -> i + "," + j).orElse(""));
    }

    @Transactional
    @Override
    public void moveDataToFrame(Integer frameId, Integer tableId, String boxCode, String boxTitle, List<Map<String, Object>> datas) {
        String tableName = CommonUtils.getTableNameById(tableId);
        for (int i = 0; i < datas.size(); i++) {
            Map<String, Object> data = datas.get(i);
            Object id = data.get("ID");
            BaseTemplateData baseInfo = templateMapper.getBaseInfo(tableName, id.toString());
//            open(tableId, i + 1, baseInfo);
            archFrameDataService.update(new LambdaUpdateWrapper<ArchFrameData>()
                    .eq(ArchFrameData::getTableId, tableId)
                    .eq(ArchFrameData::getDataId, Objects.requireNonNull(id))
                    .set(ArchFrameData::getBoxCode, boxCode)
                    .set(ArchFrameData::getFrameId, frameId));
//            templateMapper.changePosition(tableName, data.get("id"), archFrame.getValue());
            data.put("POSITION", frameId);
            data.put("BOX_CODE", boxCode);
            data.put("BOX_TITLE", boxTitle);
            data.remove("ID");
            data.remove("STATUS");
            templateMapper.editData(tableName, id, data);
        }
        ArchFrame frame = frameService.getById(frameId);
        SpringContextUtils.setRequestAttachLog(frame.getValue());
    }

    @Override
    public Map<String, Object> statisticData() {
        // 列数
        Long columns = archFrameMapper.selectCount(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getType, FrameEnum.COLUMN.getKey()));
        // 总容量
        Long capacity = archFrameMapper.sumCapacity();
        // 档案数
        int num = CommonConstant.SNS.size();
        // 出库量
        Long lendNum = archLendRecordMapper.selectCount(new LambdaQueryWrapper<ArchLendRecord>().isNull(ArchLendRecord::getReturnTime));
        // 待上架
        long waitNum = countByTableNamesAndPositionsAndStatus(listTableNameByFrameId(null),null, TemplateStatusEnum.TO_BE_LISTED.getKey());
        // 在库量
        long libNum = num - lendNum -waitNum;
        HashMap<String, Object> res = new HashMap<>(6);
        res.put("columns", columns);
        res.put("capacity", capacity);
        res.put("num", num);
        res.put("libNum", libNum);
        res.put("lendNum", lendNum);
        res.put("waitNum", waitNum);
        return res;
    }

    @Override
    public Page<LendNotReturnMsg> listLendNotReturnMsg(Page<ArchLendRecord> page, String lendName, String lendNum, String lendId, String name, String sn) {
        Page<LendNotReturnMsg> res = new Page<>();
        List<Integer> browserIds = null;
        List<ArchBrowser> browsers = archBrowserService.list(new LambdaQueryWrapper<ArchBrowser>()
                .like(StringUtils.isNotBlank(lendNum), ArchBrowser::getNum, lendNum)
                .like(StringUtils.isNotBlank(lendName), ArchBrowser::getName, lendName)
                .like(StringUtils.isNotBlank(lendId), ArchBrowser::getCardId, lendId)
                .select(ArchBrowser::getId));
        if (!browsers.isEmpty()) {
            browserIds = browsers.stream().map(ArchBrowser::getId).collect(Collectors.toList());
        }
        Page<ArchLendRecord> lendRecordPage = archLendRecordMapper.selectPage(page, new LambdaQueryWrapper<ArchLendRecord>()
                .like(StringUtils.isNotBlank(name), ArchLendRecord::getName, name)
                .like(StringUtils.isNotBlank(sn), ArchLendRecord::getSn, sn)
                .in(Objects.nonNull(browserIds), ArchLendRecord::getBrowserId, browserIds)
                .and(query -> {
                    query.eq(ArchLendRecord::getStatus, LendStatusConstant.LEND).or().eq(ArchLendRecord::getStatus, LendStatusConstant.TIMEOUT);
                }));
        res.setPages(lendRecordPage.getPages());
        res.setTotal(lendRecordPage.getTotal());
        if (!lendRecordPage.getRecords().isEmpty()) {
            List<LendNotReturnMsg> list = lendRecordPage.getRecords().stream().map(ArchLendRecord::toLendNotReturnMsg).collect(Collectors.toList());
            res.setRecords(list);
        }
        return res;
    }

    @Override
    public Map<String, Integer> statisticLendMsg(String tableName) {
        Integer libLendNum = templateMapper.statisticLendNum(tableName);
        Integer sumLendNum = archLendRecordMapper.selectCount(new LambdaQueryWrapper<ArchLendRecord>().isNull(ArchLendRecord::getReturnTime)).intValue();
        return new HashMap<String, Integer>(2) {{
            put("libLendNum", libLendNum);
            put("sumLendNum", sumLendNum);
        }};
    }

    @Transactional(rollbackFor = RuntimeException.class)
    @Override
    public Boolean saveToFrame(Integer frameId, Integer tableId, List<Map<String, Object>> datas) {
        String tableName = CommonUtils.getTableNameById(tableId);
        Integer boxCount = archFrameDataMapper.boxCount(frameId);
        ArchFrame frame = archFrameMapper.selectOne(new LambdaQueryWrapper<ArchFrame>().eq(ArchFrame::getId, frameId));
        Set<Object> boxCodes = datas.stream().map(data -> data.get("boxCode")).collect(Collectors.toSet());
        if (Objects.nonNull(frame.getNum()) && frame.getNum() >= boxCount + boxCodes.size()) {
            // Integer areaId = archFrameMapper.selectByPrimaryKey(frame.getParentId()).getParentId();
            datas.forEach(data -> {
                ArchFrameData archFrameData = new ArchFrameData();
                archFrameData.setFrameId(frameId);
                archFrameData.setTableId(tableId);
                archFrameData.setDataId((Integer) data.get("ID"));
                archFrameData.setBoxCode((String) data.get("BOX_CODE"));
                archFrameDataMapper.insert(archFrameData);
                // data.put("area", areaId);
                data.put("POSITION", frameId);
                data.put("SAVE_FLAG", 1);
                Object id = data.get("ID");
                data.remove("ID");
                templateMapper.editData(tableName, id, data);
            });
            SpringContextUtils.setRequestAttachLog(frame.getValue());
            return true;
        }
        return false;
    }

    @Transactional
    @Override
    public void updateStatus(String tableName, List<String> ids, Integer status) {
        ids.forEach(id -> {
            templateMapper.updateStatus(tableName, id, status);
        });
    }

    @Override
    public List<String> listAllSns() {
        List<String> snsList = new ArrayList<>();
        //查所有模板
        List<String> tableNames = archTableHeadMapper.listTableNameByFrameId(null);
        for (String tableName:tableNames) {
            tableName = PinyinUtil.getPinyin(tableName, "_").toUpperCase();
            snsList.addAll(templateMapper.getAllSns(tableName));
        }
        return snsList;
    }


    @Data
    @NoArgsConstructor
    @AllArgsConstructor
    static class Field {
        /**
         * 字段名
         */
        private String name = StringUtils.EMPTY;
        /**
         * 字段属性
         */
        private String type = StringUtils.EMPTY;
    }

    @Override
    public List<String> listTableNameByFrameId(Integer frameId) {
        List<String> tableNames = archTableHeadMapper.listTableNameByFrameId(frameId);
        tableNames.replaceAll(tableName-> PinyinUtil.getPinyin(tableName, "_").toUpperCase());
        return tableNames;
    }

    @Override
    public Long countByTableNamesAndPositionsAndStatus(List<String> tabels, List<Integer> positions, Integer status) {
        if (CollectionUtils.isEmpty(tabels)){
            return 0L;
        }
        return templateMapper.countByTableNamesAndPositionsAndStatus(tabels,positions,status);
    }

    @Override
    public Boolean updateAllStatus(String tableName, Integer status) {
        return templateMapper.updateAllStatus(tableName,status);
    }

    @Override
    public Map<String, Object> getBySn(String tableName, String sn) {
        return templateMapper.getBySn(tableName,sn);
    }

    @Override
    public void updateStatusBySn(String tableName, Integer status, String sn) {
        templateMapper.updateStatusBySn(tableName,status,sn);
    }

    @Override
    public void removeTemplateAndSn(String tableName, String sn) {
        templateMapper.removeTemplateAndSn(tableName,sn);
    }

    @Override
    public void updateDeletedFlag(String tableName, String sn, Integer deleteFlag) {
        templateMapper.updateDeletedFlag(tableName,sn,deleteFlag);
    }

    @Override
    public void editDataById(String tableName, Map<String, Object> dataInfo) {
        Object id = dataInfo.get("ID");
        dataInfo.remove("ID");
        templateMapper.editData(tableName,id,dataInfo);
    }

    public void addFieldComments(String tableName,String fieldName,String fieldType,String comments){
        fieldType = chickDictToVarchar(fieldType);
        templateMapper.addFieldComments(tableName,fieldName,fieldType,comments);
    }

    /**
     * 校验dict格式转成Varchar
     * @param fieldType
     * @return
     */
    public String chickDictToVarchar(String fieldType){
        if (Objects.equals(fieldType, "dict")) {
            fieldType = "varchar(255)";
        }
        return fieldType;
    }
}
