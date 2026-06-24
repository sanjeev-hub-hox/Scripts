-- ================================================================
-- UPDATE admission_date in mdm_ac_student_academic_details
-- Generated  : 2026-03-23T10:36:27.880029+00:00
-- Source     : admission_date_missing_prod.xlsx  (8340 unique enr_on values)
-- MongoDB    : mdm.Admission  ->  field: admitted_at (ISODate)
-- PostgreSQL : mdm_ac_student_academic_details  ->  col: admission_date
-- Filter     : WHERE enr_on = '...'  (handles multiple records per student)
-- ================================================================

BEGIN;

-- enr_on: EN10252556552  |  admission_date: 2025-07-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-28'
WHERE enr_on = 'EN10252556552';

-- enr_on: EN10192551552  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10192551552';

-- enr_on: EN10452552790  |  admission_date: 2025-04-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-22'
WHERE enr_on = 'EN10452552790';

-- enr_on: EN10882551521  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10882551521';

-- enr_on: EN10242551974  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10242551974';

-- enr_on: EN10192552187  |  admission_date: 2025-04-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-19'
WHERE enr_on = 'EN10192552187';

-- enr_on: EN10552552792  |  admission_date: 2025-04-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-25'
WHERE enr_on = 'EN10552552792';

-- enr_on: EN10552553102  |  admission_date: 2025-05-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-05-03'
WHERE enr_on = 'EN10552553102';

-- enr_on: EN10552552392  |  admission_date: 2025-06-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-30'
WHERE enr_on = 'EN10552552392';

-- enr_on: EN10192555589  |  admission_date: 2025-07-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-15'
WHERE enr_on = 'EN10192555589';

-- enr_on: EN10122556565  |  admission_date: 2025-08-08
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-08-08'
WHERE enr_on = 'EN10122556565';

-- enr_on: EN10212764101  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10212764101';

-- enr_on: EN10142759314  |  admission_date: 2025-11-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-11-06'
WHERE enr_on = 'EN10142759314';

-- enr_on: EN10122764610  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10122764610';

-- enr_on: EN10452764687  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10452764687';

-- enr_on: EN10212772282  |  admission_date: 2026-03-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-02'
WHERE enr_on = 'EN10212772282';

-- enr_on: EN10272764320  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10272764320';

-- enr_on: EN10272764317  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10272764317';

-- enr_on: EN10812764799  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10812764799';

-- enr_on: EN10492764807  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10492764807';

-- enr_on: EN10122764653  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10122764653';

-- enr_on: EN10172764087  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10172764087';

-- enr_on: EN10172764088  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10172764088';

-- enr_on: EN10452764688  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10452764688';

-- enr_on: EN10452764689  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10452764689';

-- enr_on: EN10122764862  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10122764862';

-- enr_on: EN10552764272  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10552764272';

-- enr_on: EN10372764158  |  admission_date: 2026-01-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-25'
WHERE enr_on = 'EN10372764158';

-- enr_on: EN10312764047  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10312764047';

-- enr_on: EN10312764415  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10312764415';

-- enr_on: EN10652764293  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10652764293';

-- enr_on: EN10672764032  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10672764032';

-- enr_on: EN10312764383  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10312764383';

-- enr_on: EN10672764338  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10672764338';

-- enr_on: EN10672764100  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10672764100';

-- enr_on: EN10172764090  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10172764090';

-- enr_on: EN10672764120  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10672764120';

-- enr_on: EN10372764151  |  admission_date: 2026-01-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-25'
WHERE enr_on = 'EN10372764151';

-- enr_on: EN10452764690  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10452764690';

-- enr_on: EN10792764185  |  admission_date: 2026-01-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-27'
WHERE enr_on = 'EN10792764185';

-- enr_on: EN10812764341  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10812764341';

-- enr_on: EN10652764279  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10652764279';

-- enr_on: EN10792764245  |  admission_date: 2026-01-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-27'
WHERE enr_on = 'EN10792764245';

-- enr_on: EN10792764400  |  admission_date: 2026-01-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-28'
WHERE enr_on = 'EN10792764400';

-- enr_on: EN10172764768  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10172764768';

-- enr_on: EN10272764652  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10272764652';

-- enr_on: EN10252764714  |  admission_date: 2026-01-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-29'
WHERE enr_on = 'EN10252764714';

-- enr_on: EN10332764794  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10332764794';

-- enr_on: EN10532764846  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10532764846';

-- enr_on: EN10252764850  |  admission_date: 2026-01-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-30'
WHERE enr_on = 'EN10252764850';

-- enr_on: EN10332772222  |  admission_date: 2026-03-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-02'
WHERE enr_on = 'EN10332772222';

-- enr_on: EN10472772216  |  admission_date: 2026-03-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-02'
WHERE enr_on = 'EN10472772216';

-- enr_on: EN10192772137  |  admission_date: 2026-03-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-02'
WHERE enr_on = 'EN10192772137';

-- enr_on: EN10332772243  |  admission_date: 2026-03-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-02'
WHERE enr_on = 'EN10332772243';

-- enr_on: EN10142772329  |  admission_date: 2026-03-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-03'
WHERE enr_on = 'EN10142772329';

-- enr_on: EN10172551549  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10172551549';

-- enr_on: EN10492551550  |  admission_date: 2025-04-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-03'
WHERE enr_on = 'EN10492551550';

-- enr_on: EN10502551692  |  admission_date: 2025-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-17'
WHERE enr_on = 'EN10502551692';

-- enr_on: EN10592551537  |  admission_date: 2025-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-17'
WHERE enr_on = 'EN10592551537';

-- enr_on: EN10192551558  |  admission_date: 2025-03-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-20'
WHERE enr_on = 'EN10192551558';

-- enr_on: EN10272551570  |  admission_date: 2025-03-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-18'
WHERE enr_on = 'EN10272551570';

-- enr_on: EN10192551565  |  admission_date: 2025-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-19'
WHERE enr_on = 'EN10192551565';

-- enr_on: EN10122551533  |  admission_date: 2025-03-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-22'
WHERE enr_on = 'EN10122551533';

-- enr_on: EN10172551689  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10172551689';

-- enr_on: EN10442551541  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10442551541';

-- enr_on: EN10512551577  |  admission_date: 2025-03-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-22'
WHERE enr_on = 'EN10512551577';

-- enr_on: EN10512551524  |  admission_date: 2025-03-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-22'
WHERE enr_on = 'EN10512551524';

-- enr_on: EN10192551527  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10192551527';

-- enr_on: EN10812551545  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10812551545';

-- enr_on: EN10882551557  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10882551557';

-- enr_on: EN11032551531  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN11032551531';

-- enr_on: EN10252551571  |  admission_date: 2025-03-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-26'
WHERE enr_on = 'EN10252551571';

-- enr_on: EN10472551522  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10472551522';

