/*
PHAN TICH

1. Dau "=" chi dung khi Subquery tra ve duy nhat 1 gia tri.

2. Luc dau giang vien Tran Van A chi co 1 khoa hoc
=> Subquery tra ve 1 dong
=> Code chay binh thuong.

3. Sau khi giang vien A mo them nhieu khoa hoc
voi nhieu muc gia khac nhau,
Subquery tra ve nhieu dong.

Vi du:
500000
700000

4. Toan tu "=" khong the so sanh voi nhieu dong
=> MySQL bao loi:

Subquery returns more than 1 row

5. Cach sua dung:
Dung IN thay cho "="

IN cho phep so sanh voi tap hop nhieu gia tri.
*/

SELECT c.title, c.price
FROM courses c
WHERE c.price IN (
    SELECT price
    FROM courses
    WHERE instructor_id = 5
);