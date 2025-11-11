-- 1. How many users have 'travel' in their bio?
-- Type: Counting, filtering by string pattern.
SELECT COUNT(*) AS travel_users
FROM users
WHERE bio LIKE '%travel%';
-- Answer: This counts all users whose bio text includes the word “travel".
-- The % signs mean “any characters before or after.

-- 2. How many posts were created between May 1st and May 10th, 2023?
-- Type: Counting, filtering by date range.
SELECT COUNT(*) AS posts_in_range
FROM posts
WHERE created_at BETWEEN '2023-05-01' AND '2023-05-10';
-- Answer: This counts posts created within the date range of May 1–10, 2023. 
-- The BETWEEN annotation includes both boundary dates.

-- 3. What user has the most comments? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT user_id, COUNT(*) AS total_comments
FROM comments
GROUP BY user_id
ORDER BY total_comments DESC
LIMIT 1;
-- Answer: This finds which user wrote the most comments.
-- It groups comments by user_id, counts them, and shows the user with the highest count.

-- 4. How many users have usernames that end with 'er'?
-- Type: Counting, filtering by string pattern.
SELECT COUNT(*) AS usernames_ending_er
FROM users
WHERE username LIKE '%er';
-- Answer: The % before “er” means any characters before it.
-- This counts usernames like “walker”, “dreamer”, or “coder”.

-- 5. What post has the most comments? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) AS comment_count
FROM comments
GROUP BY post_id
ORDER BY comment_count DESC
LIMIT 1;
-- Answer: Groups comments by each post_id and counts them. 
-- The post with the highest comment_count is returned first.

-- 6. How many different user IDs have posted content?
-- Type: Counting distinct values.
SELECT COUNT(DISTINCT user_id) AS users_with_posts
FROM posts;
-- Answer: This counts how many unique users have created posts. 
-- DISTINCT removes duplicates, ensuring each user is only counted once.

-- 7. What user has the most people following them? (return the user_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT followed_id AS user_id, COUNT(*) AS follower_count
FROM following
GROUP BY followed_id
ORDER BY follower_count DESC
LIMIT 1;
-- Answer: The followed_id represents the person being followed.
-- This query finds which user has the highest number of followers.

-- 8. From users who joined in February 2023, how many have usernames containing 'john'?
-- Type: Counting, filtering by date and string pattern.
SELECT COUNT(*) AS feb_john_users
FROM users
WHERE created_at BETWEEN '2023-02-01' AND '2023-02-28'
  AND username LIKE '%john%';
-- Answer: Counts users who joined in February 2023 
-- AND whose username contains “john” anywhere within it.

-- 9. From users who joined in March 2023, how many have usernames containing 'mar'?
-- Type: Counting, filtering by date and string pattern.
SELECT COUNT(*) AS march_mar_users
FROM users
WHERE created_at BETWEEN '2023-03-01' AND '2023-03-31'
  AND username LIKE '%mar%';
-- Answer: Similar to #8, but filters for March 2023 joins 
-- with “mar” in the username (like “mark”, “mary”, etc.).

-- 10. What post has the most reactions? (return the post_id)
-- Type: Aggregation, grouping, ordering, limiting.
SELECT post_id, COUNT(*) AS reaction_count
FROM reactions
GROUP BY post_id
ORDER BY reaction_count DESC
LIMIT 1;
-- Answer: Groups by post_id, counts reactions, and returns 
-- the post with the highest number of reactions overall.
