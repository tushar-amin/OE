import 'dotenv/config';import fs from 'node:fs';import path from 'node:path';import mysql from 'mysql2/promise';
const schemaPath=path.resolve(process.cwd(),'../database/schema.sql');
const seedPath=path.resolve(process.cwd(),'../database/seed.sql');
const c=await mysql.createConnection({host:process.env.DB_HOST||'localhost',port:Number(process.env.DB_PORT||3306),user:process.env.DB_USER||'root',password:process.env.DB_PASSWORD||'',multipleStatements:true});
// Idempotent and non-destructive: create the DB only when absent; execute individual DDL/seed statements.
await c.query(`CREATE DATABASE IF NOT EXISTS \`${process.env.DB_NAME||'BloodBankDB'}\``);await c.changeUser({database:process.env.DB_NAME||'BloodBankDB'});
await c.query(fs.readFileSync(schemaPath,'utf8'));
await c.query(fs.readFileSync(seedPath,'utf8'));
for(const [table,name,columns] of [['DONOR','idx_donor_blood_group','Blood_Group'],['DONATION','idx_donation_donor_date','Donor_ID, Donation_Date'],['BLOOD_UNIT','idx_blood_unit_bank_group_status','Bank_ID, Blood_Group, Status'],['REQUEST','idx_request_hospital_status_date','Hospital_ID, Request_Status, Request_Date']] as string[][]){const [rows]:any=await c.query('SELECT COUNT(*) n FROM information_schema.statistics WHERE table_schema=? AND table_name=? AND index_name=?',[process.env.DB_NAME||'BloodBankDB',table,name]);if(!rows[0].n)await c.query(`CREATE INDEX ${name} ON \`${table}\`(${columns})`)}
await c.query('DROP TRIGGER IF EXISTS trg_reserve_unit_after_allocation');
await c.query(`CREATE TRIGGER trg_reserve_unit_after_allocation AFTER INSERT ON REQUEST_DETAILS FOR EACH ROW BEGIN UPDATE BLOOD_UNIT SET Status='Reserved' WHERE Unit_ID=NEW.Unit_ID AND Status='Available'; END`);
await c.query('DROP PROCEDURE IF EXISTS sp_bank_stock_report');
await c.query(`CREATE PROCEDURE sp_bank_stock_report() BEGIN DECLARE v_done INT DEFAULT 0; DECLARE v_bank_id INT; DECLARE v_bank_name VARCHAR(120); DECLARE v_available INT; DECLARE cur_bank CURSOR FOR SELECT Bank_ID,Bank_Name FROM BLOOD_BANK ORDER BY Bank_ID; DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done=1; DROP TEMPORARY TABLE IF EXISTS tmp_bank_stock; CREATE TEMPORARY TABLE tmp_bank_stock(Bank_ID INT,Bank_Name VARCHAR(120),Available_Units INT,Stock_Level VARCHAR(10)); OPEN cur_bank; read_loop: LOOP FETCH cur_bank INTO v_bank_id,v_bank_name; IF v_done=1 THEN LEAVE read_loop; END IF; SELECT COUNT(*) INTO v_available FROM BLOOD_UNIT WHERE Bank_ID=v_bank_id AND Status='Available'; INSERT INTO tmp_bank_stock VALUES(v_bank_id,v_bank_name,v_available,CASE WHEN v_available=0 THEN 'EMPTY' WHEN v_available=1 THEN 'LOW' ELSE 'OK' END); END LOOP; CLOSE cur_bank; SELECT * FROM tmp_bank_stock ORDER BY Bank_ID; END`);
await c.end();console.log(`Database initialized from ${schemaPath} and ${seedPath}`);
