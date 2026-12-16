-- 시연용 (수정의 확장 단계). message(300자)를 body(1000자)로 옮기기 시작. 이번 버전은 두 곳에 쓰고 message로 읽는다
ALTER TABLE notifications ADD COLUMN body VARCHAR(1000) NULL;
UPDATE notifications SET body = message WHERE body IS NULL;
