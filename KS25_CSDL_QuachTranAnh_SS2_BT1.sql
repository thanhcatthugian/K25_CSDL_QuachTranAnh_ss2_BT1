/*
	Lý do gây ra việc lãng phí tài nguyên:
    + varchar của phần tên sản phẩm đang bị đặt phần giới hạn quá dài có thể gây lãng phí bộ nhớ đệm
    + decimal của phần giá làm tròn đến chữ số 2 sau dấu phẩy, điều này có thể gây ra thất thoát 1 số tiền lớn 
    khi có nhiều đơn hàng.
*/
create database ss2bai1;
use ss2bai1;
create table products(
id int primary key auto_increment,
productName varchar(80) not null,
price decimal (19,4) not null,
description text not null
);