-- enr_on: EN10672551517  |  admission_date: 2025-03-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-26'
WHERE enr_on = 'EN10672551517';

-- enr_on: EN10882551528  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10882551528';

-- enr_on: EN10672551513  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10672551513';

-- enr_on: EN11032551530  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN11032551530';

-- enr_on: EN10192551691  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10192551691';

-- enr_on: EN10592551505  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10592551505';

-- enr_on: EN10122551508  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10122551508';

-- enr_on: EN10942551504  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10942551504';

-- enr_on: EN10332551520  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10332551520';

-- enr_on: EN10192551498  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10192551498';

-- enr_on: EN10252551510  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10252551510';

-- enr_on: EN10712551503  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10712551503';

-- enr_on: EN10712551506  |  admission_date: 2025-03-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-29'
WHERE enr_on = 'EN10712551506';

-- enr_on: EN10122551690  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10122551690';

-- enr_on: EN10712551569  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10712551569';

-- enr_on: EN10462552960  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10462552960';

-- enr_on: EN10172551680  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10172551680';

-- enr_on: EN10562552965  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10562552965';

-- enr_on: EN10172551971  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10172551971';

-- enr_on: EN10122551499  |  admission_date: 2025-04-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-07'
WHERE enr_on = 'EN10122551499';

-- enr_on: EN10172551970  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10172551970';

-- enr_on: EN10312551544  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10312551544';

-- enr_on: EN10612551677  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10612551677';

-- enr_on: EN10692551519  |  admission_date: 2025-04-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-03'
WHERE enr_on = 'EN10692551519';

-- enr_on: EN10882551975  |  admission_date: 2025-04-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-10'
WHERE enr_on = 'EN10882551975';

-- enr_on: EN10622551687  |  admission_date: 2025-04-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-10'
WHERE enr_on = 'EN10622551687';

-- enr_on: EN10622551678  |  admission_date: 2025-04-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-10'
WHERE enr_on = 'EN10622551678';

-- enr_on: EN10122551511  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10122551511';

-- enr_on: EN10692551575  |  admission_date: 2025-04-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-07'
WHERE enr_on = 'EN10692551575';

-- enr_on: EN10362551675  |  admission_date: 2025-04-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-09'
WHERE enr_on = 'EN10362551675';

-- enr_on: EN10122551673  |  admission_date: 2025-04-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-11'
WHERE enr_on = 'EN10122551673';

-- enr_on: EN10122551672  |  admission_date: 2025-04-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-11'
WHERE enr_on = 'EN10122551672';

-- enr_on: EN10132552954  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10132552954';

-- enr_on: EN10172552190  |  admission_date: 2025-04-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-12'
WHERE enr_on = 'EN10172552190';

-- enr_on: EN10802552959  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10802552959';

-- enr_on: EN10322552948  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10322552948';

-- enr_on: EN10172552947  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10172552947';

-- enr_on: EN10812772512  |  admission_date: 2026-03-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-05'
WHERE enr_on = 'EN10812772512';

-- enr_on: EN10272764887  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10272764887';

-- enr_on: EN10292764900  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764900';

-- enr_on: EN10272764903  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10272764903';

-- enr_on: EN10272764917  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10272764917';

-- enr_on: EN10532764922  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10532764922';

-- enr_on: EN10192764919  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10192764919';

-- enr_on: EN10532764936  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10532764936';

-- enr_on: EN10212772574  |  admission_date: 2026-03-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-05'
WHERE enr_on = 'EN10212772574';

-- enr_on: EN10752765331  |  admission_date: 2026-02-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-05'
WHERE enr_on = 'EN10752765331';

-- enr_on: EN10192765332  |  admission_date: 2026-02-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-05'
WHERE enr_on = 'EN10192765332';

-- enr_on: EN10812772469  |  admission_date: 2026-03-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-04'
WHERE enr_on = 'EN10812772469';

-- enr_on: EN10332772771  |  admission_date: 2026-03-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-07'
WHERE enr_on = 'EN10332772771';

-- enr_on: EN10332772779  |  admission_date: 2026-03-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-07'
WHERE enr_on = 'EN10332772779';

-- enr_on: EN10532772566  |  admission_date: 2026-03-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-05'
WHERE enr_on = 'EN10532772566';

-- enr_on: EN10292772918  |  admission_date: 2026-03-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-09'
WHERE enr_on = 'EN10292772918';

-- enr_on: EN10532556470  |  admission_date: 2025-08-01
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-08-01'
WHERE enr_on = 'EN10532556470';

-- enr_on: EN10372761218  |  admission_date: 2025-09-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-09-26'
WHERE enr_on = 'EN10372761218';

-- enr_on: EN10252759640  |  admission_date: 2025-11-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-11-13'
WHERE enr_on = 'EN10252759640';

-- enr_on: EN10532759823  |  admission_date: 2025-11-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-11-17'
WHERE enr_on = 'EN10532759823';

-- enr_on: EN10292764974  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764974';

-- enr_on: EN10292764982  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764982';

-- enr_on: EN10292764984  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764984';

-- enr_on: EN10292765007  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765007';

-- enr_on: EN10292764997  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764997';

-- enr_on: EN10142764968  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10142764968';

-- enr_on: EN10292765014  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765014';

-- enr_on: EN10292765019  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765019';

-- enr_on: EN10292764980  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292764980';

-- enr_on: EN10142764969  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10142764969';

-- enr_on: EN10292765001  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765001';

-- enr_on: EN10512764965  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10512764965';

-- enr_on: EN10192765011  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10192765011';

-- enr_on: EN10272765006  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10272765006';

-- enr_on: EN10172772944  |  admission_date: 2026-03-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-09'
WHERE enr_on = 'EN10172772944';

-- enr_on: EN10172772945  |  admission_date: 2026-03-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-09'
WHERE enr_on = 'EN10172772945';

-- enr_on: EN10252772702  |  admission_date: 2026-03-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-06'
WHERE enr_on = 'EN10252772702';

-- enr_on: EN10142772559  |  admission_date: 2026-03-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-05'
WHERE enr_on = 'EN10142772559';

-- enr_on: EN10312772931  |  admission_date: 2026-03-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-09'
WHERE enr_on = 'EN10312772931';

-- enr_on: EN11032772873  |  admission_date: 2026-03-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-07'
WHERE enr_on = 'EN11032772873';

-- enr_on: EN10192772966  |  admission_date: 2026-03-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-09'
WHERE enr_on = 'EN10192772966';

-- enr_on: EN10372546560  |  admission_date: 2025-06-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-10'
WHERE enr_on = 'EN10372546560';

-- enr_on: EN10312551542  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10312551542';

-- enr_on: EN10372762920  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10372762920';

-- enr_on: EN10212762324  |  admission_date: 2025-11-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-11-11'
WHERE enr_on = 'EN10212762324';

