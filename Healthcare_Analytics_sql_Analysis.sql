
-- =====================================================
-- P1436 - HEALTHCARE ANALYTICS PROJECT
-- DATABASE CREATION
-- =====================================================

CREATE DATABASE healthcare;

USE healthcare;


-- =====================================================
-- TABLE CREATION
-- =====================================================

CREATE TABLE hospitaldata(

    FAC_NO VARCHAR(20),
    FAC_NAME VARCHAR(255),
    `YEAR` INT,
    QTR INT,
    BEG_DATE VARCHAR(20),
    END_DATE VARCHAR(20),
    OP_STATUS VARCHAR(100),
    COUNTY_NAME VARCHAR(100),
    HSA VARCHAR(100),
    HFPA VARCHAR(100),
    TYPE_CNTRL VARCHAR(100),
    TYPE_HOSP VARCHAR(100),
    TEACH_RURAL VARCHAR(100),
    PHONE VARCHAR(30),
    ADDRESS VARCHAR(255),
    CITY VARCHAR(100),
    ZIP_CODE VARCHAR(20),
    CEO VARCHAR(255),
    LIC_BEDS BIGINT,
    AVL_BEDS BIGINT,
    STF_BEDS BIGINT,
    DIS_MCAR BIGINT,
    DIS_MCAR_MC BIGINT,
    DIS_MCAL BIGINT,
    DIS_MCAL_MC BIGINT,
    DIS_CNTY BIGINT,
    DIS_CNTY_MC BIGINT,
    DIS_THRD BIGINT,
    DIS_THRD_MC BIGINT,
    DIS_INDGNT BIGINT,
    DIS_OTH BIGINT,
    DIS_TOT BIGINT,
    DIS_LTC BIGINT,
    DAY_MCAR BIGINT,
    DAY_MCAR_MC BIGINT,
    DAY_MCAL BIGINT,
    DAY_MCAL_MC BIGINT,
    DAY_CNTY BIGINT,
    DAY_CNTY_MC BIGINT,
    DAY_THRD BIGINT,
    DAY_THRD_MC BIGINT,
    DAY_INDGNT BIGINT,
    DAY_OTH BIGINT,
    DAY_TOT BIGINT,
    DAY_LTC BIGINT,
    VIS_MCAR BIGINT,
    VIS_MCAR_MC BIGINT,
    VIS_MCAL BIGINT,
    VIS_MCAL_MC BIGINT,
    VIS_CNTY BIGINT,
    VIS_CNTY_MC BIGINT,
    VIS_THRD BIGINT,
    VIS_THRD_MC BIGINT,
    VIS_INDGNT BIGINT,
    VIS_OTH BIGINT,
    VIS_TOT BIGINT,
    GRIP_MCAR BIGINT,
    GRIP_MCAR_MC BIGINT,
    GRIP_MCAL BIGINT,
    GRIP_MCAL_MC BIGINT,
    GRIP_CNTY BIGINT,
    GRIP_CNTY_MC BIGINT,
    GRIP_THRD BIGINT,
    GRIP_THRD_MC BIGINT,
    GRIP_INDGNT BIGINT,
    GRIP_OTH BIGINT,
    GRIP_TOT BIGINT,
    GROP_MCAR BIGINT,
    GROP_MCAR_MC BIGINT,
    GROP_MCAL BIGINT,
    GROP_MCAL_MC BIGINT,
    GROP_CNTY BIGINT,
    GROP_CNTY_MC BIGINT,
    GROP_THRD BIGINT,
    GROP_THRD_MC BIGINT,
    GROP_INDGNT BIGINT,
    GROP_OTH BIGINT,
    GROP_TOT BIGINT,
    BAD_DEBT BIGINT,
    CADJ_MCAR BIGINT,
    CADJ_MCAR_MC BIGINT,
    CADJ_MCAL BIGINT,
    CADJ_MCAL_MC BIGINT,
    DISP_855 BIGINT,
    CADJ_CNTY BIGINT,
    CADJ_CNTY_MC BIGINT,
    CADJ_THRD BIGINT,
    CADJ_THRD_MC BIGINT,
    CHAR_HB BIGINT,
    CHAR_OTH BIGINT,
    SUB_INDGNT BIGINT,
    TCH_ALLOW BIGINT,
    TCH_SUPP BIGINT,
    DED_OTH BIGINT,
    DED_TOT BIGINT,
    CAP_MCAR BIGINT,
    CAP_MCAL BIGINT,
    CAP_CNTY BIGINT,
    CAP_THRD BIGINT,
    CAP_TOT BIGINT,
    NET_MCAR BIGINT,
    NET_MCAR_MC BIGINT,
    NET_MCAL BIGINT,
    NET_MCAL_MC BIGINT,
    NET_CNTY BIGINT,
    NET_CNTY_MC BIGINT,
    NET_THRD BIGINT,
    NET_THRD_MC BIGINT,
    NET_INDGNT BIGINT,
    NET_OTH BIGINT,
    NET_TOT BIGINT,
    OTH_OP_REV BIGINT,
    TOT_OP_EXP BIGINT,
    PHY_COMP BIGINT,
    NONOP_REV BIGINT,
    DIS_PIPS BIGINT,
    DAY_PIPS BIGINT,
    EXP_PIPS BIGINT,
    EXP_POPS BIGINT,
    CAP_EXP BIGINT,
    FIX_ASSETS BIGINT,
    DISP_TRNFR BIGINT,
    DIS_TOT_CC BIGINT,
    PAT_DAY_TOT_CC BIGINT,
    TOT_OUT_VIS_CC BIGINT,
    GROS_INPAT_REV_CC BIGINT,
    GROS_OUTPAT_REV_CC BIGINT,
    CONTR_ADJ_CC BIGINT,
    OTHR_DEDUCT_CC BIGINT,
    CAP_PREM_REV_CC BIGINT,
    NET_PAT_REV_CC BIGINT,
    QA_FEES BIGINT,
    QA_SUPPL_PAY BIGINT,
    MNGD_CARE_QA_PAY BIGINT

);

