-- dent and texas

select * from udm_staging.patient_demographics limit 10;
-- CASE 1: where pat_race_code is not null, use the code as source of truth
-- CASE 2: where pat_race_code is null, fallback the race name as source of truth

SELECT DISTINCT a.pat_race_code, 
        CASE WHEN b1.Code IS NOT NULL THEN b1.Code
            WHEN b2.Code IS NOT NULL THEN b2.Code
            ELSE 'Flagged' END AS pat_race_code_std,
        a.pat_race, 
        CASE WHEN b1.Code IS NOT NULL THEN b1.race
            WHEN b2.Code IS NOT NULL THEN b2.race
            ELSE 'Flagged' END AS pat_race_std        
FROM udm_staging.patient_demographics a
LEFT JOIN semantics.race b1 ON a.pat_race_code=b1.Code
LEFT JOIN semantics.race b2 ON LOWER(a.pat_race)=LOWER(b2.race);alter

-- Flagged ones -- 80 rows correct*
SELECT DISTINCT
    pd.pat_race_code,

    -- CDC RACE CODE
    CASE LOWER(pd.pat_race)

        -- 2106-3 WHITE
        WHEN 'white'                                        THEN '2106-3'
        WHEN 'caucasian'                                    THEN '2106-3'
        WHEN 'wwhite'                                       THEN '2106-3'
        WHEN 'whtie'                                        THEN '2106-3'
        WHEN 'wnite'                                        THEN '2106-3'
        WHEN 'whiet'                                        THEN '2106-3'
        WHEN 'whiite'                                       THEN '2106-3'
        WHEN 'whitte'                                       THEN '2106-3'
        WHEN 'whtte'                                        THEN '2106-3'
        WHEN 'whjite'                                       THEN '2106-3'
        WHEN 'wjhite'                                       THEN '2106-3'
        WHEN 'wjote'                                        THEN '2106-3'
        WHEN 'wgite'                                        THEN '2106-3'
        WHEN 'whgite'                                       THEN '2106-3'
        WHEN 'whiteq'                                       THEN '2106-3'
        WHEN 'hungarian'                                    THEN '2106-3'
        WHEN 'moore'                                        THEN '2106-3'
        WHEN 'white/unsure'                                 THEN '2106-3'

        -- 2054-5 BLACK OR AFRICAN AMERICAN
        WHEN 'african american'                             THEN '2054-5'
        WHEN 'african america'                              THEN '2054-5'
        WHEN 'afrcan american'                              THEN '2054-5'
        WHEN 'african amercian'                             THEN '2054-5'
        WHEN 'african american & caucasian'                 THEN '2054-5'
        WHEN 'somalia'                                      THEN '2054-5'
        WHEN 'black/white'                                  THEN '2054-5'
        WHEN 'black & hispanic'                             THEN '2054-5'
        WHEN 'black/asian'                                  THEN '2054-5'
        WHEN 'black and sicilian'                           THEN '2054-5'
        WHEN 'black or african american (biracial)'         THEN '2054-5'
        WHEN 'black/white/indian'                           THEN '2054-5'

        -- 1002-5 AMERICAN INDIAN OR ALASKA NATIVE
        WHEN 'indian'                                       THEN '1002-5'
        WHEN 'native american indian'                       THEN '1002-5'
        WHEN 'native american'                              THEN '1002-5'
        WHEN 'white/american indian'                        THEN '1002-5'
        WHEN 'white/black/american indian'                  THEN '1002-5'
        WHEN 'native/white'                                 THEN '1002-5'
        WHEN 'white/spanish american indian'                THEN '1002-5'

        -- 2028-9 ASIAN
        WHEN 'east indian'                                  THEN '2028-9'
        WHEN 'asian/indian'                                 THEN '2028-9'
        WHEN 'usikh'                                        THEN '2028-9'
        WHEN 'white/asian'                                  THEN '2028-9'
        WHEN 'asian/white'                                  THEN '2028-9'

        -- 2118-8 MIDDLE EASTERN OR NORTH AFRICAN
        WHEN 'arabic'                                       THEN '2118-8'
        WHEN 'arab-palestinan'                              THEN '2118-8'
        WHEN 'white/arabic'                                 THEN '2118-8'
        WHEN 'middle eastern'                               THEN '2118-8'
        WHEN 'other race~arabic'                            THEN '2118-8'
        WHEN 'other race/pakistani'                         THEN '2118-8'
        WHEN 'other race/turkish'                           THEN '2118-8'
        WHEN 'other race/hindu'                             THEN '2118-8'

        -- 2131-1 OTHER RACE
        WHEN 'hispanic'                                     THEN '2131-1'
        WHEN 'hispanic-puerto rican'                        THEN '2131-1'
        WHEN 'hispanic/white'                               THEN '2131-1'
        WHEN 'white/hispanic'                               THEN '2131-1'
        WHEN 'white/puerto rican'                           THEN '2131-1'
        WHEN 'white & puerto rican'                         THEN '2131-1'
        WHEN 'latina'                                       THEN '2131-1'
        WHEN 'puerto rican'                                 THEN '2131-1'
        WHEN 'white/black'                                  THEN '2131-1'

        -- UNK
        WHEN 'unreported/refused to report'                 THEN 'UNK'
        WHEN 'declined to specify'                          THEN 'UNK'
        WHEN 'n/a'                                          THEN 'UNK'
        WHEN 'na@dent.com'                                  THEN 'UNK'
        WHEN 'donotemail@dent.com'                          THEN 'UNK'
        WHEN '20181227@dentinstitue.com'                    THEN 'UNK'
        WHEN 'kath_lean1@yahoo.com'                         THEN 'UNK'
        WHEN 'mrschowski@aol.com'                           THEN 'UNK'
        WHEN 'ekwilos@hotmail.com'                          THEN 'UNK'
        WHEN 'unknown'                                      THEN 'UNK'
        WHEN 'none-other'                                   THEN 'UNK'
        WHEN 'w'                                            THEN 'UNK'
        WHEN 'h'                                            THEN 'UNK'
        WHEN 'e'                                            THEN 'UNK'

        -- FLAGGED
        WHEN 'bi-racial'                                    THEN 'Flagged'
        WHEN 'biracial'                                     THEN 'Flagged'
        WHEN 'multi racial'                                 THEN 'Flagged'
        WHEN 'multiracial'                                  THEN 'Flagged'
        WHEN 'mixed-black/white'                            THEN 'Flagged'
        WHEN 'mixed'                                        THEN 'Flagged'

        ELSE 'Flagged'
    END AS pat_race_code_std,

    pd.pat_race

