-- LeetCode 3808. Find Emotionally Consistent Users
-- 문제: https://leetcode.com/problems/find-emotionally-consistent-users/
-- 연습: CTE, GROUP BY, HAVING, JOIN, 비율 계산
-- 풀이: 전체 반응이 5개 이상인 사용자 중
--       특정 반응의 비율이 60% 이상인 사용자 조회

WITH total AS (
    SELECT user_id,
           COUNT(*) AS total_count
    FROM reactions
    GROUP BY user_id
    HAVING COUNT(*) >= 5
),
reaction_counts AS (
    SELECT user_id,
           reaction,
           COUNT(*) AS reaction_count
    FROM reactions
    GROUP BY user_id, reaction
)

SELECT r.user_id,
       r.reaction AS dominant_reaction,
       ROUND(r.reaction_count / t.total_count, 2) AS reaction_ratio
FROM reaction_counts AS r
JOIN total AS t
    ON r.user_id = t.user_id
WHERE r.reaction_count / t.total_count >= 0.6
ORDER BY reaction_ratio DESC, r.user_id ASC;

-- 정리
-- 1. total: 사용자별 전체 반응 수를 집계하고 5개 이상만 남김
-- 2. reaction_counts: 사용자별, 반응 종류별 개수 집계
-- 3. 사용자 ID로 두 집계 결과를 연결
-- 4. 종류별 반응 수 / 전체 반응 수가 60% 이상인 행만 조회
-- 5. 출력 비율은 소수점 둘째 자리까지 반올림

-- 배운 점
-- 분자와 분모의 집계 기준이 다르면 각각 집계한 뒤 JOIN한다.
-- HAVING은 현재 쿼리에서 그룹별로 집계한 결과를 필터링한다.
-- WHERE는 행을 필터링하며, CTE에서 이미 집계된 열도 사용할 수 있다.
-- 비율 조건은 반올림 전 값으로 판단하고, 출력할 때만 반올림한다.