-- enr_on: EN10122761865  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761865';

-- enr_on: EN10122761877  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761877';

-- enr_on: EN10122761882  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761882';

-- enr_on: EN10122761879  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761879';

-- enr_on: EN10122761866  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761866';

-- enr_on: EN10122761867  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761867';

-- enr_on: EN10122761868  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761868';

-- enr_on: EN10122761870  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761870';

-- enr_on: EN10122761880  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761880';

-- enr_on: EN10122761883  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761883';

-- enr_on: EN10122761878  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761878';

-- enr_on: EN10122761875  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761875';

-- enr_on: EN10122761874  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761874';

-- enr_on: EN10122761872  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761872';

-- enr_on: EN10122761869  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761869';

-- enr_on: EN10122761876  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761876';

-- enr_on: EN10122761864  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761864';

-- enr_on: EN10122761863  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761863';

-- enr_on: EN10122761860  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761860';

-- enr_on: EN10122761873  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761873';

-- enr_on: EN10122761962  |  admission_date: 2025-12-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-22'
WHERE enr_on = 'EN10122761962';

-- enr_on: EN10452762875  |  admission_date: 2026-01-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-06'
WHERE enr_on = 'EN10452762875';

-- enr_on: EN10452762876  |  admission_date: 2026-01-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-06'
WHERE enr_on = 'EN10452762876';

-- enr_on: EN10392762868  |  admission_date: 2026-01-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-06'
WHERE enr_on = 'EN10392762868';

-- enr_on: EN10292762321  |  admission_date: 2025-12-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-28'
WHERE enr_on = 'EN10292762321';

-- enr_on: EN10272762756  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10272762756';

-- enr_on: EN10372762341  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10372762341';

-- enr_on: EN10392762867  |  admission_date: 2026-01-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-06'
WHERE enr_on = 'EN10392762867';

-- enr_on: EN10312761847  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10312761847';

-- enr_on: EN10312761846  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10312761846';

-- enr_on: EN10272762464  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10272762464';

-- enr_on: EN10372762331  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10372762331';

-- enr_on: EN10212761849  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10212761849';

-- enr_on: EN10172761978  |  admission_date: 2025-12-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-22'
WHERE enr_on = 'EN10172761978';

-- enr_on: EN10192762145  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10192762145';

-- enr_on: EN10312761894  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10312761894';

-- enr_on: EN10312762231  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10312762231';

-- enr_on: EN10312762232  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10312762232';

-- enr_on: EN10192761896  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10192761896';

-- enr_on: EN10472762029  |  admission_date: 2025-12-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-23'
WHERE enr_on = 'EN10472762029';

-- enr_on: EN10142761911  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10142761911';

-- enr_on: EN10192761919  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10192761919';

-- enr_on: EN10652762146  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10652762146';

-- enr_on: EN10312762026  |  admission_date: 2025-12-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-23'
WHERE enr_on = 'EN10312762026';

-- enr_on: EN10272762450  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10272762450';

-- enr_on: EN10122762724  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10122762724';

-- enr_on: EN10122762733  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10122762733';

-- enr_on: EN10122762721  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10122762721';

-- enr_on: EN10122762739  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10122762739';

-- enr_on: EN10192761972  |  admission_date: 2025-12-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-22'
WHERE enr_on = 'EN10192761972';

-- enr_on: EN10192761967  |  admission_date: 2025-12-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-22'
WHERE enr_on = 'EN10192761967';

-- enr_on: EN10332762164  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10332762164';

-- enr_on: EN10332762166  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10332762166';

-- enr_on: EN10172762329  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10172762329';

-- enr_on: EN10212763041  |  admission_date: 2026-01-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-09'
WHERE enr_on = 'EN10212763041';

-- enr_on: EN10332762158  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10332762158';

-- enr_on: EN10372762477  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10372762477';

-- enr_on: EN10372762340  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10372762340';

-- enr_on: EN10252762151  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10252762151';

-- enr_on: EN10122762736  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10122762736';

-- enr_on: EN10142762229  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10142762229';

-- enr_on: EN10172762330  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10172762330';

-- enr_on: EN10142762315  |  admission_date: 2025-12-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-28'
WHERE enr_on = 'EN10142762315';

-- enr_on: EN10332762374  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10332762374';

-- enr_on: EN10212762928  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10212762928';

-- enr_on: EN10172762587  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762587';

-- enr_on: EN10172762588  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762588';

-- enr_on: EN10472762777  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10472762777';

-- enr_on: EN10272762707  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10272762707';

-- enr_on: EN10172762705  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10172762705';

-- enr_on: EN10612762706  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10612762706';

-- enr_on: EN10172762716  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10172762716';

-- enr_on: EN10472762779  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10472762779';

-- enr_on: EN10272762723  |  admission_date: 2026-01-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-02'
WHERE enr_on = 'EN10272762723';

-- enr_on: EN10272762771  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10272762771';

-- enr_on: EN10252762952  |  admission_date: 2026-01-08
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-08'
WHERE enr_on = 'EN10252762952';

-- enr_on: EN10142762778  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10142762778';

-- enr_on: EN10192762790  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10192762790';

-- enr_on: EN10142762858  |  admission_date: 2026-01-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-06'
WHERE enr_on = 'EN10142762858';

-- enr_on: EN10272762901  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10272762901';

-- enr_on: EN10332762891  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10332762891';

-- enr_on: EN10332762922  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10332762922';

-- enr_on: EN11032762917  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN11032762917';

-- enr_on: EN10142762906  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10142762906';

-- enr_on: EN10292762925  |  admission_date: 2026-01-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-07'
WHERE enr_on = 'EN10292762925';

-- enr_on: EN10192762982  |  admission_date: 2026-01-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-09'
WHERE enr_on = 'EN10192762982';

-- enr_on: EN10192762975  |  admission_date: 2026-01-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-09'
WHERE enr_on = 'EN10192762975';

-- enr_on: EN10192763082  |  admission_date: 2026-01-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-10'
WHERE enr_on = 'EN10192763082';

-- enr_on: EN10142763002  |  admission_date: 2026-01-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-09'
WHERE enr_on = 'EN10142763002';

-- enr_on: EN10532763059  |  admission_date: 2026-01-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-10'
WHERE enr_on = 'EN10532763059';

-- enr_on: EN10512763083  |  admission_date: 2026-01-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-10'
WHERE enr_on = 'EN10512763083';

-- enr_on: EN10192773314  |  admission_date: 2026-03-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-13'
WHERE enr_on = 'EN10192773314';

-- enr_on: EN10172765045  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10172765045';

-- enr_on: EN10172765043  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10172765043';

-- enr_on: EN10172765044  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10172765044';

-- enr_on: EN10172765056  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10172765056';

-- enr_on: EN10252765055  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10252765055';

