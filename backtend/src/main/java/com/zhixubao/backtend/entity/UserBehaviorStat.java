package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 用户行为统计表 user_behavior_stat。
 */
@Data
@TableName("user_behavior_stat")
public class UserBehaviorStat {

    /** 用户ID */
    @TableId(value = "user_id", type = IdType.INPUT)
    private Long userId;

    /** 事项完成特征（JSON） */
    private String itemCompletionJson;

    /** 协同历史统计（JSON） */
    private String collaborationStatJson;

    /** 方案评价记录（JSON） */
    private String planEvaluationJson;

    /** 高频场景模板（JSON） */
    private String sceneTemplatesJson;

    /** 更新时间 */
    private LocalDateTime updatedAt;
}
