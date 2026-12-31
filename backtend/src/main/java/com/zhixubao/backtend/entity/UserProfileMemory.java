package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 用户画像记忆表 user_profile_memory。
 */
@Data
@TableName("user_profile_memory")
public class UserProfileMemory {

    /** 用户ID */
    @TableId(value = "user_id", type = IdType.INPUT)
    private Long userId;

    /** 偏好时间窗（JSON） */
    private String preferredTimeWindowsJson;

    /** 偏好活动类型（JSON） */
    private String preferredTypesJson;

    /** 硬约束（JSON） */
    private String hardConstraintsJson;

    /** 地点偏好 */
    private String locationPreference;

    /** 协同习惯（JSON） */
    private String collaborationJson;

    /** 规划反馈偏好（JSON） */
    private String planFeedbackJson;

    /** 更新时间 */
    private LocalDateTime updatedAt;
}
