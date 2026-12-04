# Private local backups

The current site content is stored in the WordPress database, not in theme files.

- `wpdb-before-wrapup.sql`: private database snapshot before the wrap-up fixes.
- `wpdb-current.sql`: current database snapshot after the fixes.
- `LOCAL-LOGIN.txt`: current local recovery administrator login.

These files are ignored by Git and blocked from HTTP access by `.htaccess`.
Copy `wpdb-current.sql` to a private backup location separately from the repository.
It includes user password hashes: never publish it or commit it to Git.

Restore into an empty `wpdb` database using phpMyAdmin or the MySQL client.
Create local `wp-config.php` using `wp-config-sample.php` and local credentials.
If moving folders, update the `home` and `siteurl` options and replace content URLs
with a serialization-aware WordPress migration tool.

The old `drlongsk_wordpress.sql` is an obsolete WordPress 4.5 recovery seed.
The old `build-sql.php` generator is retired after the core upgrade.
Do not use either to restore the current site.

The administrator email is user-supplied. Local XAMPP still needs an SMTP/mail
transport configured before password-reset emails can be delivered.

Git history may retain previously committed secrets. Current tracking exclusions
do not erase history. Do not publish the old history; review and sanitize a copy
before sharing it. Current local credentials have been rotated.