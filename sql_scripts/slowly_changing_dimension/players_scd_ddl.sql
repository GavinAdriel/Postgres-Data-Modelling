--DDL to create a type 2 SCD which retains history of changes for scoring_class and is_active fields
CREATE TABLE players_scd(
    player_name TEXT,
    scoring_class scoring_class,
    is_active BOOLEAN,
    --because this is a type 2 SCD, need to insert start and end duration
    start_season INTEGER,
    end_season INTEGER,
    current_season INTEGER,
    PRIMARY KEY (player_name, start_season, end_season)
);