<?php

$fp = fopen('input.txt', 'r');
$buf = fread($fp, filesize('input.txt'));
$lines = explode("\n", $buf);
$counter = [];
foreach ($lines as $line) {
    $num = (int) $line;
    $counter[$num] = ($counter[$num] ?? 0) + 1;
}
arsort($counter);
$first_three = array_keys(array_slice($counter, 0, 3, true));
$product = 1;
foreach ($first_three as $key) {
    $product *= $key;
}
echo $product . "\n";
fclose($fp);