-- enr_on: EN10292765074  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765074';

-- enr_on: EN10292765071  |  admission_date: 2026-01-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-31'
WHERE enr_on = 'EN10292765071';

-- enr_on: EN10122773123  |  admission_date: 2026-03-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-10'
WHERE enr_on = 'EN10122773123';

-- enr_on: EN10552773279  |  admission_date: 2026-03-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-12'
WHERE enr_on = 'EN10552773279';

-- enr_on: EN10122551560  |  admission_date: 2025-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-19'
WHERE enr_on = 'EN10122551560';

-- enr_on: EN10332551492  |  admission_date: 2025-04-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-07'
WHERE enr_on = 'EN10332551492';

-- enr_on: EN10942551491  |  admission_date: 2025-04-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-07'
WHERE enr_on = 'EN10942551491';

-- enr_on: EN10272552560  |  admission_date: 2025-04-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-11'
WHERE enr_on = 'EN10272552560';

-- enr_on: EN10672552955  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10672552955';

-- enr_on: EN10342552949  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10342552949';

-- enr_on: EN10532552791  |  admission_date: 2025-04-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-26'
WHERE enr_on = 'EN10532552791';

-- enr_on: EN10612762496  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10612762496';

-- enr_on: EN10122761886  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761886';

-- enr_on: EN10122761888  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761888';

-- enr_on: EN10122761887  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761887';

-- enr_on: EN10122761885  |  admission_date: 2025-12-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-19'
WHERE enr_on = 'EN10122761885';

-- enr_on: EN10272762130  |  admission_date: 2025-12-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-24'
WHERE enr_on = 'EN10272762130';

-- enr_on: EN10312761931  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10312761931';

-- enr_on: EN10312761938  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10312761938';

-- enr_on: EN10312761939  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10312761939';

-- enr_on: EN10312761937  |  admission_date: 2025-12-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-20'
WHERE enr_on = 'EN10312761937';

-- enr_on: EN10122762660  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10122762660';

-- enr_on: EN10332762174  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10332762174';

-- enr_on: EN10142762220  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10142762220';

-- enr_on: EN10272762082  |  admission_date: 2025-12-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-23'
WHERE enr_on = 'EN10272762082';

-- enr_on: EN10172762628  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762628';

-- enr_on: EN10312762286  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10312762286';

-- enr_on: EN10312762285  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10312762285';

-- enr_on: EN10192762192  |  admission_date: 2025-12-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-26'
WHERE enr_on = 'EN10192762192';

-- enr_on: EN10172762266  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10172762266';

-- enr_on: EN10172762267  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10172762267';

-- enr_on: EN10172762629  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762629';

-- enr_on: EN10512762424  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10512762424';

-- enr_on: EN10792762304  |  admission_date: 2025-12-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-27'
WHERE enr_on = 'EN10792762304';

-- enr_on: EN10792762794  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10792762794';

-- enr_on: EN10172762624  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762624';

-- enr_on: EN10792762795  |  admission_date: 2026-01-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-03'
WHERE enr_on = 'EN10792762795';

-- enr_on: EN10372762384  |  admission_date: 2025-12-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-29'
WHERE enr_on = 'EN10372762384';

-- enr_on: EN10172762614  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762614';

-- enr_on: EN10272762541  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10272762541';

-- enr_on: EN10172762625  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762625';

-- enr_on: EN10312762506  |  admission_date: 2025-10-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-29'
WHERE enr_on = 'EN10312762506';

-- enr_on: EN10312762497  |  admission_date: 2025-10-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-29'
WHERE enr_on = 'EN10312762497';

-- enr_on: EN10312762512  |  admission_date: 2025-09-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-09-30'
WHERE enr_on = 'EN10312762512';

-- enr_on: EN10312762507  |  admission_date: 2025-10-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-27'
WHERE enr_on = 'EN10312762507';

-- enr_on: EN10312762514  |  admission_date: 2025-09-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-09-30'
WHERE enr_on = 'EN10312762514';

-- enr_on: EN10312762508  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10312762508';

-- enr_on: EN10272762484  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10272762484';

-- enr_on: EN10312762509  |  admission_date: 2025-09-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-09-30'
WHERE enr_on = 'EN10312762509';

-- enr_on: EN10372762483  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10372762483';

-- enr_on: EN10312762510  |  admission_date: 2025-10-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-27'
WHERE enr_on = 'EN10312762510';

-- enr_on: EN10312762495  |  admission_date: 2025-10-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-27'
WHERE enr_on = 'EN10312762495';

-- enr_on: EN10312762517  |  admission_date: 2025-10-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-17'
WHERE enr_on = 'EN10312762517';

-- enr_on: EN10312762513  |  admission_date: 2025-09-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-09-30'
WHERE enr_on = 'EN10312762513';

-- enr_on: EN10312762515  |  admission_date: 2025-10-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-10-30'
WHERE enr_on = 'EN10312762515';

-- enr_on: EN10372762523  |  admission_date: 2025-12-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-30'
WHERE enr_on = 'EN10372762523';

-- enr_on: EN10272762654  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10272762654';

-- enr_on: EN10172762611  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762611';

-- enr_on: EN10552762658  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10552762658';

-- enr_on: EN10172762605  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762605';

-- enr_on: EN10372762632  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10372762632';

-- enr_on: EN10272762656  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10272762656';

-- enr_on: EN10172762655  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10172762655';

-- enr_on: EN10192763131  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763131';

-- enr_on: EN10592773792  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10592773792';

-- enr_on: EN10192763147  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763147';

-- enr_on: EN10192763146  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763146';

-- enr_on: EN10192763145  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763145';

-- enr_on: EN10192763148  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763148';

-- enr_on: EN10192763144  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763144';

-- enr_on: EN10192763132  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763132';

-- enr_on: EN10192763127  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763127';

-- enr_on: EN10192763125  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763125';

-- enr_on: EN10172763094  |  admission_date: 2026-01-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-10'
WHERE enr_on = 'EN10172763094';

-- enr_on: EN10172763104  |  admission_date: 2026-01-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-10'
WHERE enr_on = 'EN10172763104';

-- enr_on: EN10192763126  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763126';

-- enr_on: EN10672763122  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10672763122';

-- enr_on: EN10672763124  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10672763124';

-- enr_on: EN10192763133  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763133';

-- enr_on: EN10172765105  |  admission_date: 2026-02-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-02'
WHERE enr_on = 'EN10172765105';

-- enr_on: EN10272765119  |  admission_date: 2026-02-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-02'
WHERE enr_on = 'EN10272765119';

-- enr_on: EN10532765138  |  admission_date: 2026-02-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-02'
WHERE enr_on = 'EN10532765138';

-- enr_on: EN10192765766  |  admission_date: 2026-02-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-06'
WHERE enr_on = 'EN10192765766';

