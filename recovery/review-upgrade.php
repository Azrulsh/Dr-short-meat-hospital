<?php
// Read-only application checks; CLI only, never an HTTP admin bypass.
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
$_SERVER['HTTP_HOST'] = 'localhost';
$_SERVER['REQUEST_METHOD'] = 'GET';
$_SERVER['SERVER_PROTOCOL'] = 'HTTP/1.1';
$_SERVER['REQUEST_URI'] = '/public_html_bk2/';
define('WP_ADMIN', true);
require dirname(__DIR__) . '/wp-load.php';
require_once ABSPATH . 'wp-admin/includes/admin.php';
require_once ABSPATH . 'wp-admin/includes/dashboard.php';
wp_set_current_user(1);
error_reporting(E_ALL);
$warnings = array();
set_error_handler(function ($severity, $message, $file, $line) use (&$warnings) {
    if (error_reporting() & $severity) { $warnings[] = basename($file) . ':' . $line . ' ' . $message; }
    return true;
});
$comments = get_comments(array('number' => 5, 'status' => 'all'));
echo 'Comment query: ' . count($comments) . " result(s)\n";
ob_start();
wp_dashboard_site_activity();
$activity = ob_get_clean();
echo 'Activity widget rendered: ' . strlen($activity) . " bytes\n";
echo 'Warnings captured: ' . count($warnings) . "\n";
foreach ($warnings as $warning) { echo $warning . "\n"; }