DROP TABLE HOSPITALDATA;

-- =====================================================
-- CHECK TABLE CREATION
-- =====================================================

SHOW TABLES;

DESCRIBE hospitaldata;


-- =====================================================
-- ENABLE LOCAL INFILE
-- =====================================================

SHOW VARIABLES LIKE 'local_infile';

SET GLOBAL local_infile = 1;


-- =====================================================
-- IMPORT CSV DATASET
-- =====================================================

LOAD DATA LOCAL INFILE
'C:/Users/K TEJA VARDHAN REDDY/Desktop/EXCELR PROJECTS/EXCELR PROJECT 2/SQL/DATA/HOSPITAL PROJECT FINAL.csv'

INTO TABLE hospitaldata

FIELDS TERMINATED BY ','
ENCLOSED BY '"'

LINES TERMINATED BY '\r\n'

IGNORE 1 ROWS;


-- =====================================================
-- CHECK IMPORT WARNINGS IMMEDIATELY
-- =====================================================

SHOW WARNINGS;


-- =====================================================
-- CHECK IMPORTED RECORDS
-- =====================================================

SELECT COUNT(*) AS Total_Records
FROM hospitaldata;

SELECT *
FROM hospitaldata
LIMIT 10;


SET SQL_SAFE_UPDATES = 0;


UPDATE hospitaldata
SET
    BEG_DATE = STR_TO_DATE(BEG_DATE, '%d-%m-%Y'),
    END_DATE = STR_TO_DATE(END_DATE, '%d-%m-%Y');
    
ALTER TABLE hospitaldata
MODIFY BEG_DATE DATE,
MODIFY END_DATE DATE;
    
    
select * from hospitaldata;
SELECT
    COUNT(*) AS Total_Records,
    SUM(FAC_NO IS NULL) AS Missing_FAC_NO,
    SUM(FAC_NAME IS NULL) AS Missing_FAC_NAME,
    SUM(BEG_DATE IS NULL) AS Missing_BEG_DATE,
    SUM(END_DATE IS NULL) AS Missing_END_DATE,
    SUM(DIS_TOT IS NULL) AS Missing_DIS_TOT,
    SUM(NET_TOT IS NULL) AS Missing_NET_TOT
FROM hospitaldata;


-- =====================================================

-- START PROJECT

-- =====================================================
-- KPI'S
-- =====================================================

-- 1. Total gross patient revenue = GRIP_TOT  (BO)+ GROP_TOT(BZ)

SELECT 
	CONCAT(
		'$',
		ROUND(
			SUM(GRIP_TOT + GROP_TOT) / 1000000000,2),
				' B'
                ) AS `TOTAL GROSS PATIENT REV`
FROM HOSPITALDATA;


-- 2. Total operating revenue = NET_TOT + OTH_OP_REV

SELECT 
	CONCAT(
		'$',
		ROUND(
			SUM(NET_TOT+OTH_OP_REV) / 1000000000,2),
				' B')
			AS `TOTAL OPERATING REVENUE`
FROM HOSPITALDATA;


-- 3. Operating result = NET_TOT + OTH_OP_REV - TOT_OP_EXP

