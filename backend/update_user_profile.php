<?php
require_once 'config.php';

// Handle POST request
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $data = json_decode(file_get_contents('php://input'), true);
    
    $userId = $data['user_id'] ?? '';
    $fullName = $data['full_name'] ?? null;
    $phone = $data['phone'] ?? null;
    $bio = $data['bio'] ?? null;
    $address = $data['address'] ?? null;
    $city = $data['city'] ?? null;
    $birthdate = $data['birthdate'] ?? null;
    
    if (empty($userId)) {
        echo json_encode(['success' => false, 'message' => 'User ID is required']);
        exit;
    }
    
    try {
        // Check if user exists
        $stmt = $conn->prepare("SELECT id FROM users WHERE id = ? AND is_active = 1");
        $stmt->bind_param("i", $userId);
        $stmt->execute();
        $result = $stmt->get_result();
        
        if ($result->num_rows === 0) {
            echo json_encode(['success' => false, 'message' => 'User not found']);
            exit;
        }
        
        // Build dynamic update query
        $updateFields = [];
        $types = "";
        $values = [];
        
        $fields = [
            'full_name' => $fullName,
            'phone' => $phone,
            'bio' => $bio,
            'address' => $address,
            'city' => $city,
            'birthdate' => $birthdate
        ];
        
        foreach ($fields as $key => $value) {
            if ($value !== null && $value !== '') {
                $updateFields[] = "$key = ?";
                $types .= "s";
                $values[] = $value;
            }
        }
        
        if (empty($updateFields)) {
            echo json_encode(['success' => false, 'message' => 'At least one field to update is required']);
            exit;
        }
        
        $sql = "UPDATE users SET " . implode(", ", $updateFields) . " WHERE id = ?";
        $types .= "i";
        $values[] = $userId;
        
        $stmt = $conn->prepare($sql);
        $stmt->bind_param($types, ...$values);
        
        if ($stmt->execute()) {
            // Fetch updated user
            $stmt = $conn->prepare("SELECT id, full_name, email, phone, bio, address, city, birthdate FROM users WHERE id = ?");
            $stmt->bind_param("i", $userId);
            $stmt->execute();
            $user = $stmt->get_result()->fetch_assoc();

            echo json_encode([
                'success' => true,
                'message' => 'Profile updated successfully',
                'user' => $user
            ]);
        } else {
            echo json_encode(['success' => false, 'message' => 'Failed to update profile']);
        }
    } catch (Exception $e) {
        echo json_encode(['success' => false, 'message' => 'Database error: ' . $e->getMessage()]);
    }
} else {
    echo json_encode(['success' => false, 'message' => 'Only POST method allowed']);
}
?>
