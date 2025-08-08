<?php
header('Content-Type: application/json');
require_once '../connection.php';

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405); // Method Not Allowed
    echo json_encode(['error' => 'Only GET method allowed']);
    exit;
}

$stmt = $pdo->query("
    SELECT posts.*, 
        (SELECT COUNT(*) FROM comments WHERE comments.post_id = posts.id) AS comment_count 
    FROM posts 
    ORDER BY created_at DESC
");
echo json_encode($stmt->fetchAll(PDO::FETCH_ASSOC));
?>
