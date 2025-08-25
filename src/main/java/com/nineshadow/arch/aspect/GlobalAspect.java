package com.nineshadow.arch.aspect;

import cn.dev33.satoken.stp.StpUtil;
import com.alibaba.fastjson.JSONObject;
import com.alibaba.fastjson.serializer.PropertyFilter;
import com.nineshadow.arch.annotation.Log;
import com.nineshadow.arch.entity.ArchLog;
import com.nineshadow.arch.entity.ArchUser;
import com.nineshadow.arch.service.IArchLogService;
import com.nineshadow.arch.service.IArchUserService;
import com.nineshadow.arch.utils.IpUtils;
import com.nineshadow.arch.utils.SpringContextUtils;
import lombok.extern.slf4j.Slf4j;
import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.aspectj.lang.annotation.Pointcut;
import org.aspectj.lang.reflect.MethodSignature;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.LocalVariableTableParameterNameDiscoverer;
import org.springframework.core.env.Environment;
import org.springframework.stereotype.Component;
import org.springframework.validation.BindingResult;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import java.lang.reflect.Method;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/13
 */
@Aspect
@Slf4j
@Component
public class GlobalAspect {

    @Autowired
    private Environment environment;
    @Autowired
    private IArchLogService logService;
    @Autowired
    private IArchUserService userService;

    @Pointcut("execution(* com..controller.*.*(..))")
    public void pointCut() {
    }

    @Around("pointCut()")
    public Object around(ProceedingJoinPoint pjp) throws Throwable {
//        SpringContextUtils.getHttpServletRequest().setAttribute("userId", 1);
        MethodSignature signature = (MethodSignature) pjp.getSignature();
        Method method = signature.getMethod();
        String className = pjp.getTarget().getClass().getName();
        String methodName = signature.getName();
        //请求方法
        String requestMethod = className.substring(className.lastIndexOf(".") + 1) + "." + methodName;
        String requestParams = getRequestParams(SpringContextUtils.getHttpServletRequest(), pjp);
        long begin = System.currentTimeMillis();
        Object res = pjp.proceed();
        if (method.isAnnotationPresent(Log.class)) {
            Log annotation = method.getAnnotation(Log.class);
            String value = annotation.value();// 操作事件
            int uid = StpUtil.getLoginIdAsInt();// 用户id
            ArchUser user = userService.getById(uid);
            ArchLog archLog = new ArchLog();
            archLog.setUserId(uid);
            archLog.setNumber(user.getNumber());
            archLog.setContent(value);
            archLog.setPostionChange(SpringContextUtils.getRequestAttachLog());
            try {
                logService.save(archLog);
            }catch (Exception e){
                log.error("保存操作记录失败",e);
            }
        }
        long end = System.currentTimeMillis();
//        String url = SpringContextUtils.getHttpServletRequest().getRequestURL().toString();
        /*
        IP:{} URL:{} ->
        *
        IpUtils.getIpAddr(SpringContextUtils.getHttpServletRequest()),
        url,
        * */
        log.info("调用方法:{} 参数:{} 执行时长:{}ms",
                requestMethod,
                requestParams.substring(0, Integer.min(2000, requestParams.length())),
                end - begin);
        return res;
    }

    /**
     * @param request:   request
     * @param joinPoint: joinPoint
     */
    private String getRequestParams(HttpServletRequest request, JoinPoint joinPoint) {
        String httpMethod = request.getMethod();
        String params = "";
        if ("POST".equals(httpMethod) || "PUT".equals(httpMethod) || "PATCH".equals(httpMethod)) {
            Object[] paramsArray = joinPoint.getArgs();
            // java.lang.IllegalStateException: It is illegal to call this method if the current request is not in asynchronous mode (i.e. isAsyncStarted() returns false)
            //  https://my.oschina.net/mengzhang6/blog/2395893
            Object[] arguments = new Object[paramsArray.length];
            for (int i = 0; i < paramsArray.length; i++) {
                if (paramsArray[i] instanceof BindingResult || paramsArray[i] instanceof ServletRequest || paramsArray[i] instanceof ServletResponse || paramsArray[i] instanceof MultipartFile) {
                    //ServletRequest不能序列化，从入参里排除，否则报异常：java.lang.IllegalStateException: It is illegal to call this method if the current request is not in asynchronous mode (i.e. isAsyncStarted() returns false)
                    //ServletResponse不能序列化 从入参里排除，否则报异常：java.lang.IllegalStateException: getOutputStream() has already been called for this response
                    continue;
                }
                arguments[i] = paramsArray[i];
            }
            PropertyFilter proFilter = (o, name, value) -> {
                return value == null || value.toString().length() <= 500;
            };
            params = JSONObject.toJSONString(arguments, proFilter);
        } else {
            MethodSignature signature = (MethodSignature) joinPoint.getSignature();
            Method method = signature.getMethod();
            // 请求的方法参数值
            Object[] args = joinPoint.getArgs();
            // 请求的方法参数名称
            LocalVariableTableParameterNameDiscoverer u = new LocalVariableTableParameterNameDiscoverer();
            String[] paramNames = u.getParameterNames(method);
            if (args != null && paramNames != null) {
                for (int i = 0; i < args.length; i++) {
                    params += paramNames[i] + ": " + args[i] + ",";
                }
            }
        }
        return params;
    }
}
