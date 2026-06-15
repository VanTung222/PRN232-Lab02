-- 1. Tạo Database CosmeticsDB
CREATE DATABASE CosmeticsDB;
GO

USE CosmeticsDB;
GO

-- 2. Tạo bảng SystemAccount (Quản lý tài khoản hệ thống)
CREATE TABLE SystemAccount (
    AccountID INT PRIMARY KEY IDENTITY(1,1),
    AccountPassword NVARCHAR(100) NOT NULL,
    EmailAddress NVARCHAR(100) NOT NULL UNIQUE,
    AccountNote NVARCHAR(250) NULL,
    -- Role: Administrator=1; Manager=2; Staff=3; Member=4
    Role INT NOT NULL CHECK (Role IN (1, 2, 3, 4)) 
);
GO

-- 3. Tạo bảng CosmeticCategory (Danh mục mỹ phẩm)
CREATE TABLE CosmeticCategory (
    CategoryID INT PRIMARY KEY IDENTITY(1,1),
    CategoryName NVARCHAR(100) NOT NULL,
    UsagePurpose NVARCHAR(250) NULL,      -- Mục đích sử dụng (vd: moisturizing, coverage)
    FormulationType NVARCHAR(100) NULL     -- Loại công thức (vd: liquid, cream, powder, gel)
);
GO

-- 4. Tạo bảng CosmeticInformation (Thông tin sản phẩm mỹ phẩm)
CREATE TABLE CosmeticInformation (
    CosmeticID INT PRIMARY KEY IDENTITY(1,1),
    CosmeticName NVARCHAR(150) NOT NULL,
    SkinType NVARCHAR(100) NULL,           -- Loại da phù hợp (vd: oily, dry, sensitive)
    ExpirationDate DATE NULL,              -- Ngày hết hạn
    CosmeticSize NVARCHAR(50) NULL,         -- Kích thước/Thể tích (vd: 30ml, 15g)
    DollarPrice DECIMAL(18, 2) NOT NULL,   -- Giá bán lẻ (DollarPrice tương ứng Price)
    CategoryID INT NOT NULL,
    
    -- Tạo khóa ngoại liên kết tới bảng CosmeticCategory như trong sơ đồ image_f393db.png
    CONSTRAINT FK_CosmeticInformation_CosmeticCategory 
        FOREIGN KEY (CategoryID) REFERENCES CosmeticCategory(CategoryID)
        ON DELETE CASCADE
);
GO

-- 5. Chèn dữ liệu mẫu (Optional - Để test thử nghiệm Lab)
-- Chèn tài khoản mẫu theo phân quyền
INSERT INTO SystemAccount (AccountPassword, EmailAddress, AccountNote, Role) VALUES
('admin123', 'admin@cosmetics.com', 'Full access administrator', 1),
('staff123', 'staff@cosmetics.com', 'Search only staff member', 3),
('member123', 'member@cosmetics.com', 'Search only customer member', 4);

-- Chèn danh mục mẫu
INSERT INTO CosmeticCategory (CategoryName, UsagePurpose, FormulationType) VALUES
(N'Skincare', N'Moisturizing and hydrating', N'Cream'),
(N'Makeup', N'Coverage and enhancing', N'Liquid'),
(N'Haircare', N'Cleansing and repairing', N'Gel');

-- Chèn sản phẩm mẫu
INSERT INTO CosmeticInformation (CosmeticName, SkinType, ExpirationDate, CosmeticSize, DollarPrice, CategoryID) VALUES
(N'Hydrating Water Cream', N'Dry, Combination', '2028-12-31', N'50ml', 25.50, 1),
(N'Matte Liquid Foundation', N'Oily', '2027-06-15', N'30ml', 32.00, 2),
(N'Aloe Vera Soothing Gel', N'Sensitive, All types', '2028-01-20', N'300ml', 12.99, 1);
GO