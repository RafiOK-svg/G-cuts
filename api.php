<?php
declare(strict_types=1);
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
require __DIR__ . '/config.php';
function out(array $data, int $status=200): never {
 http_response_code($status); echo json_encode($data, JSON_UNESCAPED_UNICODE|JSON_INVALID_UTF8_SUBSTITUTE); exit;
}
try {
 $pdo = new PDO('mysql:host='.DB_HOST.';dbname='.DB_NAME.';charset=utf8mb4', DB_USER, DB_PASS, [
  PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION,
  PDO::ATTR_DEFAULT_FETCH_MODE=>PDO::FETCH_ASSOC,
  PDO::ATTR_EMULATE_PREPARES=>false
 ]);
} catch (Throwable $e) {
 out(['ok'=>false,'error'=>'Gagal konek MySQL. Pastikan MySQL aktif dan schema.sql sudah diimpor. Detail: '.$e->getMessage()], 500);
}
$body=json_decode(file_get_contents('php://input'), true) ?? [];
$action=$body['action'] ?? '';
if ($action==='health') {
 try { $pdo->query('SELECT 1 FROM services LIMIT 1'); out(['ok'=>true,'ready'=>true]); }
 catch(Throwable $e) { out(['ok'=>true,'ready'=>false]); }
}
if ($action==='query' || $action==='exec') {
 $sql=(string)($body['sql'] ?? '');
 $params=$body['params'] ?? [];
 if ($sql==='') out(['ok'=>false,'error'=>'SQL kosong'],400);
 // Convert SQLite concatenation expression used by old UI to MySQL CONCAT for reminder log.
 $sql=str_replace('booking_status="Pending"', "booking_status='Pending'", $sql);
 $sql=str_replace('booking_status="Completed"', "booking_status='Completed'", $sql);
 try {
  $st=$pdo->prepare($sql); $st->execute(array_values($params));
  if ($action==='query') out(['ok'=>true,'rows'=>$st->fetchAll()]);
  out(['ok'=>true,'affected'=>$st->rowCount(),'insert_id'=>(int)$pdo->lastInsertId()]);
 } catch(Throwable $e) { out(['ok'=>false,'error'=>'MySQL: '.$e->getMessage()],400); }
}
if ($action==='reset') {
 try {
  $pdo->beginTransaction();
  $pdo->exec('DELETE FROM reminder_log');
  $pdo->exec('DELETE FROM reminders');
  $pdo->exec('DELETE FROM booking_details');
  $pdo->exec('DELETE FROM bookings');
  $pdo->exec('DELETE FROM customers');
  $pdo->exec('ALTER TABLE reminder_log AUTO_INCREMENT=1');
  $pdo->exec('ALTER TABLE reminders AUTO_INCREMENT=1');
  $pdo->exec('ALTER TABLE booking_details AUTO_INCREMENT=1');
  $pdo->exec('ALTER TABLE bookings AUTO_INCREMENT=1');
  $pdo->exec('ALTER TABLE customers AUTO_INCREMENT=1');
  $pdo->commit(); out(['ok'=>true]);
 } catch(Throwable $e) { if($pdo->inTransaction())$pdo->rollBack(); out(['ok'=>false,'error'=>$e->getMessage()],400); }
}
out(['ok'=>false,'error'=>'Action tidak dikenal'],400);
