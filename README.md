# 🛒 SQL Practice - E-commerce Analytics

Dự án thực hành SQL với dữ liệu E-commerce, bao gồm 15 câu hỏi từ cơ bản đến nâng cao.

## 📊 Mô tả Database

Dự án sử dụng 4 bảng dữ liệu chính:

### 1️⃣ customers (Khách hàng)
| Field | Ý nghĩa |
|-------|---------|
| customer_id | ID khách hàng (Primary Key) |
| gender | Giới tính |
| city | Thành phố |
| created_at | Ngày tạo tài khoản |

### 2️⃣ orders (Đơn hàng)
| Field | Ý nghĩa |
|-------|---------|
| order_id | Mã đơn hàng (Primary Key) |
| customer_id | Mã khách hàng (Foreign Key) |
| order_date | Ngày đặt hàng |
| status | Trạng thái (delivered/cancelled/refunded) |
| total_amount | Tổng tiền đơn hàng |

### 3️⃣ order_items (Chi tiết đơn hàng)
| Field | Ý nghĩa |
|-------|---------|
| item_id | ID chi tiết đơn (Primary Key) |
| order_id | Mã đơn hàng (Foreign Key) |
| product_id | Mã sản phẩm (Foreign Key) |
| price | Giá sản phẩm |
| quantity | Số lượng |

### 4️⃣ products (Sản phẩm)
| Field | Ý nghĩa |
|-------|---------|
| product_id | Mã sản phẩm (Primary Key) |
| category | Danh mục |
| brand | Thương hiệu |

## 🎯 Cấu trúc bài test

| Level | Kiểu bài | Mục tiêu | Số câu |
|-------|----------|----------|--------|
| **Basic** | SELECT – WHERE – JOIN | Test nền tảng | 4 câu |
| **Intermediate** | GROUP BY – Aggregation – HAVING | Test tư duy phân tích | 4 câu |
| **Advanced** | Window Function | Test năng lực DA thực chiến | 4 câu |
| **Expert** | CTE – Subquery – Case | Test tư duy logic & xử lý nghiệp vụ | 3 câu |

## 🚀 Hướng dẫn sử dụng

### Bước 1: Tạo Database
```sql
-- Chạy file schema để tạo các bảng
source schema/schema.sql;
```

### Bước 2: Import dữ liệu mẫu
```sql
-- Chạy file sample data để thêm dữ liệu
source schema/sample_data.sql;
```

### Bước 3: Thực hành
Làm các bài tập theo thứ tự:
1. `queries/level_1_basic.sql` - Câu 1-4
2. `queries/level_2_intermediate.sql` - Câu 5-8
3. `queries/level_3_advanced.sql` - Câu 9-12
4. `queries/level_4_expert.sql` - Câu 13-15

## 📁 Cấu trúc thư mục

```
sql_practice/
├── README.md                          # Tài liệu hướng dẫn
├── schema/
│   ├── schema.sql                     # Định nghĩa bảng
│   └── sample_data.sql                # Dữ liệu mẫu
└── queries/
    ├── level_1_basic.sql              # Câu 1-4: Basic
    ├── level_2_intermediate.sql       # Câu 5-8: Intermediate
    ├── level_3_advanced.sql           # Câu 9-12: Advanced
    └── level_4_expert.sql             # Câu 13-15: Expert
```

## 💡 Tips

- Đọc kỹ yêu cầu đề bài trước khi viết query
- Test query với dữ liệu mẫu để kiểm tra kết quả
- Chú ý performance khi làm việc với dữ liệu lớn
- Sử dụng EXPLAIN để hiểu execution plan

## 📝 License

MIT License - Free to use for learning purposes
