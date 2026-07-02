-- Problem:Create a histogram of tweets to show the tweet count per user in the year 2022.
-- Method:Use of COUNT,WHERE and SUBquery,aggregation
-- Solution:

SELECT tweets_num AS tweet_bucket,
COUNT(user_id)AS users_num

FROM(
SELECT user_id,COUNT(tweet_id) AS tweets_num

FROM tweets
WHERE tweet_date >='2022-01-01' AND tweet_date<='2022-12-31'
GROUP BY user_id)AS total_tweets
GROUP BY tweets_num;