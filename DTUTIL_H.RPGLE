**FREE
// ================================================================
// DTUTIL_H -- Prototype copybook for DTUTIL service program
// ================================================================
// /COPY or /INCLUDE this in any program that calls DTUTIL.
//
// Usage:
//   /INCLUDE dateutil/DTUTIL_H
//   DCL-S myDate DATE INZ(D'2026-03-26');
//   DCL-S bdays  INT(10);
//   bdays = dt_bdays(D'2026-01-01' : myDate);
//
// (c) 2026 Zane Hambly. Apache 2.0.
// ================================================================

// ---- Calendar Queries ----

DCL-PR dt_isleap IND EXTPROC('DT_ISLEAP');
  year INT(10) CONST;
END-PR;

DCL-PR dt_dim INT(10) EXTPROC('DT_DIM');
  year  INT(10) CONST;
  month INT(10) CONST;
END-PR;

DCL-PR dt_doy INT(10) EXTPROC('DT_DOY');
  inDate DATE CONST;
END-PR;

DCL-PR dt_dow INT(10) EXTPROC('DT_DOW');
  inDate DATE CONST;
END-PR;

DCL-PR dt_valid IND EXTPROC('DT_VALID');
  year  INT(10) CONST;
  month INT(10) CONST;
  day   INT(10) CONST;
END-PR;

// ---- ISO Week ----

DCL-PR dt_isoweek INT(10) EXTPROC('DT_ISOWEEK');
  inDate DATE CONST;
END-PR;

DCL-PR dt_isowkyr INT(10) EXTPROC('DT_ISOWKYR');
  inDate DATE CONST;
END-PR;

// ---- Quarter Arithmetic ----

DCL-PR dt_qtr INT(10) EXTPROC('DT_QTR');
  inDate DATE CONST;
END-PR;

DCL-PR dt_qtrst DATE EXTPROC('DT_QTRST');
  inDate DATE CONST;
END-PR;

DCL-PR dt_qtred DATE EXTPROC('DT_QTRED');
  inDate DATE CONST;
END-PR;

// ---- Month Boundaries ----

DCL-PR dt_eom DATE EXTPROC('DT_EOM');
  inDate DATE CONST;
END-PR;

DCL-PR dt_bom DATE EXTPROC('DT_BOM');
  inDate DATE CONST;
END-PR;

// ---- Weekday / Weekend ----

DCL-PR dt_iswkd IND EXTPROC('DT_ISWKD');
  inDate DATE CONST;
END-PR;

DCL-PR dt_iswke IND EXTPROC('DT_ISWKE');
  inDate DATE CONST;
END-PR;

DCL-PR dt_nxwkd DATE EXTPROC('DT_NXWKD');
  inDate DATE CONST;
END-PR;

DCL-PR dt_pvwkd DATE EXTPROC('DT_PVWKD');
  inDate DATE CONST;
END-PR;

// ---- Business Days ----

DCL-PR dt_bdays INT(10) EXTPROC('DT_BDAYS');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_addbd DATE EXTPROC('DT_ADDBD');
  inDate DATE CONST;
  nDays  INT(10) CONST;
END-PR;

// ---- NZ Business Days (excl. public holidays) ----

DCL-PR dt_nzbdy INT(10) EXTPROC('DT_NZBDY');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

// ---- Holidays ----

DCL-PR dt_easter DATE EXTPROC('DT_EASTER');
  year INT(10) CONST;
END-PR;

DCL-PR dt_gfri DATE EXTPROC('DT_GFRI');
  year INT(10) CONST;
END-PR;

DCL-PR dt_emon DATE EXTPROC('DT_EMON');
  year INT(10) CONST;
END-PR;

DCL-PR dt_mtk DATE EXTPROC('DT_MTK');
  year INT(10) CONST;
END-PR;

DCL-PR dt_nzhol IND EXTPROC('DT_NZHOL');
  inDate DATE CONST;
END-PR;

// ---- Date Arithmetic ----

DCL-PR dt_dbtwn INT(10) EXTPROC('DT_DBTWN');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_adddy DATE EXTPROC('DT_ADDDY');
  inDate DATE CONST;
  nDays  INT(10) CONST;
END-PR;

DCL-PR dt_iseom IND EXTPROC('DT_ISEOM');
  inDate DATE CONST;
END-PR;

// ---- Day-Count Conventions (finance) ----

DCL-PR dt_aa PACKED(15 : 10) EXTPROC('DT_AA');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_a360 PACKED(15 : 10) EXTPROC('DT_A360');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_a365 PACKED(15 : 10) EXTPROC('DT_A365');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_30360 PACKED(15 : 10) EXTPROC('DT_30360');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_30e PACKED(15 : 10) EXTPROC('DT_30E');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

DCL-PR dt_30365 PACKED(15 : 10) EXTPROC('DT_30365');
  date1 DATE CONST;
  date2 DATE CONST;
END-PR;

// ---- Age ----

DCL-PR dt_age INT(10) EXTPROC('DT_AGE');
  bDate DATE CONST;
  asOf  DATE CONST;
END-PR;

// ---- Formatting ----

DCL-PR dt_fmtiso CHAR(10) EXTPROC('DT_FMTISO');
  inDate DATE CONST;
END-PR;

DCL-PR dt_fmtusa CHAR(10) EXTPROC('DT_FMTUSA');
  inDate DATE CONST;
END-PR;

DCL-PR dt_fmteur CHAR(10) EXTPROC('DT_FMTEUR');
  inDate DATE CONST;
END-PR;