SELECT 
	CONCAT(
		'$',
			ROUND(
				SUM(NET_TOT+OTH_OP_REV-TOT_OP_EXP) / 1000000000,
			2),
	' B' )
	AS `OPERATING RESULT`
FROM HOSPITALDATA;


-- 4. Operating margin (%) = Operating result ÷ Total operating revenue × 100

SELECT 
	CONCAT(
		ROUND(
			SUM(NET_TOT + OTH_OP_REV-TOT_OP_EXP) 
			/ SUM(NET_TOT + OTH_OP_REV)*100 ,
			2
		),
	'%')
	AS `OPERATING MARGIN`
FROM HOSPITALDATA;


-- 5. Net-to-gross revenue ratio (%) = NET_TOT ÷ (GRIP_TOT + GROP_TOT) × 100

SELECT 
	CONCAT(
		ROUND(
			SUM(NET_TOT) / SUM(GRIP_TOT + GROP_TOT) * 100 ,
		2),
	' %')
    AS `NET TO GROSS PATIENT REV`
FROM HOSPITALDATA;
        

-- 6. Capital expenditure = Sum of CAP_EXP

SELECT 
	CONCAT('$',
		ROUND(
			SUM(CAP_EXP)/ 1000000000,
		2),
	' B')
	AS `CAPITAL EXPENDITURE`
FROM HOSPITALDATA;


-- =====================================================
-- CHARTS
-- =====================================================

-- 1. Bar chart: top 10 hospitals by NET_TOT.

SELECT 
	FAC_NAME AS HOSPITALS, 
    CONCAT('$',
		ROUND(
			SUM(NET_TOT) / 1000000000,
		2),
	'B')AS `NET PATIENT REV`
FROM HOSPITALDATA
GROUP BY FAC_NAME
ORDER BY SUM(NET_TOT) DESC
LIMIT 10;


-- 2. Bar chart: operating expenses versus operating revenue by hospital.

SELECT 
	FAC_NAME,
    CONCAT('$', ROUND(SUM(NET_TOT + OTH_OP_REV) / 1000000000, 2), ' B')
		AS `OPERATING REVENUE` ,
	CONCAT('$', ROUND(SUM(TOT_OP_EXP) / 1000000000, 2), 'B')
		AS `OPERATING EXPENSES`
FROM HOSPITALDATA
GROUP BY FAC_NAME
ORDER BY SUM(NET_TOT) DESC
LIMIT 10;

-- 3. hospitals by city or county.

SELECT 
	COUNTY_NAME,
    COUNT(DISTINCT FAC_NAME) `AS TOTAL HOSPITALS`
FROM HOSPITALDATA
GROUP BY COUNTY_NAME
ORDER BY SUM(NET_TOT) DESC;

-- 4. Stacked bar chart: discharges or revenue by payer category.

SELECT 
	FAC_NAME,
    SUM(DIS_MCAR) AS `MEDICARE`,
    SUM(DIS_MCAL) AS `MEDI-CAL`,
    SUM(DIS_CNTY) AS `COUNTY`,
    SUM(DIS_THRD) AS `THRD PART`,
    SUM(DIS_INDGNT) AS `INDIGENT`,
    SUM(DIS_OTH) AS `OTHER`
FROM HOSPITALDATA 
GROUP BY FAC_NAME 
ORDER BY SUM(NET_TOT) DESC
LIMIT 10;

--  5. Scatter plot: available beds versus net patient revenue.

SELECT 
	FAC_NAME,
    ROUND(AVG(AVL_BEDS)) AS `AVALIABLE BEDS`,
    CONCAT('$',ROUND(SUM(NET_TOT) / 1000000000,2),' B') AS `NET PATIENT REV`
FROM HOSPITALDATA
GROUP BY FAC_NAME
ORDER BY SUM(NET_TOT) DESC
LIMIT 10;

-- 6. Table: hospital name, county, staffed beds, discharges, net revenue and operating margin.

SELECT 
	FAC_NAME AS HOSPITALS,
    COUNTY_NAME AS COUNTY,
    MAX(STF_BEDS) AS STAFFED_BEDS,
    SUM(DIS_TOT) AS DISCHARGES,
    CONCAT('$',ROUND(SUM(NET_TOT) / 1000000000,2),' B') AS `NET REVENUE`,
	CONCAT(ROUND(SUM(NET_TOT + OTH_OP_REV-TOT_OP_EXP) / SUM(NET_TOT + OTH_OP_REV)*100 ,2),'%')AS `OPERATING MARGIN`
FROM HOSPITALDATA
GROUP BY FAC_NAME,COUNTY_NAME
ORDER BY SUM(NET_TOT) DESC
LIMIT 10;
