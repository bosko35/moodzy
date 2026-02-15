<?php
session_start();
if (isset($_GET['set'])) {
    $_SESSION['val'] = 'PHP Session Working';
    echo 'Set done. ID: ' . session_id();
} else {
    echo 'Value: ' . (isset($_SESSION['val']) ? $_SESSION['val'] : 'Not Found');
}