-- enr_on: EN10192765851  |  admission_date: 2026-02-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-06'
WHERE enr_on = 'EN10192765851';

-- enr_on: EN10532773344  |  admission_date: 2026-03-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-13'
WHERE enr_on = 'EN10532773344';

-- enr_on: EN10532773331  |  admission_date: 2026-03-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-13'
WHERE enr_on = 'EN10532773331';

-- enr_on: EN10332773694  |  admission_date: 2026-03-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-16'
WHERE enr_on = 'EN10332773694';

-- enr_on: EN10352773317  |  admission_date: 2026-03-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-13'
WHERE enr_on = 'EN10352773317';

-- enr_on: EN10252773678  |  admission_date: 2026-03-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-16'
WHERE enr_on = 'EN10252773678';

-- enr_on: EN10142773343  |  admission_date: 2026-03-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-13'
WHERE enr_on = 'EN10142773343';

-- enr_on: EN10272773417  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10272773417';

-- enr_on: EN10332773805  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10332773805';

-- enr_on: EN10332773806  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10332773806';

-- enr_on: EN10192773707  |  admission_date: 2026-03-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-16'
WHERE enr_on = 'EN10192773707';

-- enr_on: EN10332773852  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10332773852';

-- enr_on: EN10172773826  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10172773826';

-- enr_on: EN10172773851  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10172773851';

-- enr_on: EN10172773857  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10172773857';

-- enr_on: EN10672773861  |  admission_date: 2026-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-17'
WHERE enr_on = 'EN10672773861';

-- enr_on: EN10332551573  |  admission_date: 2025-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-17'
WHERE enr_on = 'EN10332551573';

-- enr_on: EN10602551553  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10602551553';

-- enr_on: EN10492551973  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10492551973';

-- enr_on: EN10272551978  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10272551978';

-- enr_on: EN10552555050  |  admission_date: 2025-07-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-09'
WHERE enr_on = 'EN10552555050';

-- enr_on: EN10212763465  |  admission_date: 2026-01-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-14'
WHERE enr_on = 'EN10212763465';

-- enr_on: EN10512763895  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10512763895';

-- enr_on: EN10272762682  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10272762682';

-- enr_on: EN10672763199  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10672763199';

-- enr_on: EN10212763629  |  admission_date: 2026-01-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-18'
WHERE enr_on = 'EN10212763629';

-- enr_on: EN10812765221  |  admission_date: 2026-02-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-03'
WHERE enr_on = 'EN10812765221';

-- enr_on: EN10122773957  |  admission_date: 2026-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-19'
WHERE enr_on = 'EN10122773957';

-- enr_on: EN10332763477  |  admission_date: 2026-01-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-14'
WHERE enr_on = 'EN10332763477';

-- enr_on: EN10392765978  |  admission_date: 2026-02-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-06'
WHERE enr_on = 'EN10392765978';

-- enr_on: EN10172763675  |  admission_date: 2026-01-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-19'
WHERE enr_on = 'EN10172763675';

-- enr_on: EN10172763763  |  admission_date: 2026-01-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-20'
WHERE enr_on = 'EN10172763763';

-- enr_on: EN10172763762  |  admission_date: 2026-01-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-20'
WHERE enr_on = 'EN10172763762';

-- enr_on: EN10142762671  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10142762671';

-- enr_on: EN10272762663  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10272762663';

-- enr_on: EN10272762667  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10272762667';

-- enr_on: EN10552762672  |  admission_date: 2025-12-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-12-31'
WHERE enr_on = 'EN10552762672';

-- enr_on: EN10392765984  |  admission_date: 2026-02-06
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-06'
WHERE enr_on = 'EN10392765984';

-- enr_on: EN11032763860  |  admission_date: 2026-01-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-22'
WHERE enr_on = 'EN11032763860';

-- enr_on: EN10572763904  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10572763904';

-- enr_on: EN10392763277  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10392763277';

-- enr_on: EN10472763447  |  admission_date: 2026-01-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-13'
WHERE enr_on = 'EN10472763447';

-- enr_on: EN10172763907  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10172763907';

-- enr_on: EN10352763553  |  admission_date: 2026-01-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-16'
WHERE enr_on = 'EN10352763553';

-- enr_on: EN10172763803  |  admission_date: 2026-01-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-21'
WHERE enr_on = 'EN10172763803';

-- enr_on: EN10172763333  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10172763333';

-- enr_on: EN10312763219  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10312763219';

-- enr_on: EN10512763327  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10512763327';

-- enr_on: EN10192763157  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763157';

-- enr_on: EN10192763154  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763154';

-- enr_on: EN10312763192  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10312763192';

-- enr_on: EN10192763260  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10192763260';

-- enr_on: EN10512763160  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10512763160';

-- enr_on: EN10192763166  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763166';

-- enr_on: EN10192763244  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763244';

-- enr_on: EN10192763261  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10192763261';

-- enr_on: EN10312763224  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10312763224';

-- enr_on: EN10192763213  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763213';

-- enr_on: EN10312763306  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10312763306';

-- enr_on: EN10312763309  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10312763309';

-- enr_on: EN10512763217  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10512763217';

-- enr_on: EN10192763222  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763222';

-- enr_on: EN10192763240  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763240';

-- enr_on: EN10192763248  |  admission_date: 2026-01-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-11'
WHERE enr_on = 'EN10192763248';

-- enr_on: EN10312763343  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10312763343';

-- enr_on: EN10372763823  |  admission_date: 2026-01-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-22'
WHERE enr_on = 'EN10372763823';

-- enr_on: EN10332763509  |  admission_date: 2026-01-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-15'
WHERE enr_on = 'EN10332763509';

-- enr_on: EN10632763417  |  admission_date: 2026-01-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-13'
WHERE enr_on = 'EN10632763417';

-- enr_on: EN10192763331  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10192763331';

-- enr_on: EN10572763911  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10572763911';

-- enr_on: EN10632763478  |  admission_date: 2026-01-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-14'
WHERE enr_on = 'EN10632763478';

-- enr_on: EN10332763502  |  admission_date: 2026-01-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-15'
WHERE enr_on = 'EN10332763502';

-- enr_on: EN10332763501  |  admission_date: 2026-01-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-15'
WHERE enr_on = 'EN10332763501';

-- enr_on: EN10122763884  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10122763884';

-- enr_on: EN10122763885  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10122763885';

-- enr_on: EN10372763579  |  admission_date: 2026-01-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-17'
WHERE enr_on = 'EN10372763579';

-- enr_on: EN10332763523  |  admission_date: 2026-01-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-15'
WHERE enr_on = 'EN10332763523';

-- enr_on: EN10332763657  |  admission_date: 2026-01-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-19'
WHERE enr_on = 'EN10332763657';

