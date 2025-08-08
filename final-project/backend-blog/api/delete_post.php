<?php
header('Content-Type: application/json');
require_once '../connection.php';

if ($_SERVER['REQUEST_METHOD'] !== 'DELETE') {
    http_response_code(405);
    echo json_encode(['error' => 'Only DELETE method allowed']);
    exit;
}


$data = json_decode(file_get_contents("php://input"), true);
$post_id = $data['id'] ?? null;

if (!$post_id) {
    echo json_encode(['error' => 'Post ID required']);
    exit;
}

// Optional: Delete comments associated with the post
$pdo->prepare("DELETE FROM comments WHERE post_id = ?")->execute([$post_id]);

$stmt = $pdo->prepare("DELETE FROM posts WHERE id = ?");
$deleted = $stmt->execute([$post_id]);

echo json_encode(['success' => $deleted]);
?>
