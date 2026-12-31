package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 活动成员表 activity_member。
 */
@Data
@TableName("activity_member")
public class ActivityMember {

    /** 成员记录ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 活动ID */
    private Long activityId;

    /** 用户ID */
    private Long userId;

    /** 角色：CREATOR / MEMBER */
    private String role;

    /** 成员状态：INVITED / ACCEPTED / DECLINED */
    private String memberStatus;

    /** 加入时间 */
    private LocalDateTime joinedAt;
}
