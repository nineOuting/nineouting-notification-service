-- 시연용 (카나리 DB 롤백 시연, 레포에 머지하지 않음). 코드는 이 열을 쓰지 않는다. V7에서 지운다
ALTER TABLE notifications ADD COLUMN demo_legacy_note VARCHAR(100) NULL;
