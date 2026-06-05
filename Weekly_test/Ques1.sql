CREATE TABLE transactions
(
 transaction_id INT PRIMARY KEY,
 merchant_id INT,
 credit_card_id INT,
 amount INT,
 transaction_timestamp TIMESTAMP
);
INSERT INTO transactions
VALUES
(1, 101, 1, 100, '2022-09-25 12:00:00'),
(2, 101, 1, 100, '2022-09-25 12:08:00'),
(3, 101, 1, 100, '2022-09-25 12:28:00'),
(4, 102, 2, 300, '2022-09-25 12:00:00'),
(6, 102, 2, 400, '2022-09-25 14:00:00');

SELECT COUNT(*) AS payment_count
FROM transactions t1
JOIN transactions t2
ON t1.transaction_id < t2.transaction_id
WHERE
      TIMESTAMPDIFF(MINUTE,
                    t1.transaction_timestamp,
                    t2.transaction_timestamp) <= 10
  AND t2.merchant_id = t1.merchant_id
  AND t2.credit_card_id = t1.credit_card_id
  AND t2.amount = t1.amount;
 