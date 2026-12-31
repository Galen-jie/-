package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 管理操作日志表 admin_operation_log。
 */
@Data
@TableName("admin_operation_log")
public class AdminOperationLog {

    /** 日志ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 管理员ID */
    private Long adminId;

    /** 操作 */
    private String operation;

    /** 目标类型 */
    private String targetType;

    /** 目标ID */
    private Long targetId;

    /** 详情 */
    private String detail;

    /** 创建时间 */
    private LocalDateTime createdAt;
}
