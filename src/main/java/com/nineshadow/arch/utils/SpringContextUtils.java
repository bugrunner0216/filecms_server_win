package com.nineshadow.arch.utils;

import org.springframework.beans.BeansException;
import org.springframework.context.ApplicationContext;
import org.springframework.context.ApplicationContextAware;
import org.springframework.context.ApplicationEvent;
import org.springframework.stereotype.Component;
import org.springframework.web.context.request.RequestContextHolder;
import org.springframework.web.context.request.ServletRequestAttributes;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.util.Optional;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/5
 */
@Component
public class SpringContextUtils implements ApplicationContextAware {

    /**
     * IOC容器上下文对象实例
     */
    private static ApplicationContext applicationContext;

    @Override
    public void setApplicationContext(ApplicationContext applicationContext) throws BeansException {
        SpringContextUtils.applicationContext = applicationContext;
    }

    /**
     * 获取applicationContext
     *
     * @return
     */
    public static ApplicationContext getApplicationContext() {
        return applicationContext;
    }

    /**
     * 获取HttpServletRequest
     */
    public static HttpServletRequest getHttpServletRequest() {
        return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getRequest();
    }

    /**
     * 获取HttpServletResponse
     */
    public static HttpServletResponse getHttpServletResponse() {
        return ((ServletRequestAttributes) RequestContextHolder.getRequestAttributes()).getResponse();
    }

    /**
     * 通过name获取 Bean.
     *
     * @param name
     * @return
     */
    public static Object getBean(String name) {
        return getApplicationContext().getBean(name);
    }

    /**
     * 通过class获取Bean.
     *
     * @param clazz
     * @param <T>
     * @return
     */
    public static <T> T getBean(Class<T> clazz) {
        return getApplicationContext().getBean(clazz);
    }

    /**
     * 通过name,以及Clazz返回指定的Bean
     *
     * @param name
     * @param clazz
     * @param <T>
     * @return
     */
    public static <T> T getBean(String name, Class<T> clazz) {
        return getApplicationContext().getBean(name, clazz);
    }

    /**
     * 获取用户id
     *
     * @return
     */
    public static Integer getUserId() {
        return (Integer) getHttpServletRequest().getAttribute("userId");
    }

    /**
     * 发布事件
     *
     * @param event
     */
    public static void publicEvent(ApplicationEvent event) {
        getApplicationContext().publishEvent(event);
    }

    /**
     * 给当前请求附加日志
     *
     * @param log
     */
    public static void setRequestAttachLog(String log) {
        getHttpServletRequest().setAttribute("attachLog",log);
    }

    /**
     * 获取当前请求附加日志
     *
     * @return
     */
    public static String getRequestAttachLog() {
        return Optional.ofNullable(getHttpServletRequest().getAttribute("attachLog")).orElse("").toString();
    }
}

