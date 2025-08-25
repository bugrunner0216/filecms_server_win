package com.nineshadow.arch.service.impl;

import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.nineshadow.arch.entity.ArchBrowser;
import com.nineshadow.arch.mapper.ArchBrowserMapper;
import com.nineshadow.arch.service.IArchBrowserService;
import com.nineshadow.arch.utils.CommonUtils;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang.StringUtils;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.Assert;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Objects;

/**
 * *@Class:  ArchBrowserServiceImpl
 * *@author: xkn
 * *@create: 2022-07-18 10:08
 **/
@Slf4j
@Service
public class ArchBrowserServiceImpl extends ServiceImpl<ArchBrowserMapper, ArchBrowser> implements IArchBrowserService {

    @Override
    public ArchBrowser getByNum(String num) {
        return baseMapper.getByNum(num);
    }

    @Override
    @Transactional
    public void importData(MultipartFile multipartFile, HttpServletResponse response) throws Exception {
        String filename = multipartFile.getOriginalFilename();
        Assert.isTrue(Objects.nonNull(filename), "文件名不存在");
        if (filename.contains("xls") || filename.contains("xlsx") || filename.contains("xml") || filename.contains("txt")) {
            List<ArchBrowser> list = null;
            if (filename.contains("xls") || filename.contains("xlsx")) {
                list = importExcel(multipartFile, response);
            } else if (filename.contains("xml")) {
                list = importXml(multipartFile, response);
            } else if (filename.contains("txt")) {
                list = importTxt(multipartFile, response);
            }
//            saveBatch(list);
            list.stream().forEach(i->{
                save(i);
            });
        }
    }

    /**
     * 文本形式上传
     *
     * @param file
     * @param response
     * @return
     * @throws Exception
     */
    private List<ArchBrowser> importTxt(MultipartFile file, HttpServletResponse response) throws Exception {
        List<ArchBrowser> list = new ArrayList<>();
        List<Map<String, Object>> mapList = CommonUtils.txtToMap(file);
        String num;
        for (Map<String, Object> read : mapList) {
            num = String.valueOf(read.get("卡号"));
            if (StringUtils.isBlank(num) || Objects.nonNull(baseMapper.getByNum(num))) {
                continue;
            }
            list.add(new ArchBrowser(
                    num,
                    String.valueOf(read.get("姓名")),
                    String.valueOf(read.get("身份证")),
                    String.valueOf(read.get("电话"))
            ));
        }
        return list;
    }

    /**
     * xml导入
     *
     * @param file
     * @param response
     */
    private List<ArchBrowser> importXml(MultipartFile file, HttpServletResponse response) throws Exception {
        List<ArchBrowser> list = new ArrayList<>();
        Map<String, Object> map = CommonUtils.xmlToMap(file);//XmlUtil.xmlToBean(.item(0),Map.class)
        if (Objects.isNull(map)) {
            return list;
        }
        Object tables = map.get("tables");
        if (Objects.isNull(tables)) {
            return list;
        }
        List<Map<String, String>> mapList = (List<Map<String, String>>) tables;
        String num;
        for (Map<String, String> obj : mapList) {
            num = obj.get("卡号");
            if (StringUtils.isBlank(num) || Objects.nonNull(baseMapper.getByNum(num))) {
                continue;
            }
            list.add(new ArchBrowser(
                    num,
                    obj.get("姓名"),
                    obj.get("身份证"),
                    obj.get("电话")
            ));
        }
        return list;
    }

    /**
     * excel导入
     *
     * @param file
     * @param response
     */
    private List<ArchBrowser> importExcel(MultipartFile file, HttpServletResponse response) throws Exception {
        List<Map<String, Object>> readAll = CommonUtils.excelToMap(file);
        List<ArchBrowser> list = new ArrayList<>();
        String num;
        for (Map<String, Object> read : readAll) {
            num = String.valueOf(read.get("卡号"));
            if (StringUtils.isBlank(num) || Objects.nonNull(baseMapper.getByNum(num))) {
                continue;
            }
            list.add(new ArchBrowser(
                    num,
                    String.valueOf(read.get("姓名")),
                    String.valueOf(read.get("身份证")),
                    String.valueOf(read.get("电话"))
            ));
        }
        return list;
    }
}
