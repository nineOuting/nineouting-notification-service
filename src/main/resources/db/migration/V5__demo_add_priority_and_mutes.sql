-- 시연용 (생성). 기본값이 있어 옛 코드의 INSERT도 그대로 된다
ALTER TABLE notifications ADD COLUMN priority VARCHAR(20) NOT NULL DEFAULT 'NORMAL';

CREATE TABLE notification_mutes
(
    id           BIGINT       GENERATED ALWAYS AS IDENTITY,
    user_id      BIGINT       NOT NULL,
    workspace_id BIGINT       NOT NULL,
    created_at   TIMESTAMP(6) NOT NULL,
    PRIMARY KEY (id),
    CONSTRAINT uk_notification_mutes_user_workspace UNIQUE (user_id, workspace_id)
);
