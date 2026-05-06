create database IT202_SS5_VDCS_db;
use IT202_SS5_VDCS_db;

/* Bộ lọc này nhận tham số min_trust_score từ cấu hình hệ thống. Điều gì xảy ra nếu Admin nhập nhầm min_trust_score là số âm (VD: -10)?
khi nhập số âm thì gây ra lỗi vì đã có ràng buộc để trust_score nằm trong khoảng 0 -> 100 */

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(255) NOT NULL,
    phone VARCHAR(15) NOT NULL UNIQUE,
    
    status ENUM('AVAILABLE', 'BUSY', 'OFFLINE', 'BLOCKED') NOT NULL,
    
    trust_score INT NOT NULL 
        CHECK (trust_score >= 0 AND trust_score <= 100),
    
    distance_km DECIMAL(5,2) NOT NULL 
        CHECK (distance_km >= 0),
    
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

select * 
from Drivers
where status = 'AVAILABLE'
	and trust_score >= 80
order by distance_km asc, trust_score desc;