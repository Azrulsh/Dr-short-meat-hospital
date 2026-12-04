<?php
// Offline generator: never connects to or modifies a database.
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
function is_multisite() { return false; }
function __($s) { return $s; }
function _x($s, $context) { return $s; }
class SchemaContext {
    public $charset = 'utf8mb4', $collate = 'utf8mb4_unicode_ci';
    public function __get($name) { return 'wp_' . $name; }
    public function get_charset_collate() { return 'DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci'; }
}
class RecoveryRole {
    public $name, $capabilities = array();
    public function __construct($name) { $this->name = $name; }
    public function add_cap($cap, $grant = true) { $this->capabilities[$cap] = $grant; }
}
$roles = array();
function add_role($slug, $name) { global $roles; $roles[$slug] = new RecoveryRole($name); }
function get_role($slug) { global $roles; return $roles[$slug]; }
$wpdb = new SchemaContext();
require dirname(__DIR__) . '/wp-includes/version.php';
require dirname(__DIR__) . '/wp-admin/includes/schema.php';
populate_roles();
$roleData = array();
foreach ($roles as $slug => $role) { $roleData[$slug] = array('name' => $role->name, 'capabilities' => $role->capabilities); }
// Read the default options directly from this project's own WordPress version.
$source = file_get_contents(dirname(__DIR__) . '/wp-admin/includes/schema.php');
$start = strpos($source, '$options = array(');
$end = strpos($source, "\n\t);", $start) + strlen("\n\t);");
$guessurl = 'http://localhost/public_html_bk2';
$template = $stylesheet = 'longskinclinic';
$gmt_offset = 8; $timezone_string = 'Asia/Kuala_Lumpur'; $uploads_use_yearmonth_folders = 1;
eval(substr($source, $start, $end - $start));
$options = array_merge($options, array(
    'blogname' => 'Dr. Short Meat Hospital', 'blogdescription' => '',
    'admin_email' => 'admin@example.invalid', 'blog_public' => 0,
    'show_on_front' => 'page', 'page_on_front' => 1,
    'default_comment_status' => 'closed', 'default_ping_status' => 'closed',
    'initial_db_version' => $wp_db_version, 'wp_user_roles' => $roleData
));
function quoteSql($value) {
    if (is_array($value)) { $value = serialize($value); }
    return "'" . str_replace(array('\\', "'", "\r", "\n", "\0"), array('\\\\', "\\'", '\\r', '\\n', '\\0'), (string)$value) . "'";
}
$sql = "-- Reconstructed seed, not a recovery of the lost database.\n-- Import into an EMPTY database only. No DROP statements.\n-- Target database name from wp-config.php: wpdb\n-- Local URL: http://localhost/public_html_bk2\nSET NAMES utf8mb4;\nSET SESSION sql_mode = 'NO_AUTO_VALUE_ON_ZERO';\n\n" . $wp_queries . "\n";
function insertRow($table, $row) {
    global $sql;
    $sql .= 'INSERT INTO `' . $table . '` (`' . implode('`,`', array_keys($row)) . '`) VALUES (' . implode(',', array_map('quoteSql', array_values($row))) . ");\n";
}
foreach ($options as $key => $value) { insertRow('wp_options', array('option_name' => $key, 'option_value' => $value, 'autoload' => 'yes')); }
$password = 'Local-' . bin2hex(random_bytes(12));
require dirname(__DIR__) . '/wp-includes/class-phpass.php';
$hasher = new PasswordHash(8, true);
insertRow('wp_users', array('ID'=>1, 'user_login'=>'recovery_admin', 'user_pass'=>$hasher->HashPassword($password), 'user_nicename'=>'recovery-admin', 'user_email'=>'admin@example.invalid', 'user_registered'=>'2026-12-04 00:00:00', 'display_name'=>'Recovery Admin'));
foreach (array('wp_capabilities'=>array('administrator'=>true), 'wp_user_level'=>10, 'nickname'=>'Recovery Admin', 'show_admin_bar_front'=>'true') as $key=>$value) { insertRow('wp_usermeta', array('user_id'=>1,'meta_key'=>$key,'meta_value'=>$value)); }
$pages = array(
    array('Home', 'home', '<p>Welcome to Dr. Short Meat Hospital.</p><p>Recovery placeholder: the original homepage content was lost with the database.</p>'),
    array('About Us', 'about-us', '<p>Recovery placeholder: restore the original hospital information here.</p><p><img src="' . $guessurl . '/images/otoscope.jpg" alt="Otoscope" /></p>'),
    array('Services', 'services', '<p>Recovery placeholder: the original services page is unavailable. Review and add current service information.</p>'),
    array('Contact Us', 'contact-us', '<p>Recovery placeholder: verify and add current contact details before publishing.</p>')
);
foreach ($pages as $i=>$page) {
    $id = $i + 1;
    insertRow('wp_posts', array('ID'=>$id,'post_author'=>1,'post_date'=>'2026-12-04 08:00:00','post_date_gmt'=>'2026-12-04 00:00:00','post_content'=>$page[2],'post_title'=>$page[0],'post_excerpt'=>'','post_status'=>'publish','comment_status'=>'closed','ping_status'=>'closed','post_name'=>$page[1],'to_ping'=>'','pinged'=>'','post_modified'=>'2026-12-04 08:00:00','post_modified_gmt'=>'2026-12-04 00:00:00','post_content_filtered'=>'','guid'=>$guessurl.'/?page_id='.$id,'menu_order'=>$i,'post_type'=>'page'));
    insertRow('wp_postmeta', array('post_id'=>$id,'meta_key'=>'_wp_page_template','meta_value'=>$id===1?'page-home.php':'default'));
}
insertRow('wp_terms', array('term_id'=>1,'name'=>'Uncategorized','slug'=>'uncategorized','term_group'=>0));
insertRow('wp_term_taxonomy', array('term_taxonomy_id'=>1,'term_id'=>1,'taxonomy'=>'category','description'=>'','parent'=>0,'count'=>0));
insertRow('wp_terms', array('term_id'=>2,'name'=>'TopMenu','slug'=>'topmenu','term_group'=>0));
insertRow('wp_term_taxonomy', array('term_taxonomy_id'=>2,'term_id'=>2,'taxonomy'=>'nav_menu','description'=>'Reconstructed navigation','parent'=>0,'count'=>4));
foreach ($pages as $i=>$page) {
    $id = 10 + $i;
    insertRow('wp_posts', array('ID'=>$id,'post_author'=>1,'post_content'=>'','post_title'=>'','post_excerpt'=>'','post_status'=>'publish','comment_status'=>'closed','ping_status'=>'closed','post_name'=>(string)$id,'to_ping'=>'','pinged'=>'','post_content_filtered'=>'','menu_order'=>$i+1,'post_type'=>'nav_menu_item','guid'=>$guessurl.'/?p='.$id));
    foreach (array('_menu_item_type'=>'post_type','_menu_item_menu_item_parent'=>'0','_menu_item_object_id'=>(string)($i+1),'_menu_item_object'=>'page','_menu_item_target'=>'','_menu_item_classes'=>array(),'_menu_item_xfn'=>'','_menu_item_url'=>'') as $key=>$value) { insertRow('wp_postmeta', array('post_id'=>$id,'meta_key'=>$key,'meta_value'=>$value)); }
    insertRow('wp_term_relationships', array('object_id'=>$id,'term_taxonomy_id'=>2,'term_order'=>0));
}
file_put_contents(__DIR__ . '/drlongsk_wordpress.sql', $sql);
file_put_contents(__DIR__ . '/LOCAL-LOGIN.txt', "LOCAL RECOVERY ONLY\nURL: $guessurl/wp-login.php\nUsername: recovery_admin\nPassword: $password\nChange this password and admin email after login. Keep this file private and remove before hosting.\n");
echo 'Generated SQL: ' . strlen($sql) . " bytes; 12 tables; " . count($options) . " options; 4 pages; TopMenu; administrator.\n";
