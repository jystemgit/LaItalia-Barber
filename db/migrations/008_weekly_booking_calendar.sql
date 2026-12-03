DO $$
DECLARE
  affected_rows integer;
BEGIN
  UPDATE business_hours
  SET start_times = CASE weekday
    WHEN 0 THEN '{}'::time[]
    WHEN 1 THEN ARRAY['11:30', '13:00', '14:30', '16:00', '17:30', '19:00']::time[]
    WHEN 2 THEN ARRAY['10:00', '11:30', '13:00', '14:30', '16:00', '17:30']::time[]
    WHEN 3 THEN ARRAY['11:30', '13:00', '14:30', '16:00']::time[]
    WHEN 4 THEN ARRAY['10:00', '11:30', '13:00', '14:30', '16:00', '17:30']::time[]
    WHEN 5 THEN ARRAY['11:30', '13:00', '14:30', '16:00', '17:30']::time[]
    WHEN 6 THEN ARRAY['10:00', '11:30', '13:00', '14:30', '16:00']::time[]
  END
  WHERE weekday BETWEEN 0 AND 6;

  GET DIAGNOSTICS affected_rows = ROW_COUNT;
  IF affected_rows <> 7 THEN
    RAISE EXCEPTION 'Expected to update exactly 7 business_hours rows; updated %', affected_rows;
  END IF;
END;
$$;
