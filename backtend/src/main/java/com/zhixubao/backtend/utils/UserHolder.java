package com.zhixubao.backtend.utils;


import org.springframework.stereotype.Component;

@Component
public class UserHolder {
    private static final ThreadLocal<Integer> userHolder = new ThreadLocal<>();
    public static void setUser(Integer user) {
        userHolder.set(user);
    }
    public static Integer    getUser() {
        return userHolder.get();
    }
    public static void removeUser() {
        userHolder.remove();
    }
}
