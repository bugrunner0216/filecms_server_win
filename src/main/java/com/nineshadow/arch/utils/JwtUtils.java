package com.nineshadow.arch.utils;

import com.auth0.jwt.JWT;
import com.auth0.jwt.JWTVerifier;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTDecodeException;
import com.auth0.jwt.interfaces.DecodedJWT;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.nineshadow.arch.constant.CommonConstant;
import com.nineshadow.arch.exception.AuthException;
import com.nineshadow.arch.vo.Result;
import org.apache.commons.lang.StringUtils;

import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Date;
import java.util.Objects;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/5
 */
public class JwtUtils {

    /**
     * Token有效期为1小时（Token在reids中缓存时间为两倍）
     */
    public static final long EXPIRE_TIME = 60 * 60 * 1000;

    /**
     * @param response
     * @param responseStatus
     * @param code
     * @param errorMsg
     */
    public static void responseError(ServletResponse response, Integer responseStatus, Integer code, String errorMsg) {
        HttpServletResponse httpServletResponse = (HttpServletResponse) response;
        httpServletResponse.setHeader("Content-type", "application/json;charset=UTF-8");
        Result jsonResult = new Result(code, errorMsg);
        OutputStream os = null;
        try {
            os = httpServletResponse.getOutputStream();
            httpServletResponse.setCharacterEncoding("UTF-8");
            httpServletResponse.setStatus(responseStatus);
            os.write(new ObjectMapper().writeValueAsString(jsonResult).getBytes("UTF-8"));
            os.flush();
            os.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    /**
     * 校验token是否正确
     *
     * @param token  密钥
     * @param secret 用户的密码
     * @return 是否正确
     */
    public static boolean verify(String token, String username, String secret) {
        try {
            // 根据密码生成JWT效验器
            Algorithm algorithm = Algorithm.HMAC256(secret);
            JWTVerifier verifier = JWT.require(algorithm).withClaim("username", username).build();
            // 效验TOKEN
            DecodedJWT jwt = verifier.verify(token);
            return true;
        } catch (Exception exception) {
            return false;
        }
    }

    /**
     * 获得token中的信息无需secret解密也能获得
     *
     * @return token中包含的用户名
     */
    public static String getUsername(String token) {
        try {
            DecodedJWT jwt = JWT.decode(token);
            return jwt.getClaim("username").asString();
        } catch (JWTDecodeException e) {
            throw new AuthException(CommonConstant.AUTH_FAIL_MSG);
        }
    }

    /**
     * 生成签名,60min后过期
     *
     * @param username 用户名
     * @param secret   用户的密码
     * @return 加密的token
     */
    public static String sign(String username, String secret) {
        Date date = new Date(System.currentTimeMillis() + EXPIRE_TIME);
        Algorithm algorithm = Algorithm.HMAC256(secret);
        // 附带username信息
        return JWT.create().withClaim("username", username).withExpiresAt(date).sign(algorithm);

    }

    /**
     * 根据request中的token获取用户账号
     *
     * @param request
     * @return
     * @throws AuthException
     */
    public static String getUserNameByToken(HttpServletRequest request) {
        String accessToken = request.getHeader("X-Access-Token");
        String username = getUsername(accessToken);
        if (StringUtils.isEmpty(username)) {
            throw new AuthException("未获取到用户");
        }
        return username;
    }

    /**
     * 生成token并存入redis
     *
     * @param redisUtil
     * @param userName
     * @param passWord
     * @return
     */
    public static String createToken(RedisUtils redisUtil, String userName, String passWord) {
        // 生成token
        String token = JwtUtils.sign(userName, passWord);
        redisUtil.set(CommonConstant.PREFIX_USER_TOKEN + token, token);
        redisUtil.expire(CommonConstant.PREFIX_USER_TOKEN + token, JwtUtils.EXPIRE_TIME * 2 / 1000);
        return token;
    }

    /**
     * 刷新token（保证用户在线操作不掉线）
     *
     * @param redisUtil
     * @param token
     * @param username
     * @param password
     * @return
     */
    public static boolean jwtTokenRefresh(RedisUtils redisUtil, String token, String username, String password) {
        Object cacheToken = redisUtil.get(CommonConstant.PREFIX_USER_TOKEN + token);
        if (Objects.nonNull(cacheToken) && StringUtils.isNotBlank(cacheToken.toString())) {
            // 校验token有效性
            if (!verify(cacheToken.toString(), username, password)) {
                String sign = sign(username, password);
                redisUtil.set(CommonConstant.PREFIX_USER_TOKEN + token, sign);
                redisUtil.expire(CommonConstant.PREFIX_USER_TOKEN + token, JwtUtils.EXPIRE_TIME * 2 / 1000);
            }
            return true;
        }
        return false;
    }

    public static void signOut(RedisUtils redisUtil, String token) {
        Object cacheToken = redisUtil.get(CommonConstant.PREFIX_USER_TOKEN + token);
        if (Objects.nonNull(cacheToken) && StringUtils.isNotBlank(cacheToken.toString())) {
            redisUtil.del(CommonConstant.PREFIX_USER_TOKEN + token);
        }
    }
}
