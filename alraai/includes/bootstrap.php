<?php
require_once __DIR__.'/../config.php';
if (session_status() !== PHP_SESSION_ACTIVE) session_start();
try {
 $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION, PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC]);
} catch (Throwable $e) { http_response_code(500); die('تعذر الاتصال بقاعدة البيانات. تحقق من إعدادات config.php.'); }
function h($v){return htmlspecialchars((string)$v, ENT_QUOTES|ENT_SUBSTITUTE, 'UTF-8');}
function logged_in(){return !empty($_SESSION['uid']);}
function admin(){return logged_in() && ($_SESSION['role']??'')==='admin';}
function require_login(){if(!logged_in()){header('Location: /alraai/login.php');exit;}}
function require_admin(){if(!admin()){http_response_code(403);die('غير مصرح لك بالوصول إلى هذه الصفحة.');}}
function csrf(){if(empty($_SESSION['csrf']))$_SESSION['csrf']=bin2hex(random_bytes(32));return $_SESSION['csrf'];}
function csrf_check(){if(!hash_equals($_SESSION['csrf']??'', $_POST['csrf']??'')){http_response_code(403);die('طلب غير صالح.');}}
function flash($msg){$_SESSION['flash']=$msg;}
function getflash(){ $m=$_SESSION['flash']??''; unset($_SESSION['flash']); return $m; }
function redirect($url){header('Location: '.$url);exit;}
?>