-- enr_on: EN10652765178  |  admission_date: 2026-02-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-03'
WHERE enr_on = 'EN10652765178';

-- enr_on: EN10122763882  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10122763882';

-- enr_on: EN10672763982  |  admission_date: 2026-01-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-24'
WHERE enr_on = 'EN10672763982';

-- enr_on: EN10332763782  |  admission_date: 2026-01-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-21'
WHERE enr_on = 'EN10332763782';

-- enr_on: EN10142763679  |  admission_date: 2026-01-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-19'
WHERE enr_on = 'EN10142763679';

-- enr_on: EN10472763761  |  admission_date: 2026-01-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-20'
WHERE enr_on = 'EN10472763761';

-- enr_on: EN10312763941  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10312763941';

-- enr_on: EN10612763902  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10612763902';

-- enr_on: EN10532763832  |  admission_date: 2026-01-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-22'
WHERE enr_on = 'EN10532763832';

-- enr_on: EN10172763908  |  admission_date: 2026-01-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-23'
WHERE enr_on = 'EN10172763908';

-- enr_on: EN10512765242  |  admission_date: 2026-02-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-03'
WHERE enr_on = 'EN10512765242';

-- enr_on: EN10272765226  |  admission_date: 2026-02-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-03'
WHERE enr_on = 'EN10272765226';

-- enr_on: EN10252765185  |  admission_date: 2026-02-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-03'
WHERE enr_on = 'EN10252765185';

-- enr_on: EN10122773958  |  admission_date: 2026-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-19'
WHERE enr_on = 'EN10122773958';

-- enr_on: EN10212773914  |  admission_date: 2026-03-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-18'
WHERE enr_on = 'EN10212773914';

-- enr_on: EN10172773752  |  admission_date: 2026-03-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-16'
WHERE enr_on = 'EN10172773752';

-- enr_on: EN10292773440  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10292773440';

-- enr_on: EN10292773433  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10292773433';

-- enr_on: EN10312773495  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10312773495';

-- enr_on: EN10292773511  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10292773511';

-- enr_on: EN10292773486  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10292773486';

-- enr_on: EN10142773501  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10142773501';

-- enr_on: EN10552773905  |  admission_date: 2026-03-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-18'
WHERE enr_on = 'EN10552773905';

-- enr_on: EN10532774026  |  admission_date: 2026-03-20
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-20'
WHERE enr_on = 'EN10532774026';

-- enr_on: EN10882551525  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10882551525';

-- enr_on: EN10592551518  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10592551518';

-- enr_on: EN10372551523  |  admission_date: 2025-03-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-26'
WHERE enr_on = 'EN10372551523';

-- enr_on: EN10672551515  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10672551515';

-- enr_on: EN10192551500  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10192551500';

-- enr_on: EN10552551494  |  admission_date: 2025-04-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-04'
WHERE enr_on = 'EN10552551494';

-- enr_on: EN11032551495  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN11032551495';

-- enr_on: EN10672551459  |  admission_date: 2025-04-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-07'
WHERE enr_on = 'EN10672551459';

-- enr_on: EN10192552957  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10192552957';

-- enr_on: EN10342552942  |  admission_date: 2025-04-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-30'
WHERE enr_on = 'EN10342552942';

-- enr_on: EN10312552455  |  admission_date: 2025-05-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-05-22'
WHERE enr_on = 'EN10312552455';

-- enr_on: EN10172553323  |  admission_date: 2025-06-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-09'
WHERE enr_on = 'EN10172553323';

-- enr_on: EN10192554497  |  admission_date: 2025-06-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-30'
WHERE enr_on = 'EN10192554497';

-- enr_on: EN10392553597  |  admission_date: 2025-08-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-08-12'
WHERE enr_on = 'EN10392553597';

-- enr_on: EN10592774117  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10592774117';

-- enr_on: EN10192763542  |  admission_date: 2026-01-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-15'
WHERE enr_on = 'EN10192763542';

-- enr_on: EN10592774199  |  admission_date: 2026-03-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-23'
WHERE enr_on = 'EN10592774199';

-- enr_on: EN10172763373  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10172763373';

-- enr_on: EN10172763389  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10172763389';

-- enr_on: EN10632763354  |  admission_date: 2026-01-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-01-12'
WHERE enr_on = 'EN10632763354';

-- enr_on: EN10172766693  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10172766693';

-- enr_on: EN10372766707  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10372766707';

-- enr_on: EN10372766700  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10372766700';

-- enr_on: EN10372766620  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10372766620';

-- enr_on: EN10372766708  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10372766708';

-- enr_on: EN10372766702  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10372766702';

-- enr_on: EN10492765268  |  admission_date: 2026-02-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-04'
WHERE enr_on = 'EN10492765268';

-- enr_on: EN10492765270  |  admission_date: 2026-02-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-04'
WHERE enr_on = 'EN10492765270';

-- enr_on: EN10492765284  |  admission_date: 2026-02-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-04'
WHERE enr_on = 'EN10492765284';

-- enr_on: EN10172766735  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10172766735';

-- enr_on: EN10272766138  |  admission_date: 2026-02-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-07'
WHERE enr_on = 'EN10272766138';

-- enr_on: EN10692766221  |  admission_date: 2026-02-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-07'
WHERE enr_on = 'EN10692766221';

-- enr_on: EN10272766668  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10272766668';

-- enr_on: EN10272766561  |  admission_date: 2026-02-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-09'
WHERE enr_on = 'EN10272766561';

-- enr_on: EN10292773548  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10292773548';

-- enr_on: EN10812773980  |  admission_date: 2026-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-19'
WHERE enr_on = 'EN10812773980';

-- enr_on: EN10142773565  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10142773565';

-- enr_on: EN10192773560  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10192773560';

-- enr_on: EN10672773577  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10672773577';

-- enr_on: EN10672773578  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10672773578';

-- enr_on: EN10192773600  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10192773600';

-- enr_on: EN10792773617  |  admission_date: 2026-03-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-14'
WHERE enr_on = 'EN10792773617';

-- enr_on: EN10312774146  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10312774146';

-- enr_on: EN10142774084  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10142774084';

-- enr_on: EN10192773971  |  admission_date: 2026-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-19'
WHERE enr_on = 'EN10192773971';

-- enr_on: EN10192773987  |  admission_date: 2026-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-19'
WHERE enr_on = 'EN10192773987';

-- enr_on: EN10192774125  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10192774125';

-- enr_on: EN10272774167  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10272774167';

-- enr_on: EN10532774078  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10532774078';

-- enr_on: EN10142774113  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10142774113';

-- enr_on: EN10142774098  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10142774098';

-- enr_on: EN10692774121  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10692774121';

-- enr_on: EN10532774119  |  admission_date: 2026-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-21'
WHERE enr_on = 'EN10532774119';

-- enr_on: EN10692774197  |  admission_date: 2026-03-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-23'
WHERE enr_on = 'EN10692774197';