FROM rgd_udm_silver.patient_demographics pd
WHERE LOWER(pd.pat_race) IN (
    'hispanic','unreported/refused to report','declined to specify','na@dent.com',
    'indian','unknown','native american indian','wwhite','afrcan american',
    'bi-racial','e','whtie','white/unsure','east indian','n/a','african america',
    'white/black','hungarian','w','other race/turkish','other race/hindu',
    'arabic','other race/pakistani','native american','multi racial','mixed-black/white',
    'white/hispanic','white/puerto rican','arab-palestinan','asian/white',
    'white/black/american indian','black or african american (biracial)','biracial',
    'african american & caucasian','somalia','black/white','black & hispanic',
    'white/arabic','white & puerto rican','donotemail@dent.com','black/asian',
    'white/asian','kath_lean1@yahoo.com','latina','black and sicilian','asian/indian',
    'native/white','white/american indian','black/white/indian','hispanic/white',
    'mixed','20181227@dentinstitue.com','other race~arabic','multiracial','caucasian',
    'mrschowski@aol.com','ekwilos@hotmail.com','middle eastern','usikh','whiet',
    'moore','puerto rican','whiteq','whitte','wjhite','wgite','whgite','whjite',
    'none-other','whiite','h','white','whte','wjote','african amercian','whtte'
);



-- ethnicity
-- CASE 1: where pat_ethnicty_code is not null, use the code as source of truth
-- CASE 2: where pat_ethnicty_code is null, fallback the race name as source of truth

