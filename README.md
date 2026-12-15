# 학원 관리 프로그램 (institute)

유진컴퓨터프로그래밍학원 운영용 웹 프로그램. 대학생 웹 개발 수업의 실습 프로젝트로 4명이 개발(2022.12 ~ 2023.06).

- 기능: 교직원 로그인·가입, 학생 정보, 과목·수강 신청, 학생 출결(등원·하원·결석·보강), 교직원 출퇴근, 수강료 납부·미납 조회
- 기술: Java, JSP(Model 1), MyBatis 3.5, MariaDB 10.6, Apache Tomcat 9

## 실행 방법

1. MariaDB에 `institute` 데이터베이스를 만들고 `schema.sql`을 실행합니다.
2. `src/main/java/com/eugene/common/db/db.properties.example`을 같은 폴더에 `db.properties`로 복사하고 접속 정보를 채웁니다.
3. `src/main/java`를 컴파일해 `WEB-INF/classes`에 넣고(`*.xml`, `db.properties` 포함), `WEB-INF/lib`에 MyBatis와 MariaDB JDBC 드라이버(`mariadb-java-client`)를 둡니다.
4. Tomcat 9에 배포한 뒤 `/login/login.jsp`로 접속합니다. 첫 계정은 "교직원 가입"으로 만듭니다.

## 구조

```
src/main/java/com/eugene/
  common/db   SqlSessionCtrl: SqlSessionFactory를 한 번만 만들어 모든 기능이 공유
  login, st, crs, sign, st_attend, st_fee, tc, tc_attend
              기능별 ctrl(DB 호출) / item(VO) / sql(MyBatis 매퍼)
src/main/webapp/
  기능별 JSP 화면, include/(세션·권한 체크, 상단 메뉴)
```

## 이력

- 2023.06: 운영 버전 완성. 이 저장소의 마지막 정리 커밋에서 일부 폴더가 지워져 실행이 안 되던 상태를, 실제 운영본(Academy_ver3)으로 복구함(2026.12)
- 2025.01: Spring 기반 ver2를 위한 ERD 재설계
