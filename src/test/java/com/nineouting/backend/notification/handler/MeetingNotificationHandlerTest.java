package com.nineouting.backend.notification.handler;

import static org.assertj.core.api.Assertions.assertThat;

import org.junit.jupiter.api.Test;

/** QA 156 회의 생성 알림 문구: 회의명 끝 글자에 맞춰 '이', '가'를 붙인다 */
class MeetingNotificationHandlerTest {

    @Test
    void 받침에_맞춰_이_가를_붙인다() {
        assertThat(MeetingNotificationHandler.created("주간 회의")).isEqualTo("'주간 회의'가 새로 만들어졌어요");
        assertThat(MeetingNotificationHandler.created("디자인 점검")).isEqualTo("'디자인 점검'이 새로 만들어졌어요");
        assertThat(MeetingNotificationHandler.created("Sprint 1")).isEqualTo("'Sprint 1'이(가) 새로 만들어졌어요");
    }
}
