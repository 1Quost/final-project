<?php
header('Content-Type: application/json');
require_once '../connection.php';

if ($_SERVER['REQUEST_METHOD'] !== 'PUT') {
    http_response_code(405);
    echo json_encode(['error' => 'Only PUT method allowed']);
    exit;
}


$data = json_decode(file_get_contents("php://input"), true);
$comment_id = $data['id'] ?? null;
$content = $data['content'] ?? null;

if (!$comment_id || !$content) {
    echo json_encode(['error' => 'Comment ID and new content required']);
    exit;
}

$stmt = $pdo->prepare("UPDATE comments SET content = ? WHERE id = ?");
$updated = $stmt->execute([$content, $comment_id]);

echo json_encode(['success' => $updated]);
?>
