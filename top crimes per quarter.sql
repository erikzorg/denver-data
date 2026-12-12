WITH CrimeRanking AS (
    SELECT
        district_id,
        offense_category_id,
        DATEPART(QUARTER, first_occurrence_date) AS season,
        COUNT(*) AS crime_count,
        SUM(COUNT(*)) OVER (
            PARTITION BY district_id, DATEPART(QUARTER, first_occurrence_date)
        ) AS total_crimes_in_district_Q,
        RANK() OVER (
            PARTITION BY district_id, DATEPART(QUARTER, first_occurrence_date)
            ORDER BY COUNT(*) DESC
        ) AS crimerank
    FROM crimesclean
    WHERE district_id IS NOT NULL
      AND district_id != 'U'
    GROUP BY
        district_id,
        offense_category_id,
        DATEPART(QUARTER, first_occurrence_date)
)
SELECT
    district_id,
    offense_category_id,
    season,
    crime_count,
    CAST(
        ROUND((100.0 * crime_count) / NULLIF(total_crimes_in_district_Q, 0), 2)
        AS DECIMAL(5, 2)
    ) AS percent_of_total_district_Q
FROM CrimeRanking
WHERE crimerank <= 3
ORDER BY
    district_id,
    season,
    crimerank,
    offense_category_id;
