package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * AI 方案表 ai_plan。
 */
@Data
@TableName("ai_plan")
public class AiPlan {

    /** 方案记录ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 方案编号（接口 planId） */
    private String planNo;

    /** 归属用户 */
    private Long userId;

    /** 来源会话 */
    private Long conversationId;

    /** 关联活动 */
    private Long activityId;

    /** 场景：DAILY_PLAN / ACTIVITY_PLAN */
    private String scene;

    /** 状态：DRAFT / CONFIRMED / APPLIED / REJECTED / CANCELED */
    private String status;

    /** 方案完整内容（JSON） */
    private String payloadJson;

    /** 应用时间 */
    private LocalDateTime appliedAt;

    /** 拒绝原因 */
    private String rejectReason;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 更新时间 */
    private LocalDateTime updatedAt;
}
