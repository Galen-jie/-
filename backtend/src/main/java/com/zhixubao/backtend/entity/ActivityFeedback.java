package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 活动反馈表 activity_feedback。
 */
@Data
@TableName("activity_feedback")
public class ActivityFeedback {

    /** 反馈ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 活动ID */
    private Long activityId;

    /** 用户ID */
    private Long userId;

    /** 选择：ACCEPT / DECLINE */
    private String decision;

    /** 空闲时段 JSON 数组 */
    private String slotsJson;

    /** 附加要求 */
    private String requirement;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 更新时间 */
    private LocalDateTime updatedAt;
}
