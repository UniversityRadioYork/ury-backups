# URY's Server Backups

## `stratford` (primary filestore)
- `backups-hourly.sh` - runs hourly, sends all the `filestore` and `musicstore` snapshots to `moyles`
- `sanoid` runs to snapshot the `filestore` and `musicstore`

## `sisson` (primary database)
- `backup_dbs.sh` - runs daily, takes SQL dumps of our databses, and rsyncs them to `moyles`

## `moyles` (off-site backup server)
- `sanoid` runs to prune old `filestore`/`musicstore`/`pool0` snapshots
TODO - add `rsync-daily.new.sh` to get moyles backups to be independent of on site backups, and also change the sanid config as needed (i.e. copy stratford)

**`moyles` runs `backup-alerts.sh` daily to send any important information to us in Slack, such as:**
- missing snapshots
- ZFS pools not being OK
- running out of storage space

## `uryrrod` (studio webcam recording server)
- `movempg.sh` transfers recorded footage to the `filestore`, where `stratford` will also tidy up older recordings (older than 90 days)

## TODO
- external monitoring of `backup-alerts.sh` script actually running

# Deprecated

## `urybackup0` (old on-site backup server)
- `sanoid` runs to prune old `filestore`/`musicstore` snapshots, and to snapshot `pool0`
- `rsync-daily.new.sh` runs to backup all the other servers we have, i.e. home directories. these are backed up to `pool0`
