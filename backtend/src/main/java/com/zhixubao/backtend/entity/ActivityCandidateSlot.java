package com.zhixubao.backtend.entity;

import com.baomidou.mybatisplus.annotation.IdType;
import com.baomidou.mybatisplus.annotation.TableId;
import com.baomidou.mybatisplus.annotation.TableName;
import lombok.Data;

import java.time.LocalDate;
import java.time.LocalTime;

/**
 * 活动候选时段表 activity_candidate_slot。
 */
@Data
@TableName("activity_candidate_slot")
public class ActivityCandidateSlot {

    /** 候选时段ID */
    @TableId(type = IdType.AUTO)
    private Long id;

    /** 活动ID */
    private Long activityId;

    /** 日期 */
    private LocalDate slotDate;

    /** 开始时间 */
    private LocalTime startTime;

    /** 结束时间 */
    private LocalTime endTime;
}
