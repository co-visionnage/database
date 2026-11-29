ALTER TABLE public.family_series
  ADD COLUMN watch_status text NOT NULL DEFAULT 'to-watch' CHECK (watch_status IN ('to-watch', 'watched')),
  ADD COLUMN family_watched_at timestamptz;

UPDATE public.family_series s
SET watch_status = 'watched', family_watched_at = previous.watched_at
FROM (
  SELECT series_id, MIN(watched_at) AS watched_at
  FROM public.family_series_status
  WHERE status = 'watched'
  GROUP BY series_id
) previous
WHERE previous.series_id = s.id;
