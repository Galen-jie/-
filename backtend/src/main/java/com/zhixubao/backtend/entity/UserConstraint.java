package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;
import java.time.LocalTime;

/**
 * 用户约束 / 黑名单表 user_constraint。
 */
@Data
@TableName("user_constraint")
public class UserConstraint {

    /** 约束ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 用户ID */
    private Long userId;

    /** 类型：TIME_BLOCK / TYPE_BLOCK */
    private String type;

    /** 星期几（1-7） */
    private Integer weekday;

    /** 开始时间 */
    private LocalTime startTime;

    /** 结束时间 */
    private LocalTime endTime;

    /** 原因 */
    private String reason;

    /** 是否生效 */
    private Boolean active;

    /** 创建时间 */
    private LocalDateTime createdAt;
}
