<?php
require_once 'config.php';

// Handle GET request
if ($_SERVER['REQUEST_METHOD'] === 'GET') {
    $type = $_GET['type'] ?? '';
    
    try {
        if (empty($type)) {
            // Get all support messages
            $stmt = $conn->prepare("SELECT id, title, message, type, priority_level FROM support_messages WHERE is_active = 1 ORDER BY RAND()");
            $stmt->execute();
        } else {
            // Get messages by type
            $stmt = $conn->prepare("SELECT id, title, message, type, priority_level FROM support_messages WHERE type = ? AND is_active = 1 ORDER BY RAND() LIMIT 1");
            $stmt->bind_param("s", $type);
            $stmt->execute();
        }
        
        $result = $stmt->get_result();
        $messages = [];
        
        while ($row = $result->fetch_assoc()) {
            $messages[] = $row;
        }
        
        if (!empty($messages)) {
            echo json_encode([
                'success' => true,
                'message' => 'Support messages retrieved successfully',
                'data' => $messages
            ]);
        } else {
            echo json_encode([
                'success' => false,
                'message' => 'No support messages found'
            ]);
        }
    } catch (Exception $e) {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Only GET method allowed']);
}
?>