-- enr_on: EN10142774195  |  admission_date: 2026-03-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-23'
WHERE enr_on = 'EN10142774195';

-- enr_on: EN10122551580  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10122551580';

-- enr_on: EN10562551695  |  admission_date: 2025-04-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-11'
WHERE enr_on = 'EN10562551695';

-- enr_on: EN10362551696  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10362551696';

-- enr_on: EN10362551686  |  admission_date: 2025-06-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-27'
WHERE enr_on = 'EN10362551686';

-- enr_on: EN10722551684  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10722551684';

-- enr_on: EN10192551501  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10192551501';

-- enr_on: EN10292551507  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10292551507';

-- enr_on: EN10692551512  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10692551512';

-- enr_on: EN10342555415  |  admission_date: 2025-07-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-05'
WHERE enr_on = 'EN10342555415';

-- enr_on: EN10392768724  |  admission_date: 2026-02-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-18'
WHERE enr_on = 'EN10392768724';

-- enr_on: EN10122766269  |  admission_date: 2026-02-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-07'
WHERE enr_on = 'EN10122766269';

-- enr_on: EN10372766836  |  admission_date: 2026-02-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-10'
WHERE enr_on = 'EN10372766836';

-- enr_on: EN10172766958  |  admission_date: 2026-02-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-10'
WHERE enr_on = 'EN10172766958';

-- enr_on: EN10492766900  |  admission_date: 2026-02-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-10'
WHERE enr_on = 'EN10492766900';

-- enr_on: EN10472767714  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10472767714';

-- enr_on: EN10672551543  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10672551543';

-- enr_on: EN10672551566  |  admission_date: 2025-03-17
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-17'
WHERE enr_on = 'EN10672551566';

-- enr_on: EN10342551563  |  admission_date: 2025-04-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-03'
WHERE enr_on = 'EN10342551563';

-- enr_on: EN10602551547  |  admission_date: 2025-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-19'
WHERE enr_on = 'EN10602551547';

-- enr_on: EN11032551536  |  admission_date: 2025-03-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-24'
WHERE enr_on = 'EN11032551536';

-- enr_on: EN10122551568  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10122551568';

-- enr_on: EN10552551551  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10552551551';

-- enr_on: EN10612552966  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10612552966';

-- enr_on: EN10552552403  |  admission_date: 2025-07-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-25'
WHERE enr_on = 'EN10552552403';

-- enr_on: EN10212767584  |  admission_date: 2026-02-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-13'
WHERE enr_on = 'EN10212767584';

-- enr_on: EN10212767622  |  admission_date: 2026-02-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-13'
WHERE enr_on = 'EN10212767622';

-- enr_on: EN10172768140  |  admission_date: 2026-02-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-16'
WHERE enr_on = 'EN10172768140';

-- enr_on: EN10372767011  |  admission_date: 2026-02-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-10'
WHERE enr_on = 'EN10372767011';

-- enr_on: EN11032767385  |  admission_date: 2026-02-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-12'
WHERE enr_on = 'EN11032767385';

-- enr_on: EN10292767750  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10292767750';

-- enr_on: EN10252767564  |  admission_date: 2026-02-13
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-13'
WHERE enr_on = 'EN10252767564';

-- enr_on: EN10352767790  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10352767790';

-- enr_on: EN11032767754  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN11032767754';

-- enr_on: EN10352767791  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10352767791';

-- enr_on: EN10532768738  |  admission_date: 2026-02-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-18'
WHERE enr_on = 'EN10532768738';

-- enr_on: EN10692769001  |  admission_date: 2026-02-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-19'
WHERE enr_on = 'EN10692769001';

-- enr_on: EN10272551567  |  admission_date: 2025-06-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-06-21'
WHERE enr_on = 'EN10272551567';

-- enr_on: EN10672551516  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10672551516';

-- enr_on: EN10672551514  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10672551514';

-- enr_on: EN10672551578  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10672551578';

-- enr_on: EN10672552943  |  admission_date: 2025-04-30
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-30'
WHERE enr_on = 'EN10672552943';

-- enr_on: EN10372552461  |  admission_date: 2025-05-16
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-05-16'
WHERE enr_on = 'EN10372552461';

-- enr_on: EN10332767453  |  admission_date: 2026-02-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-12'
WHERE enr_on = 'EN10332767453';

-- enr_on: EN10332767460  |  admission_date: 2026-02-12
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-12'
WHERE enr_on = 'EN10332767460';

-- enr_on: EN10272767837  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10272767837';

-- enr_on: EN10292767864  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10292767864';

-- enr_on: EN10532769598  |  admission_date: 2026-02-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-21'
WHERE enr_on = 'EN10532769598';

-- enr_on: EN10192769526  |  admission_date: 2026-02-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-21'
WHERE enr_on = 'EN10192769526';

-- enr_on: EN10372551534  |  admission_date: 2025-03-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-26'
WHERE enr_on = 'EN10372551534';

-- enr_on: EN10372553177  |  admission_date: 2025-05-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-05-31'
WHERE enr_on = 'EN10372553177';

-- enr_on: EN10172767172  |  admission_date: 2026-02-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-11'
WHERE enr_on = 'EN10172767172';

-- enr_on: EN10532767167  |  admission_date: 2026-02-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-11'
WHERE enr_on = 'EN10532767167';

-- enr_on: EN10312767894  |  admission_date: 2026-02-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-14'
WHERE enr_on = 'EN10312767894';

-- enr_on: EN10532551540  |  admission_date: 2025-03-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-21'
WHERE enr_on = 'EN10532551540';

-- enr_on: EN10892555780  |  admission_date: 2025-07-10
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-07-10'
WHERE enr_on = 'EN10892555780';

-- enr_on: EN10252767228  |  admission_date: 2026-02-11
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-11'
WHERE enr_on = 'EN10252767228';

-- enr_on: EN10652769752  |  admission_date: 2026-02-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-21'
WHERE enr_on = 'EN10652769752';

-- enr_on: EN10652769755  |  admission_date: 2026-02-21
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-21'
WHERE enr_on = 'EN10652769755';

-- enr_on: EN10492551538  |  admission_date: 2025-04-03
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-03'
WHERE enr_on = 'EN10492551538';

-- enr_on: EN10592551509  |  admission_date: 2025-03-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-26'
WHERE enr_on = 'EN10592551509';

-- enr_on: EN10392551529  |  admission_date: 2025-04-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-04'
WHERE enr_on = 'EN10392551529';

-- enr_on: EN10212552184  |  admission_date: 2025-04-14
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-14'
WHERE enr_on = 'EN10212552184';

-- enr_on: EN10892552194  |  admission_date: 2025-04-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-15'
WHERE enr_on = 'EN10892552194';

