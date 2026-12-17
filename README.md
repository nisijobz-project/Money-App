# แอพรายรับรายจ่าย (ผู้ใช้เดียว ไม่มีล็อกอิน)
1. สร้างโปรเจกต์ Supabase แล้วรัน `schema.sql` ใน SQL Editor (ถ้ามีตารางเดิมอยู่แล้วให้รัน `migration.sql` แทน)
2. แก้ `URL_` และ `KEY` (anon key) ใน `index.html`
3. อัปขึ้น GitHub แล้ว Import ใน Vercel (Framework: Other, ไม่ต้อง build)
4. เปิด Vercel > Settings > Deployment Protection เพื่อจำกัดคนเข้าเว็บ

⚠️ ไม่มีล็อกอินแล้ว: ใครที่มี anon key (มองเห็นได้ใน index.html) เรียก Supabase API ตรงๆ เพื่ออ่าน/แก้ข้อมูลได้ การป้องกันของ Vercel คุมแค่หน้าเว็บ ไม่ได้คุมฐานข้อมูล
