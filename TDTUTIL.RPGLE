**FREE
// ================================================================
// TDTUTIL -- Test program for DTUTIL service program
// ================================================================
// Run on IBM i: CRTBNDRPG PGM(TDTUTIL) SRCSTMF('TDTUTIL.RPGLE')
//               CALL TDTUTIL
//
// If it says PASS for everything, buy yourself a flat white.
// If it says FAIL, well, at least you found out now and
// not during month-end processing.
//
// (c) 2026 Zane Hambly. Apache 2.0.
// ================================================================

CTL-OPT DFTACTGRP(*NO) ACTGRP(*NEW);

/INCLUDE dateutil/DTUTIL_H

DCL-S tPass INT(10) INZ(0);
DCL-S tFail INT(10) INZ(0);
DCL-S tName CHAR(40);
DCL-S msg   CHAR(52);


// ---- Minimal test harness ----
// The AS/400 equivalent of printf("PASS\n").

DCL-PROC chk;
  DCL-PI chk;
    name  CHAR(40) CONST;
    cond  IND CONST;
  END-PI;

  IF cond;
    msg = 'PASS: ' + %TRIMR(name);
    tPass = tPass + 1;
  ELSE;
    msg = 'FAIL: ' + %TRIMR(name);
    tFail = tFail + 1;
  ENDIF;
  DSPLY msg;
END-PROC;

DCL-PROC chki;
  DCL-PI chki;
    name  CHAR(40) CONST;
    got   INT(10) CONST;
    want  INT(10) CONST;
  END-PI;

  IF got = want;
    msg = 'PASS: ' + %TRIMR(name);
    tPass = tPass + 1;
  ELSE;
    msg = 'FAIL: ' + %TRIMR(name);
    tFail = tFail + 1;
  ENDIF;
  DSPLY msg;
END-PROC;

DCL-PROC chkd;
  DCL-PI chkd;
    name  CHAR(40) CONST;
    got   DATE CONST;
    want  DATE CONST;
  END-PI;

  IF got = want;
    msg = 'PASS: ' + %TRIMR(name);
    tPass = tPass + 1;
  ELSE;
    msg = 'FAIL: ' + %TRIMR(name);
    tFail = tFail + 1;
  ENDIF;
  DSPLY msg;
END-PROC;


// ================================================================
// Test cases
// ================================================================

// ---- Leap year ----
chk('leap: 2024 is leap' : dt_isleap(2024));
chk('leap: 2023 not leap' : NOT dt_isleap(2023));
chk('leap: 2000 is leap' : dt_isleap(2000));
chk('leap: 1900 not leap' : NOT dt_isleap(1900));
chk('leap: 2100 not leap' : NOT dt_isleap(2100));

// ---- Days in month ----
chki('dim: Jan' : dt_dim(2026 : 1) : 31);
chki('dim: Feb non-leap' : dt_dim(2023 : 2) : 28);
chki('dim: Feb leap' : dt_dim(2024 : 2) : 29);
chki('dim: Apr' : dt_dim(2026 : 4) : 30);
chki('dim: invalid month' : dt_dim(2026 : 13) : 0);

// ---- Day of week (ISO: 1=Mon..7=Sun) ----
// 2026-03-26 is a Thursday
chki('dow: 2026-03-26=Thu' : dt_dow(D'2026-03-26') : 4);
// 2026-03-22 is a Sunday
chki('dow: 2026-03-22=Sun' : dt_dow(D'2026-03-22') : 7);
// 2026-03-23 is a Monday
chki('dow: 2026-03-23=Mon' : dt_dow(D'2026-03-23') : 1);
// 2026-03-28 is a Saturday
chki('dow: 2026-03-28=Sat' : dt_dow(D'2026-03-28') : 6);

// ---- Day of year ----
chki('doy: Jan 1' : dt_doy(D'2026-01-01') : 1);
chki('doy: Mar 1 non-leap' : dt_doy(D'2026-03-01') : 60);
chki('doy: Mar 1 leap' : dt_doy(D'2024-03-01') : 61);
chki('doy: Dec 31 non-leap' : dt_doy(D'2026-12-31') : 365);
chki('doy: Dec 31 leap' : dt_doy(D'2024-12-31') : 366);

// ---- Validate ----
chk('valid: normal date' : dt_valid(2026 : 3 : 26));
chk('valid: Feb 29 leap' : dt_valid(2024 : 2 : 29));
chk('valid: Feb 29 non-leap' : NOT dt_valid(2023 : 2 : 29));
chk('valid: month 0' : NOT dt_valid(2026 : 0 : 1));
chk('valid: day 0' : NOT dt_valid(2026 : 1 : 0));

// ---- ISO week ----
// 2026-01-01 is Thursday → week 1
chki('isoweek: 2026-01-01' : dt_isoweek(D'2026-01-01') : 1);
// 2025-12-29 is Monday → could be week 1 of 2026
chki('isoweek: 2025-12-29' : dt_isoweek(D'2025-12-29') : 1);
chki('isowkyr: 2025-12-29' : dt_isowkyr(D'2025-12-29') : 2026);

