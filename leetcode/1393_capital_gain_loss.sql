-- LeetCode 1393. Capital Gain/Loss
-- 문제: https://leetcode.com/problems/capital-gainloss/
-- 연습: GROUP BY, SUM, CASE WHEN
-- 풀이: 매수 금액은 음수, 매도 금액은 양수로 처리해 주식별 손익 합산

SELECT stock_name,
       SUM(
           CASE
               WHEN operation = 'Buy' THEN -price
               ELSE price
           END
       ) AS capital_gain_loss
FROM Stocks
GROUP BY stock_name;

-- 정리
-- 1. GROUP BY stock_name: 같은 주식끼리 묶기
-- 2. CASE WHEN: 매수는 지출(-), 매도는 수입(+)으로 처리
-- 3. SUM: 주식별 거래 금액을 합산해 최종 손익 계산
-- 4. operation은 Buy와 Sell뿐이므로 ELSE는 Sell에 해당
