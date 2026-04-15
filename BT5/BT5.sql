-- Tạo bảng Ví điện tử
CREATE TABLE Wallets (
    wallet_id INT PRIMARY KEY,
    user_id INT NOT NULL,      
    balance DECIMAL(15, 2) DEFAULT 0, 
    
    CONSTRAINT UC_User_Wallet UNIQUE (user_id), --  Đảm bảo mỗi khách chỉ có 1 ví
    CONSTRAINT CHK_Balance_Positive CHECK (balance >= 0) --  Chặn đứng rủi ro số dư âm
);

-- Tạo bảng Lịch sử giao dịch
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    wallet_id INT NOT NULL, 
    transaction_type VARCHAR(20) NOT NULL, 
    amount DECIMAL(15, 2) NOT NULL,
    transaction_status VARCHAR(20) DEFAULT 'PENDING', -- Trạng thái mặc định là đang xử lý
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, -- Lưu thời điểm giao dịch tự động
    
    -- Ràng buộc khóa ngoại
    FOREIGN KEY (wallet_id) REFERENCES Wallets(wallet_id),
    
    -- Chặn rủi ro nhập số tiền giao dịch bằng 0 hoặc âm
    CONSTRAINT CHK_Transaction_Amount CHECK (amount > 0)
);