// ---- Quarter ----
chki('qtr: Jan=Q1' : dt_qtr(D'2026-01-15') : 1);
chki('qtr: Apr=Q2' : dt_qtr(D'2026-04-01') : 2);
chki('qtr: Jul=Q3' : dt_qtr(D'2026-07-31') : 3);
chki('qtr: Dec=Q4' : dt_qtr(D'2026-12-25') : 4);
chkd('qtrst: Q1' : dt_qtrst(D'2026-02-15') : D'2026-01-01');
chkd('qtred: Q1' : dt_qtred(D'2026-02-15') : D'2026-03-31');
chkd('qtred: Q4' : dt_qtred(D'2026-11-15') : D'2026-12-31');

// ---- Month boundaries ----
chkd('eom: Feb non-leap' : dt_eom(D'2026-02-14') : D'2026-02-28');
chkd('eom: Feb leap' : dt_eom(D'2024-02-14') : D'2024-02-29');
chkd('bom: mid-month' : dt_bom(D'2026-07-19') : D'2026-07-01');
chk('iseom: last day' : dt_iseom(D'2026-03-31'));
chk('iseom: not last' : NOT dt_iseom(D'2026-03-30'));

// ---- Weekday/weekend ----
chk('iswkd: Thursday' : dt_iswkd(D'2026-03-26'));
chk('iswkd: Saturday' : NOT dt_iswkd(D'2026-03-28'));
chk('iswke: Sunday' : dt_iswke(D'2026-03-29'));
chkd('nxwkd: from Sat' : dt_nxwkd(D'2026-03-28') : D'2026-03-30');
chkd('pvwkd: from Sun' : dt_pvwkd(D'2026-03-29') : D'2026-03-27');

// ---- Business days ----
// Mon to Fri same week = 4 business days
chki('bdays: Mon-Fri' : dt_bdays(D'2026-03-23' : D'2026-03-27') : 4);
// Two full weeks Mon-Mon = 10 business days
chki('bdays: 2 weeks' : dt_bdays(D'2026-03-09' : D'2026-03-23') : 10);
chkd('addbd: +5 from Mon' : dt_addbd(D'2026-03-23' : 5) :
                             D'2026-03-30');
chkd('addbd: +1 from Fri' : dt_addbd(D'2026-03-27' : 1) :
                             D'2026-03-30');

// ---- Date arithmetic ----
chki('dbtwn: 10 days' : dt_dbtwn(D'2026-03-01' : D'2026-03-11') : 10);
chki('dbtwn: negative' : dt_dbtwn(D'2026-03-11' : D'2026-03-01') : -10);
chkd('adddy: +30' : dt_adddy(D'2026-01-01' : 30) : D'2026-01-31');
chkd('adddy: -1' : dt_adddy(D'2026-03-01' : -1) : D'2026-02-28');

// ---- Easter ----
// Easter 2026 is April 5
chkd('easter: 2026' : dt_easter(2026) : D'2026-04-05');
// Easter 2024 was March 31
chkd('easter: 2024' : dt_easter(2024) : D'2024-03-31');
chkd('gfri: 2026' : dt_gfri(2026) : D'2026-04-03');
chkd('emon: 2026' : dt_emon(2026) : D'2026-04-06');

// ---- NZ Holidays ----
// Good Friday 2026 = April 3
chk('nzhol: Good Friday' : dt_nzhol(D'2026-04-03'));
// Easter Monday 2026 = April 6
chk('nzhol: Easter Monday' : dt_nzhol(D'2026-04-06'));
// Waitangi Day 2026 = Feb 6 (Friday)
chk('nzhol: Waitangi' : dt_nzhol(D'2026-02-06'));
// Christmas 2026 = Dec 25 (Friday)
chk('nzhol: Christmas' : dt_nzhol(D'2026-12-25'));
// Random Tuesday — not a holiday
chk('nzhol: random Tue' : NOT dt_nzhol(D'2026-03-24'));

// ---- Matariki ----
// Te Kāhui o Matariki Public Holiday Act 2022
chkd('mtk: 2022' : dt_mtk(2022) : D'2022-06-24');
chkd('mtk: 2026' : dt_mtk(2026) : D'2026-07-10');
chkd('mtk: 2033' : dt_mtk(2033) : D'2033-06-24');
chkd('mtk: 2052' : dt_mtk(2052) : D'2052-06-21');
chk('nzhol: Matariki 2026' : dt_nzhol(D'2026-07-10'));
chk('nzhol: Matariki 2024' : dt_nzhol(D'2024-06-28'));
chk('nzhol: Matariki 2025' : dt_nzhol(D'2025-06-20'));
chk('nzhol: day before Matariki' : NOT dt_nzhol(D'2026-07-09'));

// ---- Age ----
chki('age: basic' : dt_age(D'1990-06-15' : D'2026-03-26') : 35);
chki('age: before bday' : dt_age(D'1990-06-15' : D'2026-06-14') : 35);
chki('age: on bday' : dt_age(D'1990-06-15' : D'2026-06-15') : 36);

// ---- Day count conventions ----
// 90 actual days / 360 = 0.25
chk('a360: 90 days' :
  dt_a360(D'2026-01-01' : D'2026-04-01') = 0.25);
// 90 actual days / 365 = 0.2465753...
chk('a365: 90 days' :
  dt_a365(D'2026-01-01' : D'2026-04-01') > 0.2465
  AND dt_a365(D'2026-01-01' : D'2026-04-01') < 0.2467);

// ---- Summary ----
msg = 'DONE: ' + %CHAR(tPass) + ' pass, ' + %CHAR(tFail)
      + ' fail';
DSPLY msg;

*INLR = *ON;
RETURN;
