package com.nineshadow.arch.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.nineshadow.arch.entity.ArchBrowser;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletResponse;

/**
 * *@Class:  IArchBrowserService
 * *@author: xkn
 * *@create: 2022-07-18 10:07
 **/
public interface IArchBrowserService extends IService<ArchBrowser> {
    /**
     * 根据卡号获取用户信息
     *
     * @param num 卡号
     * @return
     */
    ArchBrowser getByNum(String num);

    void importData(MultipartFile multipartFile, HttpServletResponse response) throws Exception;
}
