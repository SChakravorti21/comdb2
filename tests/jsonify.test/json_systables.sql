-- SQLite registers these modules on first use, so use all four before listing.
SELECT COUNT(*) FROM json_each('[1]')
SELECT COUNT(*) FROM json_tree('[1]')
SELECT COUNT(*) FROM jsonb_each(jsonb('[1]'))
SELECT COUNT(*) FROM jsonb_tree(jsonb('[1]'))
SELECT COUNT(*) FROM comdb2_systables WHERE name IN ('json_each', 'json_tree', 'jsonb_each', 'jsonb_tree')
