<?php
// Run this one-time helper from a local PHP server, then DELETE this file.
require_once __DIR__.'/includes/bootstrap.php';
$email='admin@example.com';$name='مسؤول النظام';$password='ChangeThisAdminPassword!';
$s=$pdo->prepare("INSERT INTO users(name,email,password_hash,role) VALUES(?,?,?,'admin') ON DUPLICATE KEY UPDATE role='admin'");$s->execute([$name,$email,password_hash($password,PASSWORD_DEFAULT)]);
echo 'Admin account provisioned. Login: admin@example.com / ChangeThisAdminPassword! — change credentials and delete this file immediately.';
