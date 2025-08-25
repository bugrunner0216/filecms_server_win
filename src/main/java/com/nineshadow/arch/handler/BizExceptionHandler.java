package com.nineshadow.arch.handler;

import cn.dev33.satoken.exception.NotLoginException;
import com.nineshadow.arch.exception.AuthException;
import com.nineshadow.arch.utils.SpringContextUtils;
import com.nineshadow.arch.vo.Result;
import lombok.extern.slf4j.Slf4j;
import org.springframework.validation.FieldError;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

import javax.servlet.http.HttpServletResponse;
import java.util.List;

/**
 * 异常处理
 *
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/19
 */
@Slf4j
@RestControllerAdvice
public class BizExceptionHandler {

    @ExceptionHandler({AuthException.class})
    public Object handleAuthException(AuthException e) {
        SpringContextUtils.getHttpServletResponse().setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        log.error(e.getMessage(), e);
        return Result.error(e.getMessage());
    }

    @ExceptionHandler({NotLoginException.class})
    public Object handleNotLoginException(NotLoginException e) {
        SpringContextUtils.getHttpServletResponse().setStatus(HttpServletResponse.SC_UNAUTHORIZED);
        log.error(e.getMessage(), e);
        return Result.error("用户未登录");
    }

    @ExceptionHandler({RuntimeException.class})
    public Object handleRunTimeException(RuntimeException e) {
        SpringContextUtils.getHttpServletResponse().setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        log.error(e.getMessage(), e);
        return Result.error(e.getMessage());
    }

    @ExceptionHandler({MethodArgumentNotValidException.class})
    public Object handleMethodArgumentNotValidException(MethodArgumentNotValidException e) {
        List<FieldError> allErrors = e.getFieldErrors();
        StringBuilder sb = new StringBuilder();
        for (FieldError error : allErrors) {
            sb.append(error.getDefaultMessage()).append(" ");//.append(error.getField())
        }
        String s = sb.toString().intern();
        log.error(e.getMessage(), e);
        return Result.error(s);
    }

    @ExceptionHandler(Throwable.class)
    public Object handleException(Throwable throwable) {
        log.error(throwable.getMessage(), throwable);
        return Result.error("服务器异常");
    }
}
