/*
1. phân tích i/o
đầu vào (input): * departments: department_id, department_name
patients: patient_id, department_id
invoices: patient_id, amount
đầu ra (output): department_id, department_name, total_patients, total_revenue
2. đề xuất giải pháp
liên kết: dùng left join nối 3 bảng departments, patients và invoices qua khóa ngoại.
tính toán: dùng hàm count(distinct p.patient_id) tính tổng bệnh nhân và sum(i.amount) tính tổng doanh thu.
gom nhóm: dùng group by d.department_id, d.department_name.
bảo mật: view chứa hàm tập hợp (count, sum) và group by tự động kích hoạt tính năng chỉ đọc (non-updatable), hệ thống sẽ tự chặn đứng lệnh update
*/
create view department_revenue_view as
select 
    d.department_id,
    d.department_name,
    count(distinct p.patient_id) as total_patients,
    sum(i.amount) as total_revenue
from departments d
left join patients p on d.department_id = p.department_id
left join invoices i on p.patient_id = i.patient_id
group by d.department_id, d.department_name;

select * from department_revenue_view;

update department_revenue_view
set total_revenue = 99999999
where department_id = 1;