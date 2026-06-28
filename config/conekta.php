<?php
require_once __DIR__ . '/env.php';

if (!defined('CONEKTA_PRIVATE_KEY')) {
    define('CONEKTA_PRIVATE_KEY', (string) env_value('CONEKTA_PRIVATE_KEY', ''));
}
if (!defined('CONEKTA_PUBLIC_KEY')) {
    define('CONEKTA_PUBLIC_KEY', (string) env_value('CONEKTA_PUBLIC_KEY', ''));
}
if (!defined('CONEKTA_ACCEPT')) {
    define('CONEKTA_ACCEPT', (string) env_value('CONEKTA_API_ACCEPT', 'application/vnd.conekta-v2.2.0+json'));
}

function conekta_is_configured(): bool {
    return CONEKTA_PRIVATE_KEY !== '';
}
