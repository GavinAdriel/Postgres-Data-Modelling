--insert players data per season 

INSERT INTO players(
    player_name,
    height,
    college,
    country,
    draft_year,
    draft_round,
    draft_number,
    season_stats,
    scoring_class,
    years_since_last_season,
    is_active,
    current_season
)
WITH
last_season AS (
    SELECT * FROM players
    WHERE current_season = 1997

), this_season AS (
     SELECT * FROM player_seasons --> source table 
    WHERE season = 1998
)
SELECT
    COALESCE(ls.player_name, ts.player_name) as player_name,
    COALESCE(ls.height, ts.height) as height,
    COALESCE(ls.college, ts.college) as college,
    COALESCE(ls.country, ts.country) as country,
    COALESCE(ls.draft_year, ts.draft_year) as draft_year,
    COALESCE(ls.draft_round, ts.draft_round) as draft_round,
    COALESCE(ls.draft_number, ts.draft_number) as draft_number,
    CASE --> create or append season_stats
        WHEN ls.season_stats IS NULL
        THEN ARRAY[ROW(
            t.season,
            t.gp,
            t.pts,
            t.reb,
            t.ast
        )::season_stats]
        WHEN ts.season IS NOT NULL
        THEN ls.season_stats || ARRAY[ROW(
            t.season,
            t.gp,
            t.pts,
            t.reb,
            t.ast
        )::season_stats]
        ELSE ls.season_stats
    END as season_stats,

    CASE 
        WHEN ts.season IS NOT NULL
        THEN 
            CASE 
                WHEN t.pts > 20 THEN 'star'
                WHEN t.pts > 15 THEN 'good'
                WHEN t.pts > 10 THEN 'average'
                ELSE 'bad'
            END::scoring_class
        ELSE ls.scoring_class
    END as scoring_class,

    CASE
        WHEN ts.season IS NOT NULL 
            THEN 0
        ELSE ls.years_since_last_season + 1
    END AS years_since_last_season,

    ts.season IS NOT NULL AS is_active,

    COALESCE(ts.season, ls.current_season + 1) AS current_season
FROM last_season ls
FULL OUTER JOIN this_season ts
ON ls.player_name = ts.player_name;