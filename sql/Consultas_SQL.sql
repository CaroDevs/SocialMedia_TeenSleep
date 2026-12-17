--Total de jóvenes y sueño promedio (devuelve 1 fila; cubre las 1200 filas)
SELECT COUNT(*) AS jovenes,
       ROUND(AVG(sleep_hours), 2) AS sueno_promedio_h
FROM teen_mental_health_limpio;
--Porcentaje de los que duermen menos de 7 h según el uso de redes sociales (devuelve 3 filas; cubre las 1200 filas)
SELECT rango_uso_redes,
       COUNT(*) AS jovenes,
       ROUND(AVG(sleep_hours), 2) AS sueno_promedio_h,
       ROUND(100.0 * SUM(sleep_hours < 7) / COUNT(*), 1) AS pct_duerme_poco
FROM teen_mental_health_limpio
GROUP BY rango_uso_redes;
