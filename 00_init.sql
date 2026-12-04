-- # (root 관리자계정) 새로운 계정 user 생성

-- # MySQL 8.0.18 이상에서 실행하고 결과에 표시되는 비밀번호를 사용한다.
create user skn_ai@'localhost' identified by random password;

-- # 새로운 database(schema) 생성 (database는 data가 저장된 파일)
create database menudb;
create database employeedb;
-- # create schema menudb;

show databases;

-- # skn_ai계정에게 menudb 데이터베이스 사용권한을 부여
grant all privileges on menudb.* to skn_ai@'localhost';
grant all privileges on employeedb.* to skn_ai@'localhost';

-- # skn_ai계정 부여 권한 확인
show grants for skn_ai@'localhost';