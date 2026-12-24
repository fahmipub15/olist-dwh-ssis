USE OlistDW;
GO
SET LANGUAGE English;   -- nama bulan dan hari konsisten

WITH Tanggal AS (
    SELECT CAST('2016-01-01' AS DATE) AS d
    UNION ALL
    SELECT DATEADD(DAY, 1, d) FROM Tanggal WHERE d < '2018-12-31'
)
INSERT dw.DimDate (DateKey, FullDate, [Year], [Quarter], [Month], [MonthName],
                   DayOfMonth, [DayName], IsWeekend)
SELECT CONVERT(INT, CONVERT(CHAR(8), d, 112)), d,
       YEAR(d), DATEPART(QUARTER, d), MONTH(d), DATENAME(MONTH, d),
       DAY(d), DATENAME(WEEKDAY, d),
       CASE WHEN DATEDIFF(DAY, '19000101', d) % 7 IN (5, 6) THEN 1 ELSE 0 END
FROM Tanggal t
WHERE NOT EXISTS (SELECT 1 FROM dw.DimDate x WHERE x.FullDate = t.d)
OPTION (MAXRECURSION 0);
GO
SELECT COUNT(*) AS Jumlah, MIN(FullDate) AS Awal, MAX(FullDate) AS Akhir
FROM dw.DimDate;