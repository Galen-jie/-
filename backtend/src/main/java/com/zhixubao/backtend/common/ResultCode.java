package com.zhixubao.backtend.common;


import lombok.AllArgsConstructor;
import lombok.Getter;

@Getter
@AllArgsConstructor
public enum ResultCode {

    SUCCESS(0, "成功"),
    PARAM_VALIDATE_FAILED(400, "参数校验失败"),
    UNAUTHORIZED(401, "未登录或token失效"),
    FORBIDDEN(403, "无权限"),
    NOT_FOUND(404, "资源不存在"),
    CONFLICT(409, "资源冲突（重复邀请、账号已存在等）"),
    INTERNAL_ERROR(500, "服务内部错误"),
    LOGIN_FAILED(1001, "账号或密码错误"),
    ACCOUNT_DISABLED(1002, "账号已被禁用"),
    TIME_CONFLICT(2001, "事项时间冲突"),
    ACTIVITY_STATUS_NOT_ALLOWED(3001, "活动状态不允许该操作"),
    AI_CALL_FAILED(5001, "AI调用失败（模型不可用、超时等）");

    private final Integer code;
    private final String message;


}
