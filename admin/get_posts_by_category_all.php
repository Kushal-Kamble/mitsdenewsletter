<?php
// admin/get_posts_by_category_all.php
require_once "../config.php";

$cat_id = intval($_GET['cat_id'] ?? 0);
$posts = [];

if ($cat_id > 0) {
    $sql = "SELECT id, title, post_date 
            FROM posts 
            WHERE category_id = ? AND status = 'published'
            ORDER BY id DESC";
    $stmt = $conn->prepare($sql);
    $stmt->bind_param("i", $cat_id);
    $stmt->execute();
    $res = $stmt->get_result();

    while ($row = $res->fetch_assoc()) {
        $pid = (int)$row['id'];
        $is_used = 0;

        // check if used in single-newsletter links (simple LIKE)
        $q1 = $conn->query("SELECT id FROM newsletter_master WHERE links LIKE '%\"post_id\":{$pid}%' LIMIT 1");
        if ($q1 && $q1->num_rows > 0) {
            $is_used = 1;
        } else {
            // check in multi-newsletter JSON (simple LIKE for post_id)
            $q2 = $conn->query("SELECT id FROM newsletter_master_all WHERE multi_content LIKE '%\"post_id\":{$pid}%' LIMIT 1");
            if ($q2 && $q2->num_rows > 0) {
                $is_used = 1;
            }
        }

        $posts[] = [
            'id' => $pid,
            'title' => $row['title'],
            'post_date' => $row['post_date'],
            'is_used' => $is_used
        ];
    }
}

header('Content-Type: application/json');
echo json_encode($posts);
exit;
