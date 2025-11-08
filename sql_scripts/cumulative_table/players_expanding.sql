--open up the nested season_stats column to get per-season stats for players
SELECT 
    p.player_name,
    p.scoring_class,
    s.* -- / LATERAL VIEW EXPLODE
  FROM players p
  CROSS JOIN unnest(season_stats) s
  WHERE current_season = 1998
  AND player_name = 'Michael Jordan';


--query example to get the ratio of each players current season points compared to when they started in the league
SELECT player_name,
        (season_stats[cardinality(season_stats)]::season_stats).pts/
         CASE WHEN (season_stats[1]::season_stats).pts = 0 THEN 1
             ELSE  (season_stats[1]::season_stats).pts END
            AS ratio_most_recent_to_first
 FROM players
 WHERE current_season = 1998;