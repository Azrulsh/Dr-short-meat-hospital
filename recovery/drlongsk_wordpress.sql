-- Reconstructed seed, not a recovery of the lost database.
-- Import into an EMPTY database only. No DROP statements.
-- Target database name from wp-config.php: wpdb
-- Local URL: http://localhost/public_html_bk2
SET NAMES utf8mb4;
SET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';

CREATE TABLE wp_users (
  ID bigint(20) unsigned NOT NULL auto_increment,
  user_login varchar(60) NOT NULL default '',
  user_pass varchar(255) NOT NULL default '',
  user_nicename varchar(50) NOT NULL default '',
  user_email varchar(100) NOT NULL default '',
  user_url varchar(100) NOT NULL default '',
  user_registered datetime NOT NULL default '0000-00-00 00:00:00',
  user_activation_key varchar(255) NOT NULL default '',
  user_status int(11) NOT NULL default '0',
  display_name varchar(250) NOT NULL default '',
  PRIMARY KEY  (ID),
  KEY user_login_key (user_login),
  KEY user_nicename (user_nicename),
  KEY user_email (user_email)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_usermeta (
  umeta_id bigint(20) unsigned NOT NULL auto_increment,
  user_id bigint(20) unsigned NOT NULL default '0',
  meta_key varchar(255) default NULL,
  meta_value longtext,
  PRIMARY KEY  (umeta_id),
  KEY user_id (user_id),
  KEY meta_key (meta_key(191))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_termmeta (
  meta_id bigint(20) unsigned NOT NULL auto_increment,
  term_id bigint(20) unsigned NOT NULL default '0',
  meta_key varchar(255) default NULL,
  meta_value longtext,
  PRIMARY KEY  (meta_id),
  KEY term_id (term_id),
  KEY meta_key (meta_key(191))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_terms (
 term_id bigint(20) unsigned NOT NULL auto_increment,
 name varchar(200) NOT NULL default '',
 slug varchar(200) NOT NULL default '',
 term_group bigint(10) NOT NULL default 0,
 PRIMARY KEY  (term_id),
 KEY slug (slug(191)),
 KEY name (name(191))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_term_taxonomy (
 term_taxonomy_id bigint(20) unsigned NOT NULL auto_increment,
 term_id bigint(20) unsigned NOT NULL default 0,
 taxonomy varchar(32) NOT NULL default '',
 description longtext NOT NULL,
 parent bigint(20) unsigned NOT NULL default 0,
 count bigint(20) NOT NULL default 0,
 PRIMARY KEY  (term_taxonomy_id),
 UNIQUE KEY term_id_taxonomy (term_id,taxonomy),
 KEY taxonomy (taxonomy)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_term_relationships (
 object_id bigint(20) unsigned NOT NULL default 0,
 term_taxonomy_id bigint(20) unsigned NOT NULL default 0,
 term_order int(11) NOT NULL default 0,
 PRIMARY KEY  (object_id,term_taxonomy_id),
 KEY term_taxonomy_id (term_taxonomy_id)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_commentmeta (
  meta_id bigint(20) unsigned NOT NULL auto_increment,
  comment_id bigint(20) unsigned NOT NULL default '0',
  meta_key varchar(255) default NULL,
  meta_value longtext,
  PRIMARY KEY  (meta_id),
  KEY comment_id (comment_id),
  KEY meta_key (meta_key(191))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_comments (
  comment_ID bigint(20) unsigned NOT NULL auto_increment,
  comment_post_ID bigint(20) unsigned NOT NULL default '0',
  comment_author tinytext NOT NULL,
  comment_author_email varchar(100) NOT NULL default '',
  comment_author_url varchar(200) NOT NULL default '',
  comment_author_IP varchar(100) NOT NULL default '',
  comment_date datetime NOT NULL default '0000-00-00 00:00:00',
  comment_date_gmt datetime NOT NULL default '0000-00-00 00:00:00',
  comment_content text NOT NULL,
  comment_karma int(11) NOT NULL default '0',
  comment_approved varchar(20) NOT NULL default '1',
  comment_agent varchar(255) NOT NULL default '',
  comment_type varchar(20) NOT NULL default '',
  comment_parent bigint(20) unsigned NOT NULL default '0',
  user_id bigint(20) unsigned NOT NULL default '0',
  PRIMARY KEY  (comment_ID),
  KEY comment_post_ID (comment_post_ID),
  KEY comment_approved_date_gmt (comment_approved,comment_date_gmt),
  KEY comment_date_gmt (comment_date_gmt),
  KEY comment_parent (comment_parent),
  KEY comment_author_email (comment_author_email(10))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_links (
  link_id bigint(20) unsigned NOT NULL auto_increment,
  link_url varchar(255) NOT NULL default '',
  link_name varchar(255) NOT NULL default '',
  link_image varchar(255) NOT NULL default '',
  link_target varchar(25) NOT NULL default '',
  link_description varchar(255) NOT NULL default '',
  link_visible varchar(20) NOT NULL default 'Y',
  link_owner bigint(20) unsigned NOT NULL default '1',
  link_rating int(11) NOT NULL default '0',
  link_updated datetime NOT NULL default '0000-00-00 00:00:00',
  link_rel varchar(255) NOT NULL default '',
  link_notes mediumtext NOT NULL,
  link_rss varchar(255) NOT NULL default '',
  PRIMARY KEY  (link_id),
  KEY link_visible (link_visible)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_options (
  option_id bigint(20) unsigned NOT NULL auto_increment,
  option_name varchar(191) NOT NULL default '',
  option_value longtext NOT NULL,
  autoload varchar(20) NOT NULL default 'yes',
  PRIMARY KEY  (option_id),
  UNIQUE KEY option_name (option_name)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_postmeta (
  meta_id bigint(20) unsigned NOT NULL auto_increment,
  post_id bigint(20) unsigned NOT NULL default '0',
  meta_key varchar(255) default NULL,
  meta_value longtext,
  PRIMARY KEY  (meta_id),
  KEY post_id (post_id),
  KEY meta_key (meta_key(191))
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
CREATE TABLE wp_posts (
  ID bigint(20) unsigned NOT NULL auto_increment,
  post_author bigint(20) unsigned NOT NULL default '0',
  post_date datetime NOT NULL default '0000-00-00 00:00:00',
  post_date_gmt datetime NOT NULL default '0000-00-00 00:00:00',
  post_content longtext NOT NULL,
  post_title text NOT NULL,
  post_excerpt text NOT NULL,
  post_status varchar(20) NOT NULL default 'publish',
  comment_status varchar(20) NOT NULL default 'open',
  ping_status varchar(20) NOT NULL default 'open',
  post_password varchar(20) NOT NULL default '',
  post_name varchar(200) NOT NULL default '',
  to_ping text NOT NULL,
  pinged text NOT NULL,
  post_modified datetime NOT NULL default '0000-00-00 00:00:00',
  post_modified_gmt datetime NOT NULL default '0000-00-00 00:00:00',
  post_content_filtered longtext NOT NULL,
  post_parent bigint(20) unsigned NOT NULL default '0',
  guid varchar(255) NOT NULL default '',
  menu_order int(11) NOT NULL default '0',
  post_type varchar(20) NOT NULL default 'post',
  post_mime_type varchar(100) NOT NULL default '',
  comment_count bigint(20) NOT NULL default '0',
  PRIMARY KEY  (ID),
  KEY post_name (post_name(191)),
  KEY type_status_date (post_type,post_status,post_date,ID),
  KEY post_parent (post_parent),
  KEY post_author (post_author)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('siteurl','http://localhost/public_html_bk2','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('home','http://localhost/public_html_bk2','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('blogname','Dr. Short Meat Hospital','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('blogdescription','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('users_can_register','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('admin_email','admin@example.invalid','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('start_of_week','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('use_balanceTags','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('use_smilies','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('require_name_email','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comments_notify','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('posts_per_rss','10','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('rss_use_excerpt','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('mailserver_url','mail.example.com','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('mailserver_login','login@example.com','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('mailserver_pass','password','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('mailserver_port','110','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_category','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_comment_status','closed','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_ping_status','closed','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_pingback_flag','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('posts_per_page','10','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('date_format','F j, Y','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('time_format','g:i a','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('links_updated_date_format','F j, Y g:i a','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comment_moderation','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('moderation_notify','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('permalink_structure','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('rewrite_rules','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('hack_file','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('blog_charset','UTF-8','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('moderation_keys','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('active_plugins','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('category_base','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('ping_sites','http://rpc.pingomatic.com/','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comment_max_links','2','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('gmt_offset','8','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_email_category','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('recently_edited','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('template','longskinclinic','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('stylesheet','longskinclinic','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comment_whitelist','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('blacklist_keys','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comment_registration','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('html_type','text/html','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('use_trackback','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_role','subscriber','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('db_version','36686','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('uploads_use_yearmonth_folders','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('upload_path','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('blog_public','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_link_category','2','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('show_on_front','page','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('tag_base','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('show_avatars','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('avatar_rating','G','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('upload_url_path','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('thumbnail_size_w','150','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('thumbnail_size_h','150','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('thumbnail_crop','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('medium_size_w','300','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('medium_size_h','300','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('avatar_default','mystery','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('large_size_w','1024','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('large_size_h','1024','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('image_default_link_type','none','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('image_default_size','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('image_default_align','','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('close_comments_for_old_posts','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('close_comments_days_old','14','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('thread_comments','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('thread_comments_depth','5','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('page_comments','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comments_per_page','50','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_comments_page','newest','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('comment_order','asc','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('sticky_posts','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('widget_categories','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('widget_text','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('widget_rss','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('uninstall_plugins','a:0:{}','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('timezone_string','Asia/Kuala_Lumpur','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('page_for_posts','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('page_on_front','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('default_post_format','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('link_manager_enabled','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('finished_splitting_shared_terms','1','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('site_icon','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('medium_large_size_w','768','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('medium_large_size_h','0','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('initial_db_version','36686','yes');
INSERT INTO `wp_options` (`option_name`,`option_value`,`autoload`) VALUES ('wp_user_roles','a:5:{s:13:"administrator";a:2:{s:4:"name";s:13:"Administrator";s:12:"capabilities";a:61:{s:13:"switch_themes";b:1;s:11:"edit_themes";b:1;s:16:"activate_plugins";b:1;s:12:"edit_plugins";b:1;s:10:"edit_users";b:1;s:10:"edit_files";b:1;s:14:"manage_options";b:1;s:17:"moderate_comments";b:1;s:17:"manage_categories";b:1;s:12:"manage_links";b:1;s:12:"upload_files";b:1;s:6:"import";b:1;s:15:"unfiltered_html";b:1;s:10:"edit_posts";b:1;s:17:"edit_others_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:10:"edit_pages";b:1;s:4:"read";b:1;s:8:"level_10";b:1;s:7:"level_9";b:1;s:7:"level_8";b:1;s:7:"level_7";b:1;s:7:"level_6";b:1;s:7:"level_5";b:1;s:7:"level_4";b:1;s:7:"level_3";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:17:"edit_others_pages";b:1;s:20:"edit_published_pages";b:1;s:13:"publish_pages";b:1;s:12:"delete_pages";b:1;s:19:"delete_others_pages";b:1;s:22:"delete_published_pages";b:1;s:12:"delete_posts";b:1;s:19:"delete_others_posts";b:1;s:22:"delete_published_posts";b:1;s:20:"delete_private_posts";b:1;s:18:"edit_private_posts";b:1;s:18:"read_private_posts";b:1;s:20:"delete_private_pages";b:1;s:18:"edit_private_pages";b:1;s:18:"read_private_pages";b:1;s:12:"delete_users";b:1;s:12:"create_users";b:1;s:17:"unfiltered_upload";b:1;s:14:"edit_dashboard";b:1;s:14:"update_plugins";b:1;s:14:"delete_plugins";b:1;s:15:"install_plugins";b:1;s:13:"update_themes";b:1;s:14:"install_themes";b:1;s:11:"update_core";b:1;s:10:"list_users";b:1;s:12:"remove_users";b:1;s:13:"promote_users";b:1;s:18:"edit_theme_options";b:1;s:13:"delete_themes";b:1;s:6:"export";b:1;}}s:6:"editor";a:2:{s:4:"name";s:6:"Editor";s:12:"capabilities";a:34:{s:17:"moderate_comments";b:1;s:17:"manage_categories";b:1;s:12:"manage_links";b:1;s:12:"upload_files";b:1;s:15:"unfiltered_html";b:1;s:10:"edit_posts";b:1;s:17:"edit_others_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:10:"edit_pages";b:1;s:4:"read";b:1;s:7:"level_7";b:1;s:7:"level_6";b:1;s:7:"level_5";b:1;s:7:"level_4";b:1;s:7:"level_3";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:17:"edit_others_pages";b:1;s:20:"edit_published_pages";b:1;s:13:"publish_pages";b:1;s:12:"delete_pages";b:1;s:19:"delete_others_pages";b:1;s:22:"delete_published_pages";b:1;s:12:"delete_posts";b:1;s:19:"delete_others_posts";b:1;s:22:"delete_published_posts";b:1;s:20:"delete_private_posts";b:1;s:18:"edit_private_posts";b:1;s:18:"read_private_posts";b:1;s:20:"delete_private_pages";b:1;s:18:"edit_private_pages";b:1;s:18:"read_private_pages";b:1;}}s:6:"author";a:2:{s:4:"name";s:6:"Author";s:12:"capabilities";a:10:{s:12:"upload_files";b:1;s:10:"edit_posts";b:1;s:20:"edit_published_posts";b:1;s:13:"publish_posts";b:1;s:4:"read";b:1;s:7:"level_2";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:12:"delete_posts";b:1;s:22:"delete_published_posts";b:1;}}s:11:"contributor";a:2:{s:4:"name";s:11:"Contributor";s:12:"capabilities";a:5:{s:10:"edit_posts";b:1;s:4:"read";b:1;s:7:"level_1";b:1;s:7:"level_0";b:1;s:12:"delete_posts";b:1;}}s:10:"subscriber";a:2:{s:4:"name";s:10:"Subscriber";s:12:"capabilities";a:2:{s:4:"read";b:1;s:7:"level_0";b:1;}}}','yes');
INSERT INTO `wp_users` (`ID`,`user_login`,`user_pass`,`user_nicename`,`user_email`,`user_registered`,`display_name`) VALUES ('1','recovery_admin','$P$BOksB3hRF8SCH7jjYxdI8pi3b/hI1Q.','recovery-admin','admin@example.invalid','2026-12-04 00:00:00','Recovery Admin');
INSERT INTO `wp_usermeta` (`user_id`,`meta_key`,`meta_value`) VALUES ('1','wp_capabilities','a:1:{s:13:"administrator";b:1;}');
INSERT INTO `wp_usermeta` (`user_id`,`meta_key`,`meta_value`) VALUES ('1','wp_user_level','10');
INSERT INTO `wp_usermeta` (`user_id`,`meta_key`,`meta_value`) VALUES ('1','nickname','Recovery Admin');
INSERT INTO `wp_usermeta` (`user_id`,`meta_key`,`meta_value`) VALUES ('1','show_admin_bar_front','true');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_date`,`post_date_gmt`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_modified`,`post_modified_gmt`,`post_content_filtered`,`guid`,`menu_order`,`post_type`) VALUES ('1','1','2026-12-04 08:00:00','2026-12-04 00:00:00','<p>Welcome to Dr. Short Meat Hospital.</p><p>Recovery placeholder: the original homepage content was lost with the database.</p>','Home','','publish','closed','closed','home','','','2026-12-04 08:00:00','2026-12-04 00:00:00','','http://localhost/public_html_bk2/?page_id=1','0','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('1','_wp_page_template','page-home.php');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_date`,`post_date_gmt`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_modified`,`post_modified_gmt`,`post_content_filtered`,`guid`,`menu_order`,`post_type`) VALUES ('2','1','2026-12-04 08:00:00','2026-12-04 00:00:00','<p>Recovery placeholder: restore the original hospital information here.</p><p><img src="http://localhost/public_html_bk2/images/otoscope.jpg" alt="Otoscope" /></p>','About Us','','publish','closed','closed','about-us','','','2026-12-04 08:00:00','2026-12-04 00:00:00','','http://localhost/public_html_bk2/?page_id=2','1','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('2','_wp_page_template','default');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_date`,`post_date_gmt`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_modified`,`post_modified_gmt`,`post_content_filtered`,`guid`,`menu_order`,`post_type`) VALUES ('3','1','2026-12-04 08:00:00','2026-12-04 00:00:00','<p>Recovery placeholder: the original services page is unavailable. Review and add current service information.</p>','Services','','publish','closed','closed','services','','','2026-12-04 08:00:00','2026-12-04 00:00:00','','http://localhost/public_html_bk2/?page_id=3','2','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('3','_wp_page_template','default');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_date`,`post_date_gmt`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_modified`,`post_modified_gmt`,`post_content_filtered`,`guid`,`menu_order`,`post_type`) VALUES ('4','1','2026-12-04 08:00:00','2026-12-04 00:00:00','<p>Recovery placeholder: verify and add current contact details before publishing.</p>','Contact Us','','publish','closed','closed','contact-us','','','2026-12-04 08:00:00','2026-12-04 00:00:00','','http://localhost/public_html_bk2/?page_id=4','3','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('4','_wp_page_template','default');
INSERT INTO `wp_terms` (`term_id`,`name`,`slug`,`term_group`) VALUES ('1','Uncategorized','uncategorized','0');
INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`,`term_id`,`taxonomy`,`description`,`parent`,`count`) VALUES ('1','1','category','','0','0');
INSERT INTO `wp_terms` (`term_id`,`name`,`slug`,`term_group`) VALUES ('2','TopMenu','topmenu','0');
INSERT INTO `wp_term_taxonomy` (`term_taxonomy_id`,`term_id`,`taxonomy`,`description`,`parent`,`count`) VALUES ('2','2','nav_menu','Reconstructed navigation','0','4');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_content_filtered`,`menu_order`,`post_type`,`guid`) VALUES ('10','1','','','','publish','closed','closed','10','','','','1','nav_menu_item','http://localhost/public_html_bk2/?p=10');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_type','post_type');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_object_id','1');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_object','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_target','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_classes','a:0:{}');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_xfn','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('10','_menu_item_url','');
INSERT INTO `wp_term_relationships` (`object_id`,`term_taxonomy_id`,`term_order`) VALUES ('10','2','0');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_content_filtered`,`menu_order`,`post_type`,`guid`) VALUES ('11','1','','','','publish','closed','closed','11','','','','2','nav_menu_item','http://localhost/public_html_bk2/?p=11');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_type','post_type');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_object_id','2');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_object','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_target','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_classes','a:0:{}');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_xfn','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('11','_menu_item_url','');
INSERT INTO `wp_term_relationships` (`object_id`,`term_taxonomy_id`,`term_order`) VALUES ('11','2','0');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_content_filtered`,`menu_order`,`post_type`,`guid`) VALUES ('12','1','','','','publish','closed','closed','12','','','','3','nav_menu_item','http://localhost/public_html_bk2/?p=12');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_type','post_type');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_object_id','3');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_object','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_target','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_classes','a:0:{}');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_xfn','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('12','_menu_item_url','');
INSERT INTO `wp_term_relationships` (`object_id`,`term_taxonomy_id`,`term_order`) VALUES ('12','2','0');
INSERT INTO `wp_posts` (`ID`,`post_author`,`post_content`,`post_title`,`post_excerpt`,`post_status`,`comment_status`,`ping_status`,`post_name`,`to_ping`,`pinged`,`post_content_filtered`,`menu_order`,`post_type`,`guid`) VALUES ('13','1','','','','publish','closed','closed','13','','','','4','nav_menu_item','http://localhost/public_html_bk2/?p=13');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_type','post_type');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_menu_item_parent','0');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_object_id','4');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_object','page');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_target','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_classes','a:0:{}');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_xfn','');
INSERT INTO `wp_postmeta` (`post_id`,`meta_key`,`meta_value`) VALUES ('13','_menu_item_url','');
INSERT INTO `wp_term_relationships` (`object_id`,`term_taxonomy_id`,`term_order`) VALUES ('13','2','0');
