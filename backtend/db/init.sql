-- ============================================================
-- 智序宝 数据库初始化脚本
-- 适用：MySQL 8.0+
-- 执行：mysql -u root -p < backtend/db/init.sql
--
-- 说明：
--   1) 只创建数据库与表，不删除已有数据；可重复执行（IF NOT EXISTS）。
--   2) 初始管理员：admin / Admin@123456（BCrypt cost=10），首次登录后请修改。
--   3) 如需重置开发库，请先手动执行 DROP DATABASE zhixubao; 再运行本脚本。
-- ============================================================

SET NAMES utf8mb4;

CREATE DATABASE IF NOT EXISTS zhixubao
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_0900_ai_ci;

USE zhixubao;

-- ------------------------------------------------------------
-- 1. 用户表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS sys_user (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '用户ID',
  account VARCHAR(20) NOT NULL COMMENT '账号',
  phone VARCHAR(11) NOT NULL COMMENT '手机号',
  password_hash VARCHAR(100) NOT NULL COMMENT 'BCrypt 密码哈希',
  nickname VARCHAR(50) NOT NULL COMMENT '昵称',
  avatar VARCHAR(255) DEFAULT NULL COMMENT '头像URL',
  role VARCHAR(10) NOT NULL DEFAULT 'USER' COMMENT 'USER / ADMIN',
  status VARCHAR(10) NOT NULL DEFAULT 'NORMAL' COMMENT 'NORMAL / DISABLED',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_account (account),
  UNIQUE KEY uk_phone (phone),
  KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户';

-- ------------------------------------------------------------
-- 2. 事项表（待办 / 日程）
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS item (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '事项ID',
  user_id BIGINT NOT NULL COMMENT '归属用户',
  title VARCHAR(100) NOT NULL COMMENT '标题',
  item_type VARCHAR(10) NOT NULL DEFAULT 'TODO' COMMENT 'TODO / EVENT',
  status VARCHAR(20) NOT NULL DEFAULT 'PENDING' COMMENT 'PENDING / IN_PROGRESS / DONE / TENTATIVE / CONFIRMED / CANCELED',
  start_time DATETIME DEFAULT NULL COMMENT '日程开始时间',
  end_time DATETIME DEFAULT NULL COMMENT '日程结束时间',
  deadline DATETIME DEFAULT NULL COMMENT '待办截止时间',
  priority VARCHAR(10) NOT NULL DEFAULT 'MEDIUM' COMMENT 'LOW / MEDIUM / HIGH',
  remark VARCHAR(500) DEFAULT NULL COMMENT '备注',
  remind_offset INT NOT NULL DEFAULT 30 COMMENT '提前提醒分钟数，0 表示不提醒',
  location VARCHAR(200) DEFAULT NULL COMMENT '地点',
  source VARCHAR(20) NOT NULL DEFAULT 'MANUAL' COMMENT 'MANUAL / AI / ACTIVITY / IMPORT',
  activity_id BIGINT DEFAULT NULL COMMENT '来源活动ID',
  version INT NOT NULL DEFAULT 0 COMMENT '乐观锁',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  deleted_at DATETIME DEFAULT NULL COMMENT '逻辑删除时间',
  KEY idx_user_start (user_id, start_time),
  KEY idx_user_deadline (user_id, deadline),
  KEY idx_user_status (user_id, status),
  KEY idx_activity (activity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='事项（待办/日程）';

-- ------------------------------------------------------------
-- 3. 协同活动表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '活动ID',
  creator_id BIGINT NOT NULL COMMENT '发起者',
  title VARCHAR(100) NOT NULL COMMENT '活动名称',
  type VARCHAR(10) NOT NULL COMMENT 'MEAL / TRAVEL / OTHER',
  description VARCHAR(1000) DEFAULT NULL COMMENT '活动描述',
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT' COMMENT 'DRAFT / INVITING / SCHEDULED / DONE / CANCELED',
  candidate_area VARCHAR(200) DEFAULT NULL COMMENT '候选区域',
  start_time DATETIME DEFAULT NULL COMMENT '定案开始时间',
  end_time DATETIME DEFAULT NULL COMMENT '定案结束时间',
  location VARCHAR(200) DEFAULT NULL COMMENT '定案地点',
  settled_at DATETIME DEFAULT NULL COMMENT '定案时间',
  version INT NOT NULL DEFAULT 0 COMMENT '乐观锁',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  deleted_at DATETIME DEFAULT NULL COMMENT '逻辑删除时间',
  KEY idx_creator (creator_id),
  KEY idx_status (status),
  KEY idx_type (type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='协同活动';

-- ------------------------------------------------------------
-- 4. 活动候选时段表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity_candidate_slot (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '候选时段ID',
  activity_id BIGINT NOT NULL COMMENT '活动ID',
  slot_date DATE NOT NULL COMMENT '日期',
  start_time TIME NOT NULL COMMENT '开始时间',
  end_time TIME NOT NULL COMMENT '结束时间',
  KEY idx_activity (activity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='活动候选时段';

-- ------------------------------------------------------------
-- 5. 活动成员表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity_member (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '成员记录ID',
  activity_id BIGINT NOT NULL COMMENT '活动ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  role VARCHAR(10) NOT NULL DEFAULT 'MEMBER' COMMENT 'CREATOR / MEMBER',
  member_status VARCHAR(10) NOT NULL DEFAULT 'INVITED' COMMENT 'INVITED / ACCEPTED / DECLINED',
  joined_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '加入时间',
  UNIQUE KEY uk_activity_user (activity_id, user_id),
  KEY idx_user (user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='活动成员';

-- ------------------------------------------------------------
-- 6. 活动反馈表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS activity_feedback (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '反馈ID',
  activity_id BIGINT NOT NULL COMMENT '活动ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  decision VARCHAR(10) NOT NULL COMMENT 'ACCEPT / DECLINE',
  slots_json JSON NOT NULL COMMENT '空闲时段 JSON 数组',
  requirement VARCHAR(500) DEFAULT NULL COMMENT '附加要求',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_activity_user (activity_id, user_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='活动反馈';

-- ------------------------------------------------------------
-- 7. 收件箱消息表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS message (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '消息ID',
  receiver_id BIGINT NOT NULL COMMENT '接收人',
  msg_type VARCHAR(10) NOT NULL COMMENT 'INVITE / RESULT / CHANGE / CANCEL / REMIND / SYSTEM',
  title VARCHAR(150) NOT NULL COMMENT '标题',
  content VARCHAR(1000) NOT NULL COMMENT '正文',
  related_activity_id BIGINT DEFAULT NULL COMMENT '关联活动ID',
  related_item_id BIGINT DEFAULT NULL COMMENT '关联事项ID',
  is_read TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否已读',
  trigger_time DATETIME NOT NULL COMMENT '触发时间',
  idempotency_key VARCHAR(128) NOT NULL COMMENT '幂等键',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted_at DATETIME DEFAULT NULL COMMENT '逻辑删除时间',
  UNIQUE KEY uk_idempotency (idempotency_key),
  KEY idx_receiver_read (receiver_id, is_read),
  KEY idx_receiver_created (receiver_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='收件箱消息';

-- ------------------------------------------------------------
-- 8. 会话表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS conversation (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '会话ID',
  user_id BIGINT NOT NULL COMMENT '归属用户',
  title VARCHAR(100) NOT NULL COMMENT '会话标题',
  scene VARCHAR(20) NOT NULL DEFAULT 'CHAT' COMMENT '会话元数据',
  last_message VARCHAR(500) DEFAULT NULL COMMENT '最后一条消息',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  deleted_at DATETIME DEFAULT NULL COMMENT '逻辑删除时间',
  KEY idx_user_updated (user_id, updated_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 会话';

-- ------------------------------------------------------------
-- 9. 会话消息表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS conversation_message (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '消息ID',
  conversation_id BIGINT NOT NULL COMMENT '会话ID',
  role VARCHAR(10) NOT NULL COMMENT 'USER / ASSISTANT / SYSTEM',
  content TEXT NOT NULL COMMENT '消息内容',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  deleted_at DATETIME DEFAULT NULL COMMENT '逻辑删除时间',
  KEY idx_conversation_created (conversation_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='会话消息';

-- ------------------------------------------------------------
-- 10. AI 方案表
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS ai_plan (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '方案记录ID',
  plan_no VARCHAR(40) NOT NULL COMMENT '方案编号（接口 planId）',
  user_id BIGINT NOT NULL COMMENT '归属用户',
  conversation_id BIGINT DEFAULT NULL COMMENT '来源会话',
  activity_id BIGINT DEFAULT NULL COMMENT '关联活动',
  scene VARCHAR(20) NOT NULL COMMENT 'DAILY_PLAN / ACTIVITY_PLAN',
  status VARCHAR(20) NOT NULL DEFAULT 'DRAFT' COMMENT 'DRAFT / CONFIRMED / APPLIED / REJECTED / CANCELED',
  payload_json JSON NOT NULL COMMENT '方案完整内容',
  applied_at DATETIME DEFAULT NULL COMMENT '应用时间',
  reject_reason VARCHAR(500) DEFAULT NULL COMMENT '拒绝原因',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  UNIQUE KEY uk_plan_no (plan_no),
  KEY idx_user_status (user_id, status),
  KEY idx_activity (activity_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='AI 规划方案';

-- ------------------------------------------------------------
-- 11. 用户画像记忆
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_profile_memory (
  user_id BIGINT PRIMARY KEY COMMENT '用户ID',
  preferred_time_windows_json JSON DEFAULT NULL COMMENT '偏好时间窗',
  preferred_types_json JSON DEFAULT NULL COMMENT '偏好活动类型',
  hard_constraints_json JSON DEFAULT NULL COMMENT '硬约束',
  location_preference VARCHAR(255) DEFAULT NULL COMMENT '地点偏好',
  collaboration_json JSON DEFAULT NULL COMMENT '协同习惯',
  plan_feedback_json JSON DEFAULT NULL COMMENT '规划反馈偏好',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户画像记忆';

-- ------------------------------------------------------------
-- 12. 用户行为统计
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_behavior_stat (
  user_id BIGINT PRIMARY KEY COMMENT '用户ID',
  item_completion_json JSON DEFAULT NULL COMMENT '事项完成特征',
  collaboration_stat_json JSON DEFAULT NULL COMMENT '协同历史统计',
  plan_evaluation_json JSON DEFAULT NULL COMMENT '方案评价记录',
  scene_templates_json JSON DEFAULT NULL COMMENT '高频场景模板',
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户行为统计';

-- ------------------------------------------------------------
-- 13. 用户约束 / 黑名单
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_constraint (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '约束ID',
  user_id BIGINT NOT NULL COMMENT '用户ID',
  type VARCHAR(20) NOT NULL COMMENT 'TIME_BLOCK / TYPE_BLOCK',
  weekday TINYINT DEFAULT NULL COMMENT '星期几（1-7）',
  start_time TIME DEFAULT NULL COMMENT '开始时间',
  end_time TIME DEFAULT NULL COMMENT '结束时间',
  reason VARCHAR(255) DEFAULT NULL COMMENT '原因',
  active TINYINT(1) NOT NULL DEFAULT 1 COMMENT '是否生效',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_user_active (user_id, active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='用户约束/黑名单';

-- ------------------------------------------------------------
-- 14. 管理操作日志
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS admin_operation_log (
  id BIGINT PRIMARY KEY AUTO_INCREMENT COMMENT '日志ID',
  admin_id BIGINT NOT NULL COMMENT '管理员ID',
  operation VARCHAR(50) NOT NULL COMMENT '操作',
  target_type VARCHAR(20) NOT NULL COMMENT '目标类型',
  target_id BIGINT NOT NULL COMMENT '目标ID',
  detail VARCHAR(500) DEFAULT NULL COMMENT '详情',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_admin_created (admin_id, created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci COMMENT='管理操作日志';

-- ------------------------------------------------------------
-- 初始化数据
-- ------------------------------------------------------------
-- 初始管理员：admin / Admin@123456（BCrypt cost=10）
-- 首次登录后请立即修改密码。
INSERT IGNORE INTO sys_user (account, phone, password_hash, nickname, role, status)
VALUES ('admin', '13900000000',
        '$2b$10$5LGcLcMCVtOP3ZpEaXNcS.cI8FL9JhmDL5kxfEtLPrc9rqAqJsmXu',
        '管理员', 'ADMIN', 'NORMAL');

-- 可选：创建应用专用数据库账号（请把 change-me 换成强密码后取消注释）
-- CREATE USER 'zhixubao'@'localhost' IDENTIFIED BY 'change-me';
-- GRANT ALL PRIVILEGES ON zhixubao.* TO 'zhixubao'@'localhost';
-- FLUSH PRIVILEGES;
