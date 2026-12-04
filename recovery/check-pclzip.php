<?php
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
error_reporting(E_ALL & ~E_DEPRECATED);
set_error_handler(function ($severity, $message) {
    if (error_reporting() & $severity) { throw new Exception($message); }
});
require dirname(__DIR__) . '/wp-admin/includes/class-pclzip.php';
$zip = new PclZip(__DIR__ . '/pclzip-check.zip');
$files = $zip->extract(PCLZIP_OPT_EXTRACT_AS_STRING);
if (!is_array($files) || count($files) !== 2 || $files[0]['content'] !== '' || $files[1]['content'] !== 'zip works') {
    throw new Exception('ZIP extraction failed: ' . $zip->errorInfo(true));
}
echo "PASS: empty and nonempty ZIP entries extracted without warnings.\n";
