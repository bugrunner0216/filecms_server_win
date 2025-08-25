package com.nineshadow.arch.exception;

/**
 * @author KanLei
 * @email freefree.me@qq.com
 * @since 2022/7/22
 */
public class AuthException extends RuntimeException {
    static final long serialVersionUID = -70348745766939L;

    public AuthException() {
    }

    public AuthException(String message) {
        super(message);
//        this.printStackTrace();
    }
}