SELECT DISTINCT a.pat_ethnicity_code, 
        CASE WHEN b1.Code IS NOT NULL THEN b1.Code
            WHEN b2.Code IS NOT NULL THEN b2.Code
            ELSE 'Flagged' END AS pat_ethnicity_code_std,
        a.pat_ethnicity, 
        CASE WHEN b1.Code IS NOT NULL THEN b1.ethnicity
            WHEN b2.Code IS NOT NULL THEN b2.ethnicity
            ELSE 'Flagged' END AS pat_ethnicity_std        
FROM udm_staging.patient_demographics a
LEFT JOIN semantics.ethnicity b1 ON a.pat_ethnicity_code=b1.Code
LEFT JOIN semantics.ethnicity b2 ON LOWER(a.pat_ethnicity)=LOWER(b2.ethnicity);

-- Ethnicity flagged in the last query is mapped here.
-- Method:- some rows had multiple entry and are flagged in previous query, to counter that first a list is made for "one code per row" . 
-- Distinct values are deparated out from it and pasted here and flagging is done.

SELECT 
    v.flagged_code,

    CASE 
        WHEN e.code IS NULL THEN 'Flagged'
        ELSE e.code
    END AS std_code,

    CASE 
        WHEN e.code IS NULL THEN 'Flagged'
        ELSE e.ethnicity
    END AS std_ethnicity

FROM (
    SELECT 'ASKU' AS flagged_code UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2178-2' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2155-0' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2145-2' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2180-8' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2173-3' UNION ALL
    SELECT '2155-0' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2150-1' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2149-3' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2170-9' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2157-6' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2163-4' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2153-5' UNION ALL
    SELECT '2151-9' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2161-8' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2152-7' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2163-4' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2163-4' UNION ALL
    SELECT '2155-0' UNION ALL
    SELECT 'ASKU' UNION ALL
    SELECT '2184-0' UNION ALL
    SELECT '2186-5' UNION ALL
    SELECT '2155-0' UNION ALL
    SELECT '2170-9' UNION ALL
    SELECT '2135-2' UNION ALL
    SELECT '2149-3'
) v
LEFT JOIN semantics.ethnicity e
    ON v.flagged_code = e.code;
    
-- Other tables

select distinct pat_marital_status, pat_deceased_status from udm_staging.patient_demographics;

-- Marital status
select distinct pat_marital_status from udm_staging.patient_demographics; 
SELECT Distinct 
    pat_marital_status,

    CASE 
        WHEN UPPER(TRIM(pat_marital_status)) = 'SEPARATED' THEN 'Separated'
        WHEN UPPER(TRIM(pat_marital_status)) = 'DIVORCED' THEN 'Divorced'
        WHEN UPPER(TRIM(pat_marital_status)) = 'MARRIED' THEN 'Married'
        WHEN UPPER(TRIM(pat_marital_status)) = 'SINGLE' THEN 'Single'
        WHEN UPPER(TRIM(pat_marital_status)) = 'WIDOWED' THEN 'Widowed'
        WHEN UPPER(TRIM(pat_marital_status)) = 'COMMON LAW' THEN 'Common law'
        WHEN UPPER(TRIM(pat_marital_status)) = 'LIVING TOGETHER' THEN 'Living together'
        WHEN UPPER(TRIM(pat_marital_status)) IN ('DOMESTIC PARTNER','PARTNER') THEN 'Domestic partner'
        WHEN UPPER(TRIM(pat_marital_status)) = 'REGISTERED DOMESTIC PARTNER' THEN 'Registered domestic partner'
        WHEN UPPER(TRIM(pat_marital_status)) IN ('LEGALLY SEPARATED','LEGALLY SEPERATED') THEN 'Legally Separated'
        WHEN UPPER(TRIM(pat_marital_status)) = 'ANNULLED' THEN 'Annulled'
        WHEN UPPER(TRIM(pat_marital_status)) = 'INTERLOCUTORY' THEN 'Interlocutory'
        WHEN UPPER(TRIM(pat_marital_status)) = 'UNMARRIED' THEN 'Unmarried'
        WHEN UPPER(TRIM(pat_marital_status)) = 'UNKNOWN' THEN 'Unknown'
        WHEN UPPER(TRIM(pat_marital_status)) = 'OTHER' THEN 'Other'
        WHEN UPPER(TRIM(pat_marital_status)) = 'UNREPORTED' THEN 'Unreported'
        ELSE 'Flagged'
    END AS marital_status_std
    FROM udm_staging.patient_demographics;

