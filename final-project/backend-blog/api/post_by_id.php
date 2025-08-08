<?php
header('Content-Type: application/json');
require_once '../connection.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode(['error' => 'Only GET method allowed']);
    exit;
}

$data = json_decode(file_get_contents("php://input"), true);
$id = $data['id'] ?? null;

if (!$id) {
    echo json_encode(['error' => 'Post ID required']);
    exit;
}

$stmt = $pdo->prepare("SELECT * FROM posts WHERE id = ?");
$stmt->execute([$id]);
$post = $stmt->fetch(PDO::FETCH_ASSOC);

$comments = $pdo->prepare("
    SELECT * FROM comments 
    WHERE post_id = ? 
    ORDER BY created_at DESC 
    LIMIT 15
");
$comments->execute([$id]);

$post['comments'] = $comments->fetchAll(PDO::FETCH_ASSOC);
echo json_encode($post);
?>
