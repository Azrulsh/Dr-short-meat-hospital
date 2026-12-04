<?php
if (PHP_SAPI !== 'cli') { http_response_code(403); exit; }
foreach (array('https://api.wordpress.org/core/version-check/1.7/', 'https://downloads.wordpress.org/release/wordpress-7.1.5-new-bundled.zip') as $url) {
    $handle = curl_init($url);
    curl_setopt_array($handle, array(
        CURLOPT_CAINFO => dirname(__DIR__) . '/wp-includes/certificates/ca-bundle.crt',
        CURLOPT_SSL_VERIFYPEER => true,
        CURLOPT_SSL_VERIFYHOST => 2,
        CURLOPT_NOBODY => true,
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_TIMEOUT => 25,
    ));
    curl_exec($handle);
    echo parse_url($url, PHP_URL_HOST) . ': HTTP ' . curl_getinfo($handle, CURLINFO_HTTP_CODE)
        . '; TLS verification ' . curl_getinfo($handle, CURLINFO_SSL_VERIFYRESULT)
        . '; error: ' . (curl_error($handle) ?: 'none') . PHP_EOL;
    curl_close($handle);
}
