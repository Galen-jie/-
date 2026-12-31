package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import com.baomidou.mybatisplus.annotation.Version;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 事项表 item（待办 / 日程）。
 */
@Data
@TableName("item")
public class Item {

    /** 事项ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 归属用户 */
    private Long userId;

    /** 标题 */
    private String title;

    /** 类型：TODO / EVENT */
    private String itemType;

    /** 状态：PENDING / IN_PROGRESS / DONE / TENTATIVE / CONFIRMED / CANCELED */
    private String status;

    /** 日程开始时间 */
    private LocalDateTime startTime;

    /** 日程结束时间 */
    private LocalDateTime endTime;

    /** 待办截止时间 */
    private LocalDateTime deadline;

    /** 优先级：LOW / MEDIUM / HIGH */
    private String priority;

    /** 备注 */
    private String remark;

    /** 提前提醒分钟数，0 表示不提醒 */
    private Integer remindOffset;

    /** 地点 */
    private String location;

    /** 来源：MANUAL / AI / ACTIVITY / IMPORT */
    private String source;

    /** 来源活动ID */
    private Long activityId;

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