-- enr_on: EN10452552310  |  admission_date: 2025-08-07
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-08-07'
WHERE enr_on = 'EN10452552310';

-- enr_on: EN10352770098  |  admission_date: 2026-02-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-23'
WHERE enr_on = 'EN10352770098';

-- enr_on: EN10252770131  |  admission_date: 2026-02-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-23'
WHERE enr_on = 'EN10252770131';

-- enr_on: EN10312770138  |  admission_date: 2026-02-23
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-23'
WHERE enr_on = 'EN10312770138';

-- enr_on: EN10212551546  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10212551546';

-- enr_on: EN10272552962  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10272552962';

-- enr_on: EN10312551535  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10312551535';

-- enr_on: EN10272551556  |  admission_date: 2025-03-18
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-18'
WHERE enr_on = 'EN10272551556';

-- enr_on: EN10942551532  |  admission_date: 2025-03-19
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-19'
WHERE enr_on = 'EN10942551532';

-- enr_on: EN10232770562  |  admission_date: 2025-03-22
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-22'
WHERE enr_on = 'EN10232770562';

-- enr_on: EN10212551562  |  admission_date: 2025-04-01
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-01'
WHERE enr_on = 'EN10212551562';

-- enr_on: EN10462552958  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10462552958';

-- enr_on: EN10212552961  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10212552961';

-- enr_on: EN10692551574  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10692551574';

-- enr_on: EN10212552953  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10212552953';

-- enr_on: EN10462552950  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10462552950';

-- enr_on: EN10272552951  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10272552951';

-- enr_on: EN10272552952  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10272552952';

-- enr_on: EN10172770459  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10172770459';

-- enr_on: EN10532770320  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10532770320';

-- enr_on: EN10332770392  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770392';

-- enr_on: EN10332770393  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770393';

-- enr_on: EN10332770370  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770370';

-- enr_on: EN10332770380  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770380';

-- enr_on: EN10332770398  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770398';

-- enr_on: EN10332770357  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10332770357';

-- enr_on: EN10792770488  |  admission_date: 2026-02-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-24'
WHERE enr_on = 'EN10792770488';

-- enr_on: EN10492551693  |  admission_date: 2025-04-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-02'
WHERE enr_on = 'EN10492551693';

-- enr_on: EN10612551972  |  admission_date: 2025-03-31
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-31'
WHERE enr_on = 'EN10612551972';

-- enr_on: EN10612552860  |  admission_date: 2025-04-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-04'
WHERE enr_on = 'EN10612552860';

-- enr_on: EN10492552964  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10492552964';

-- enr_on: EN10172771220  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10172771220';

-- enr_on: EN10172771190  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10172771190';

-- enr_on: EN10172771365  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10172771365';

-- enr_on: EN10172771223  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10172771223';

-- enr_on: EN10172771366  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10172771366';

-- enr_on: EN10532771265  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10532771265';

-- enr_on: EN10532551572  |  admission_date: 2025-04-08
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-08'
WHERE enr_on = 'EN10532551572';

-- enr_on: EN10532551555  |  admission_date: 2025-04-01
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-01'
WHERE enr_on = 'EN10532551555';

-- enr_on: EN10132552956  |  admission_date: 2025-04-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-28'
WHERE enr_on = 'EN10132552956';

-- enr_on: EN10532552793  |  admission_date: 2025-04-26
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-26'
WHERE enr_on = 'EN10532552793';

-- enr_on: EN10342552944  |  admission_date: 2025-04-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-29'
WHERE enr_on = 'EN10342552944';

-- enr_on: EN10532552945  |  admission_date: 2025-05-02
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-05-02'
WHERE enr_on = 'EN10532552945';

-- enr_on: EN10142771551  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10142771551';

-- enr_on: EN10172771733  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771733';

-- enr_on: EN10172771716  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771716';

-- enr_on: EN10172771759  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771759';

-- enr_on: EN10172771718  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771718';

-- enr_on: EN10172770800  |  admission_date: 2026-02-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-25'
WHERE enr_on = 'EN10172770800';

-- enr_on: EN10172770801  |  admission_date: 2026-02-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-25'
WHERE enr_on = 'EN10172770801';

-- enr_on: EN10472771783  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10472771783';

-- enr_on: EN10252771303  |  admission_date: 2026-02-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-27'
WHERE enr_on = 'EN10252771303';

-- enr_on: EN10272771937  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10272771937';

-- enr_on: EN10172771583  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771583';

-- enr_on: EN10172771769  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771769';

-- enr_on: EN10192771614  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10192771614';

-- enr_on: EN10172771761  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771761';

-- enr_on: EN10172771770  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10172771770';

-- enr_on: EN10672771813  |  admission_date: 2026-02-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-02-28'
WHERE enr_on = 'EN10672771813';

-- enr_on: EN10532551576  |  admission_date: 2025-03-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-24'
WHERE enr_on = 'EN10532551576';

-- enr_on: EN10272551559  |  admission_date: 2025-03-24
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-24'
WHERE enr_on = 'EN10272551559';

-- enr_on: EN10142551561  |  admission_date: 2025-03-27
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-27'
WHERE enr_on = 'EN10142551561';

-- enr_on: EN10882551526  |  admission_date: 2025-03-25
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-25'
WHERE enr_on = 'EN10882551526';

-- enr_on: EN10192551502  |  admission_date: 2025-03-28
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-03-28'
WHERE enr_on = 'EN10192551502';

-- enr_on: EN10502551683  |  admission_date: 2025-04-01
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-01'
WHERE enr_on = 'EN10502551683';

-- enr_on: EN10192551497  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10192551497';

-- enr_on: EN10192551496  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10192551496';

-- enr_on: EN10592551548  |  admission_date: 2025-04-05
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-05'
WHERE enr_on = 'EN10592551548';

-- enr_on: EN10752551493  |  admission_date: 2025-04-04
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-04'
WHERE enr_on = 'EN10752551493';

-- enr_on: EN10552551968  |  admission_date: 2025-04-08
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-08'
WHERE enr_on = 'EN10552551968';

-- enr_on: EN10882551676  |  admission_date: 2025-04-09
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-09'
WHERE enr_on = 'EN10882551676';

-- enr_on: EN10462552197  |  admission_date: 2025-04-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-15'
WHERE enr_on = 'EN10462552197';

-- enr_on: EN10892552196  |  admission_date: 2025-04-15
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-04-15'
WHERE enr_on = 'EN10892552196';

-- enr_on: EN10862555571  |  admission_date: 2025-08-29
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2025-08-29'
WHERE enr_on = 'EN10862555571';

-- enr_on: EN10472772026  |  admission_date: 2026-03-01
UPDATE mdm_ac_student_academic_details
  SET admission_date = '2026-03-01'
WHERE enr_on = 'EN10472772026';

COMMIT;

-- Total UPDATEs : 630