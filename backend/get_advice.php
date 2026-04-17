<?php
require_once 'config.php';

// Handle GET request
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $category = $_GET['category'] ?? '';
    
    try {
        if (empty($category)) {
            // Get all advice
            $stmt = $conn->prepare("SELECT id, category, title, message, action_step, mood_level FROM advice WHERE is_active = 1 ORDER BY RAND()");
            $stmt->execute();
        } else {
            // Get advice by category
            $stmt = $conn->prepare("SELECT id, category, title, message, action_step, mood_level FROM advice WHERE category = ? AND is_active = 1 ORDER BY RAND() LIMIT 1");
            $stmt->bind_param("s", $category);
            $stmt->execute();
        }
        
        $result = $stmt->get_result();
        $advice = [];
        
        while ($row = $result->fetch_assoc()) {
            $advice[] = $row;
        }
        
        if (!empty($advice)) {
            echo json_encode([
                'success' => true,
                'message' => 'Advice retrieved successfully',
                'data' => $advice
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'message' => 'No advice found for this category'
            ]);
        }
    } catch (Exception $e) {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Only GET method allowed']);
}
?>
