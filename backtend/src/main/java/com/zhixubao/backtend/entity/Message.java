package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableField;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 收件箱消息表 message。
 */
@Data
@TableName("message")
public class Message {

    /** 消息ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 接收人 */
    private Long receiverId;

    /** 消息类型：INVITE / RESULT / CHANGE / CANCEL / REMIND / SYSTEM */
    private String msgType;

    /** 标题 */
    private String title;

    /** 正文 */
    private String content;

    /** 关联活动ID */
    private Long relatedActivityId;

    /** 关联事项ID */
    private Long relatedItemId;

    /** 是否已读 */
    @TableField("is_read")
    private Boolean isRead;

    /** 触发时间 */
    private LocalDateTime triggerTime;

    /** 幂等键 */
    private String idempotencyKey;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 逻辑删除时间 */
    private LocalDateTime deletedAt;
}
