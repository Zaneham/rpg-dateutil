DTUTIL -- Date Utility Service Program for ILE RPG IV
=====================================================

A collection of date procedures that RPG developers write from
scratch at least once per project. This aims to be the last time.

Install via MPB:
  mpb install rpg-dateutil

Then in your RPG source:
  /INCLUDE dateutil/DTUTIL_H

Compile as a service program:
  CRTRPGMOD MODULE(DTUTIL) SRCSTMF('dateutil/DTUTIL.RPGLE')
  CRTSRVPGM SRVPGM(DTUTIL) EXPORT(*ALL)

Bind to your program:
  CRTPGM PGM(MYPGM) MODULE(MYPGM) BNDSRVPGM(DTUTIL)


PROCEDURES
----------

Calendar Queries:
  dt_isleap(year)          Is year a leap year?
  dt_dim(year : month)     Days in month (1-12)
  dt_doy(date)             Day of year (1-366)
  dt_dow(date)             Day of week (1=Mon..7=Sun, ISO 8601)
  dt_valid(y : m : d)      Validate date components

ISO Week:
  dt_isoweek(date)         ISO 8601 week number (1-53)
  dt_isowkyr(date)         ISO week-year (may differ from calendar)

Quarter Arithmetic:
  dt_qtr(date)             Quarter number (1-4)
  dt_qtrst(date)           First day of quarter
  dt_qtred(date)           Last day of quarter

Month Boundaries:
  dt_eom(date)             Last day of month
  dt_bom(date)             First day of month
  dt_iseom(date)           Is end of month?

Weekday/Weekend:
  dt_iswkd(date)           Is weekday? (Mon-Fri)
  dt_iswke(date)           Is weekend? (Sat-Sun)
  dt_nxwkd(date)           Next weekday on or after
  dt_pvwkd(date)           Previous weekday on or before

Date Arithmetic:
  dt_dbtwn(d1 : d2)        Signed days between (d2 - d1)
  dt_adddy(date : n)       Add N calendar days

Business Days:
  dt_bdays(d1 : d2)        Weekday count between dates
  dt_addbd(date : n)       Add N business days
  dt_nzbdy(d1 : d2)        NZ business days (excl. holidays)

Holidays:
  dt_easter(year)          Easter Sunday (Gregorian)
  dt_gfri(year)            Good Friday
  dt_emon(year)            Easter Monday
  dt_mtk(year)             Matariki date (2022-2052)
  dt_nzhol(date)           Is NZ public holiday?

Day-Count Conventions (Finance):
  dt_aa(d1 : d2)           ACT/ACT (ISDA)
  dt_a360(d1 : d2)         ACT/360
  dt_a365(d1 : d2)         ACT/365
  dt_30360(d1 : d2)        30/360 (US/NASD)
  dt_30e(d1 : d2)          30E/360 (European)
  dt_30365(d1 : d2)        30/365 (Nordic)

Other:
  dt_age(birth : asOf)     Age in whole years
  dt_fmtiso(date)          Format as YYYY-MM-DD
  dt_fmtusa(date)          Format as MM/DD/YYYY
  dt_fmteur(date)          Format as DD.MM.YYYY


REQUIREMENTS
------------
ILE RPG IV, V7R3 or later (fully free-form).
No external dependencies.


NZ HOLIDAYS
-----------
Covers all 11 NZ public holidays per the Holidays Act 2003:
  - New Year's Day + Day After (with mondayisation)
  - Waitangi Day (with mondayisation)
  - ANZAC Day (with mondayisation)
  - Good Friday + Easter Monday
  - Matariki (legislated dates, 2022-2052)
  - King's Birthday (1st Monday of June)
  - Labour Day (4th Monday of October)
  - Christmas Day + Boxing Day (with mondayisation)

Does NOT include regional anniversary days.


LICENSE
-------
Apache 2.0. (c) 2026 Zane Hambly.
