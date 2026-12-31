package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.Version;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 协同活动表 activity。
 */
@Data
@TableName("activity")
public class Activity {

    /** 活动ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 发起者 */
    private Long creatorId;

    /** 活动名称 */
    private String title;

    /** 类型：MEAL / TRAVEL / OTHER */
    private String type;

    /** 活动描述 */
    private String description;

    /** 状态：DRAFT / INVITING / SCHEDULED / DONE / CANCELED */
    private String status;

    /** 候选区域 */
    private String candidateArea;

    /** 定案开始时间 */
    private LocalDateTime startTime;

    /** 定案结束时间 */
    private LocalDateTime endTime;

    /** 定案地点 */
    private String location;

    /** 定案时间 */
    private LocalDateTime settledAt;

    /** 乐观锁版本号 */
    @Version
    private Integer version;

    /** 创建时间 */
    private LocalDateTime createdAt;

    /** 更新时间 */
    private LocalDateTime updatedAt;

    /** 逻辑删除时间 */
    private LocalDateTime deletedAt;
}
