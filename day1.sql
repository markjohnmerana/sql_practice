/*

The practice for day 1 exercise of SQL is a problem from stratascratch. The problem is 
Find all "posts" which were reacted to with a "heart". For such posts output all columns from facebook_posts table.

Category: SQL
Difficulty: Easy
Language: PostgreSQL

tables: facebook_reactions

date_day: bigint
friend: bigint
post_id: bigint
poster: bigint
reaction: text

tables: facebook_posts

post_date: date
post_id: bigint
post_keywords: text
post_text: text
poster: bigint

*/

--My solution is as follows:

select *
    from facebook_posts p
    join facebook_reactions r
    on p.post_id = r.post_id
    where r.reaction = 'heart';

--Validation:

select count(reaction)
    from facebook_reactions
    where reaction = 'heart';

-- returns 2
--###################
-- actual solution:

select p.*
    from facebook_posts p
    join facebook_reactions r
    on p.post_id = r.post_id
    where reaction = 'heart';

-- The post need to be distinct so it avoid duplication.

-- Better approach

select *
    from facebook_posts p
    where exists (
        select 1
        from facebook_reactions r
        where p.post_id = r.post_id
        and r.reaction = 'heart'
);
    