-- Deceased status
select distinct pat_deceased_status from udm_staging.patient_demographics;
SELECT distinct
    pat_deceased_status,

    CASE
        WHEN pat_deceased_status IN ('1','Y') or deceased_date is not NULL THEN 'Deceased'
        WHEN pat_deceased_status = '0' THEN 'Null'
        WHEN pat_deceased_status IS NULL THEN 'Null'
        ELSE 'Flagged'
    END AS pat_deceased_status_std

FROM udm_staging.patient_demographics;

-- Gender 
SELECT
    gender,

    CASE
        WHEN gender IS NULL OR TRIM(gender) = '' THEN 'Unknown'
        WHEN LOWER(TRIM(gender)) IN ('m','male') THEN 'Male'
        WHEN LOWER(TRIM(gender)) IN ('f','female') THEN 'Female'
        WHEN LOWER(TRIM(gender)) = 'other' THEN 'Other'
        WHEN LOWER(TRIM(gender)) IN ('u','un','unknown') THEN 'Unknown'
        ELSE 'Flagged'
    END AS gender_hl7_std
FROM udm_staging.patient_demographics;

-- Procedures 
-- Flagging codes that do not match standards CPT and HCPCS

SELECT DISTINCT
    p.proc_code,

    COALESCE(h.HCPC, t.PROCEDURECODE, 'Flagged') AS proc_code_std,

    p.proc_name,

    COALESCE(h.`SHORT DESCRIPTION`, t.COMMONDESCRIPTION, 'Flagged') AS proc_name_std,

    p.proc_description,

    COALESCE(h.`LONG DESCRIPTION`, t.DESCRIPTION, 'Flagged') AS proc_description_std,

    t.PROCEDURECODE AS tncpa_code,
    t.COMMONDESCRIPTION AS tncpa_common_desc,
    t.DESCRIPTION AS tncpa_long_desc,

    h.HCPC AS hcpcs_code,
    h.`SHORT DESCRIPTION` AS hcpcs_short_desc,
    h.`LONG DESCRIPTION` AS hcpcs_long_desc

FROM udm_staging.procedures p

LEFT JOIN semantics.hcpcs h
    ON TRIM(UPPER(p.proc_code)) = TRIM(UPPER(h.HCPC))

LEFT JOIN tncpa.PROCEDURECODEREFERENCE t
    ON TRIM(UPPER(p.proc_code)) = TRIM(UPPER(t.PROCEDURECODE))

WHERE p.proc_code IS NOT NULL
AND p.proc_code <> ''limit 50;

---- -----
-- proc_coding system is mis-matching CPT codes and HCPCS codes
SELECT
    p.proc_code,
    p.proc_name,
    p.proc_coding_system,

    CASE
        WHEN p.proc_code REGEXP '^[0-9]{5}$' THEN 'CPT'
        WHEN p.proc_code REGEXP '^[A-Z][0-9]{4}$' THEN 'HCPCS'
        ELSE 'Flagged'
    END AS proc_coding_system_std,

    CASE
        WHEN 
            CASE
                WHEN p.proc_code REGEXP '^[0-9]{5}$' THEN 'CPT'
                WHEN p.proc_code REGEXP '^[A-Z][0-9]{4}$' THEN 'HCPCS'
            END
            =
            CASE
                WHEN UPPER(p.proc_coding_system) LIKE '%CPT%' THEN 'CPT'
                WHEN UPPER(p.proc_coding_system) LIKE '%HCPCS%' THEN 'HCPCS'
            END
        THEN 'Correct'
        ELSE 'Flagged'
    END AS coding_system_flag

FROM udm_staging.procedures p
WHERE p.proc_code IS NOT NULL
AND p.proc_code <> '';
