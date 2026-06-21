-- =============================================================================
-- VIDHYA VAHAN - MySQL Production Indexes
-- Run once after initial schema creation:
--   mysql -u root -p vidhyavahan < schema-mysql.sql
-- =============================================================================

-- Speed up bus search queries that filter on stop_name (used in WHERE clause)
CREATE INDEX IF NOT EXISTS idx_bus_stops_stop_name
    ON bus_stops (stop_name);

-- Speed up JOIN conditions that compare stop_order between two stops
CREATE INDEX IF NOT EXISTS idx_bus_stops_stop_order
    ON bus_stops (stop_order);

-- Composite index for the search query that joins on bus_id + stop_name
CREATE INDEX IF NOT EXISTS idx_bus_stops_bus_id_stop_name
    ON bus_stops (bus_id, stop_name);
