------ bài 1 -------

create database QuanLyThuVien;

create table tac_gia (
ma_tac_gia int primary key auto_increment,
ten_tac_gia varchar(100) not null,
quoc_tich varchar(50)
);

create table doc_gia (
ma_doc_gia int primary key auto_increment,
ten_doc_gia varchar(100) not null,
dia_chi varchar(255),
sdt varchar(15) unique
);


------- bài 2 ------

INSERT INTO tac_gia 
values
('1','Nguyễn Nhật Ánh', 'Việt Nam'),
('2','J.K. Rowling', 'Anh'),
('3','Haruki Murakami', 'Nhật Bản'),
('4','Dale Carnegie', 'Mỹ');

INSERT INTO Doc_Gia (ten_doc_gia ,dia_chi , sdt)
values
('Nguyễn Văn A', '123 Đường ABC, Hà Nội', '0901234567'),
('Trần Thị B', '456 Đường XYZ, TP.HCM', '0912345678'),
('Lê Văn C', '789 Đường LMN, Đà Nẵng', '0923456789'),
('Phạm Thị D', '101 Đường QRS, Hà Nội', '0934567890'),
('Hoàng Văn E', '202 Đường UVW, Cần Thơ', '0945678901');

------ Bài 3 ------

select *
from tac_gia
where quoc_tich = 'Việt Nam';


select *
from doc_gia
where dia_chi like '% Hà Nội';

select s.ten_doc_gia,s.sdt
from doc_gia s;


----- bài 4 ------

update doc_gia
set dia_chi = ' 200 đường XYZ, Tp.Thủ Đức'
where ma_doc_gia = 2;

delete from tac_gia
where ma_tac_gia = 3;



