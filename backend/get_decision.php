<?php
require_once 'config.php';

// Handle POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    $situation = $data['situation'] ?? '';
    
    if (empty($situation)) {
        echo json_encode(['success' => false, 'message' => 'Situation description is required']);
        exit;
    }
    
    try {
        // Extract keywords from situation
        $keywords = ['study', 'work', 'relationship', 'health', 'money', 'career', 'family', 'friends'];
        $matchedKeyword = '';
        
        foreach ($keywords as $keyword) {
            if (stripos($situation, $keyword) !== false) {
                $matchedKeyword = $keyword;
                break;
            }
        }
        
        if (!empty($matchedKeyword)) {
            // Get specific decision based on keyword
            $stmt = $conn->prepare("SELECT keyword, situation, response, explanation, confidence_level, recommended_action FROM decisions WHERE keyword = ? AND is_active = 1 ORDER BY RAND() LIMIT 1");
            $stmt->bind_param("s", $matchedKeyword);
        } else {
            // Get general decision
            $stmt = $conn->prepare("SELECT keyword, situation, response, explanation, confidence_level, recommended_action FROM decisions WHERE is_active = 1 ORDER BY RAND() LIMIT 1");
        }
        
        $stmt->execute();
        $result = $stmt->get_result();
        
        if ($result->num_rows === 1) {
            $decision = $result->fetch_assoc();
            echo json_encode([
                'success' => true,
                'message' => 'Decision analysis completed',
                'data' => $decision
            ]);
        } else {
            // Default response if no match found
            echo json_encode([
                'success' => true,
                'message' => 'Decision analysis completed',
                'data' => [
                    'keyword' => 'general',
                    'situation' => $situation,
                    'response' => 'Start with a small step',
                    'explanation' => 'Small actions build momentum and reduce overthinking',
                    'confidence_level' => 75,
                    'recommended_action' => 'Take the first small action right now'
                ]
            ]);
        }
    } catch (Exception $e) {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Only POST method allowed']);
}
?>
