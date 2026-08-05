# Awesome UTC

A curated list of resources about Coordinated Universal Time (UTC) —
the primary time standard by which the world regulates clocks and time.

---

**Table Of Contents**

<!-- toc -->

- [Standards and Specifications](#standards-and-specifications)
- [Authorities and Organizations](#authorities-and-organizations)
- [Time Scales and Relationships](#time-scales-and-relationships)
- [Leap Seconds](#leap-seconds)
- [Time Zone Database](#time-zone-database)
- [Time Servers](#time-servers)
- [Libraries](#libraries)
  - [Python](#python)
  - [JavaScript / TypeScript](#javascript--typescript)
  - [Java / JVM](#java--jvm)
  - [Go](#go)
  - [Rust](#rust)
  - [C / C++](#c--c)
  - [C# / .NET](#c%23--net)
  - [Ruby / PHP](#ruby--php)
- [Online Tools](#online-tools)
- [Articles](#articles)
- [Talks](#talks)
- [Alternative Proposals](#alternative-proposals)

<!-- tocstop -->

## Standards and Specifications

- [ITU-R TF.460] - The formal definition of UTC, "Standard-frequency and time-signal emissions".
- [ISO 8601] - International standard for representing dates and times, including UTC offsets.
- [RFC 3339] - Internet profile of ISO 8601 used in protocols like HTTP, JSON, and Atom.
- [RFC 9557] - Internet Extended Date/Time Format (IXDTF), extends RFC 3339 with time zone annotations.
- [RFC 5905] - Network Time Protocol Version 4 specification.
- [BCP 175] - Procedures for maintaining the Time Zone Database.
- [SI second definition] - The second is 9,192,631,770 periods of the cesium-133 transition frequency.
- [RFC 3339 vs ISO 8601] - Interactive diagram comparing both standards.

[ITU-R TF.460]: https://www.itu.int/rec/R-REC-TF.460
[ISO 8601]: https://en.wikipedia.org/wiki/ISO_8601
[RFC 3339]: https://datatracker.ietf.org/doc/html/rfc3339
[RFC 9557]: https://datatracker.ietf.org/doc/html/rfc9557
[RFC 5905]: https://datatracker.ietf.org/doc/html/rfc5905
[BCP 175]: https://datatracker.ietf.org/doc/html/rfc6557
[SI second definition]: https://www.bipm.org/en/si-base-units/second
[RFC 3339 vs ISO 8601]: https://ijmacd.github.io/rfc3339-iso8601/


## Authorities and Organizations

- [BIPM] - Bureau International des Poids et Mesures; computes the authoritative UTC.
- [IERS] - International Earth Rotation and Reference Systems Service; announces leap seconds.
- [ITU-R] - International Telecommunication Union Radiocommunication Sector; maintains the UTC specification.
- [CGPM] - General Conference on Weights and Measures; adopted the 2022 resolution on leap seconds.
- [NIST Time and Frequency Division] - US national metrology institute for time.
- [USNO Astronomical Applications] - US Naval Observatory's astronomical data services; USNO operates the Master Clock that underpins GPS time.
- [NPL Time] - UK's National Physical Laboratory time and frequency service.
- [PTB] - German national metrology institute; operates CS1/CS2 cesium clocks.
- [Network Time Foundation] - Non-profit stewarding NTP, LinuxPTP, and other open-source timekeeping projects.

[BIPM]: https://www.bipm.org/en/
[IERS]: https://www.iers.org/IERS/EN/Home/home_node.html
[ITU-R]: https://www.itu.int/en/ITU-R/Pages/default.aspx
[CGPM]: https://www.bipm.org/en/committees/cg/cgpm
[NIST Time and Frequency Division]: https://www.nist.gov/pml/time-and-frequency-division
[USNO Astronomical Applications]: https://aa.usno.navy.mil/
[NPL Time]: https://www.npl.co.uk/products-services/time-frequency
[PTB]: https://www.ptb.de/cms/en/ptb/fachabteilungen/abt4.html
[Network Time Foundation]: https://nwtime.org/


## Time Scales and Relationships

- [TAI (International Atomic Time)] - Continuous atomic time scale; UTC = TAI − 37s (as of 2026).
- [UT1] - Mean solar time at the prime meridian, tied to Earth's rotation; UTC stays within 0.9s of UT1.
- [GPS Time] - Continuous atomic scale; GPS = TAI − 19s (fixed).
- [Terrestrial Time (TT)] - Theoretical time scale for astronomical calculations; TT = TAI + 32.184s.
- [IERS Bulletin A] - Weekly rapid service/prediction of Earth orientation and DUT1.
- [IERS Bulletin C] - Official leap second announcements (published every 6 months).
- [BIPM Circular T] - Monthly bulletin publishing TAI–UTC(k) for each contributing laboratory.
- [Time Scales, UTC, and Leap Seconds] - IEEE educational primer on the relationships.
- [GPS, UTC, and TAI Clocks] - Live comparison of all three scales.

[TAI (International Atomic Time)]: https://en.wikipedia.org/wiki/International_Atomic_Time
[UT1]: https://en.wikipedia.org/wiki/Universal_Time
[GPS Time]: https://en.wikipedia.org/wiki/Global_Positioning_System#Timekeeping
[Terrestrial Time (TT)]: https://en.wikipedia.org/wiki/Terrestrial_Time
[IERS Bulletin A]: https://www.iers.org/IERS/EN/Publications/Bulletins/bulletins.html
[IERS Bulletin C]: https://datacenter.iers.org/productMetadata.php?id=16
[BIPM Circular T]: https://www.bipm.org/en/time-ftp/circular-t
[Time Scales, UTC, and Leap Seconds]: https://ieee-uffc.org/frequency-control/educational-resources/time-scales-utc-and-leap-seconds
[GPS, UTC, and TAI Clocks]: http://www.leapsecond.com/java/gpsclock.htm


## Leap Seconds

- [Leap second (Wikipedia)] - Complete history, mechanism, and list of all 27 insertions since 1972.
- [CGPM Resolution 4 (2022)] - Official resolution to allow UTC to drift from UT1 by more than 0.9s, starting by 2035.
- [The leap second's time is up] - Nature article on the 2022 vote.
- [Leap Smear (Google)] - Google's 24-hour linear smear from noon to noon UTC.
- [google/unsmear] - C++ library converting between smeared UTC and TAI/GPS timescales.
- [Leap Second Smearing with NTP] - NTPsec documentation on smear implementations.
- [How and why the leap second affected Cloudflare DNS] - Post-mortem of a real leap-second outage.
- [Meta's case for abolishing the leap second] - Engineering argument from a major operator.
- [All I want for Christmas is a negative leap second] - qntm on why leap seconds are fascinating and what Unix time should do during one.

[Leap second (Wikipedia)]: https://en.wikipedia.org/wiki/Leap_second
[CGPM Resolution 4 (2022)]: https://www.bipm.org/en/cgpm-2022/resolution-4
[The leap second's time is up]: https://www.nature.com/articles/d41586-022-03783-5
[Leap Smear (Google)]: https://developers.google.com/time/smear
[google/unsmear]: https://github.com/google/unsmear
[Leap Second Smearing with NTP]: https://docs.ntpsec.org/latest/leapsmear.html
[How and why the leap second affected Cloudflare DNS]: https://blog.cloudflare.com/how-and-why-the-leap-second-affected-cloudflare-dns/
[Meta's case for abolishing the leap second]: https://engineering.fb.com/2022/07/25/production-engineering/its-time-to-leave-the-leap-second-in-the-past/
[All I want for Christmas is a negative leap second]: https://qntm.org/leap


## Time Zone Database

- [IANA Time Zone Database] - The authoritative tz/zoneinfo database used by nearly every OS.
- [tz database (Wikipedia)] - History, structure, and scope of the database.
- [Theory and pragmatics of tz] - Design rationale and naming conventions.
- [tz announce mailing list] - Low-volume list for release announcements.
- [List of tz time zones] - All zone names (e.g., `America/Coyhaique`, `Europe/Amsterdam`).
- [time zone data sources] - Curated index of related resources maintained by the tz coordinators.
- [TimeZoneDB] - Free JSON/XML API wrapping tzdata.

[IANA Time Zone Database]: https://www.iana.org/time-zones
[tz database (Wikipedia)]: https://en.wikipedia.org/wiki/Tz_database
[Theory and pragmatics of tz]: https://data.iana.org/time-zones/tzdb/theory.html
[tz announce mailing list]: https://lists.iana.org/hyperkitty/list/tz-announce@iana.org/
[List of tz time zones]: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
[time zone data sources]: https://data.iana.org/time-zones/tz-link.html
[TimeZoneDB]: https://timezonedb.com/


## Time Servers

- [pool.ntp.org] - Volunteer NTP cluster used by hundreds of millions of clients.
- [NIST Internet Time Service] - Authoritative US government NTP servers (`time.nist.gov`).
- [Google Public NTP] - `time.google.com`, applies 24-hour leap smear.
- [Amazon Time Sync Service] - `time.aws.com`, smears leap seconds over 24 hours.
- [Cloudflare Time Services] - Public NTP and NTS (Network Time Security) servers at `time.cloudflare.com`.
- [NRC Canada NTP] - Atomic-clock-backed stratum-2 servers.
- [PTB NTP servers] - German legal-time NTP service.
- [List of public time servers] - Community-maintained directory.
- [chrony] - Modern, accurate NTP client/server replacement for `ntpd`.
- [NTPsec] - Security-hardened fork of the reference NTP implementation.

[pool.ntp.org]: https://www.ntppool.org/en/
[NIST Internet Time Service]: https://tf.nist.gov/tf-cgi/servers.cgi
[Google Public NTP]: https://developers.google.com/time
[Amazon Time Sync Service]: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/set-time.html
[Cloudflare Time Services]: https://www.cloudflare.com/time/
[NRC Canada NTP]: https://nrc.canada.ca/en/certifications-evaluations-standards/canadas-official-time/network-time-protocol-ntp
[PTB NTP servers]: https://www.ptb.de/cms/en/ptb/fachabteilungen/abt4/fb-44/ag-442/dissemination-of-legal-time/time-dissemination-via-the-internet.html
[List of public time servers]: https://gist.github.com/mutin-sa/eea1c396b1e610a2da1e5550d94b0453
[chrony]: https://chrony-project.org/
[NTPsec]: https://www.ntpsec.org/


## Libraries

### Python

- [datetime] - Standard library; use `datetime.now(timezone.utc)` for UTC-aware values.
- [zoneinfo] - Standard library IANA tz support (Python 3.9+).
- [Arrow] - Human-friendly date/time library with sensible UTC defaults.
- [pendulum] - Drop-in datetime replacement with better timezone handling.
- [whenever] - Typed, strict, UTC-first date/time library for Python.

[datetime]: https://docs.python.org/3/library/datetime.html
[zoneinfo]: https://docs.python.org/3/library/zoneinfo.html
[Arrow]: https://github.com/arrow-py/arrow
[pendulum]: https://github.com/python-pendulum/pendulum
[whenever]: https://github.com/ariebovenberg/whenever

### JavaScript / TypeScript

- [Temporal] - Modern TC39 replacement for `Date`; first-class UTC and tz support.
- [date-fns] - Modular utilities with a `date-fns-tz` companion for zones.
- [Luxon] - Successor to Moment.js; built on Intl and tzdata.
- [js-joda] - Port of Java's `java.time` API.

[Temporal]: https://tc39.es/proposal-temporal/docs/
[date-fns]: https://date-fns.org/
[Luxon]: https://moment.github.io/luxon/
[js-joda]: https://js-joda.github.io/js-joda/

### Java / JVM

- [java.time] - JSR-310, built into JDK 8+; `Instant`, `ZonedDateTime`, etc.
- [Joda-Time] - Historical predecessor to `java.time`, still widely deployed.
- [ThreeTen-Extra] - Additional types (e.g., `TaiInstant`, `UtcInstant`) for leap-second-aware time.
- [Time4J] - Advanced time library with explicit leap-second support.

[java.time]: https://docs.oracle.com/javase/tutorial/datetime/
[Joda-Time]: https://www.joda.org/joda-time/
[ThreeTen-Extra]: https://www.threeten.org/threeten-extra/
[Time4J]: https://github.com/MenoData/Time4J

### Go

- [time][go-time] - Standard library; `time.UTC`, `time.Time.UTC()`.
- [carbon][go-carbon] - Fluent wrapper inspired by PHP's Carbon.

[go-time]: https://pkg.go.dev/time
[go-carbon]: https://github.com/golang-module/carbon

### Rust

- [chrono] - De facto standard date/time crate.
- [time][rust-time] - Minimal, no_std-friendly date/time crate.
- [jiff] - Modern library inspired by Temporal, with strong tz and IANA support.

[chrono]: https://github.com/chronotope/chrono
[rust-time]: https://github.com/time-rs/time
[jiff]: https://github.com/BurntSushi/jiff

### C / C++

- [date] - Howard Hinnant's header-only library; the basis for C++20 `<chrono>` calendars and time zones.
- [Abseil Time] - Google's civil-time library.

[date]: https://github.com/HowardHinnant/date
[Abseil Time]: https://abseil.io/docs/cpp/guides/time

### C# / .NET

- [Noda Time] - Principled alternative to `DateTime`/`DateTimeOffset`.
- [DateTimeOffset] - Standard UTC-aware type.

[Noda Time]: https://nodatime.org/
[DateTimeOffset]: https://learn.microsoft.com/en-us/dotnet/standard/datetime/choosing-between-datetime

### Ruby / PHP

- [Time][ruby-time] - Ruby's standard library; `Time.now.utc`.
- [ActiveSupport::TimeWithZone] - Rails' tz-aware wrapper.
- [Carbon][php-carbon] - Popular PHP datetime extension.

[ruby-time]: https://docs.ruby-lang.org/en/master/Time.html
[ActiveSupport::TimeWithZone]: https://api.rubyonrails.org/classes/ActiveSupport/TimeWithZone.html
[php-carbon]: https://carbon.nesbot.com/


## Online Tools

- [time.is] - Minimalist current UTC display with sync accuracy.
- [UTC Time Now] - Simple live UTC clock and converter.
- [timeanddate.com UTC] - Reference UTC page with conversion tools.
- [World Time Buddy] - Visual meeting-time planner across zones.
- [Every Time Zone] - Clean horizontal world-clock view.
- [Dateful Time Zone Converter] - Convert any instant to/from UTC.
- [Epoch Converter] - Unix timestamp ↔ UTC human-readable conversion.
- [leapsecond.com] - Everything about leap seconds, precise time, and timekeeping hardware.
- [Library of Time] - Interactive reference for comparing calendars and time systems across history and cultures.
- [Timezone Matcher] - World clock and meeting planner that highlights the working hours several cities share, with DST handled per region.

[time.is]: https://time.is/UTC
[UTC Time Now]: https://www.utctime.net/
[timeanddate.com UTC]: https://www.timeanddate.com/worldclock/timezone/utc
[World Time Buddy]: https://www.worldtimebuddy.com/
[Every Time Zone]: https://everytimezone.com/
[Dateful Time Zone Converter]: https://dateful.com/convert/utc
[Epoch Converter]: https://www.epochconverter.com/
[leapsecond.com]: http://www.leapsecond.com/
[Library of Time]: https://libraryoftime.xyz/
[Timezone Matcher]: https://www.timezonematcher.com/


## Articles

- [Falsehoods programmers believe about time] - Noah Sussman's classic.
- [More falsehoods programmers believe about time] - Follow-up with community additions.
- [Falsehoods programmers believe about time zones] - Zain Rizvi's zone-specific list.
- [Falsehoods programmers believe about time and time zones] - Jon Nylander's expanded list.
- [A Practical Guide to Timezones for Developers] - Storage, display, and conversion best practices.
- [The Complexity of Time Data Programming] - Mental models for time-handling code.
- [Storing UTC is not a silver bullet] - Jon Skeet on the limits of "just store UTC".
- [ITU overview of UTC] - Readable primer from the standards body.
- [Year 2038 problem] - The 32-bit Unix-time cliff and its remediations.
- [Five years on UTC] - Account of running all personal devices on UTC as a remote worker.
- [All clocks are 30 seconds late] - Why truncating minutes produces systematic error versus rounding.
- [It's About Time] - Hackaday on juggling time zones, DST, and why Unix time keeps things sane.
- [Use "1700s" not "18th century"] - Case for decade-style century notation over ordinals.
- [How much is time wrong around the world?] - Mapped deviations between solar time and civil time zone assignments.
- [The time it takes to change the time] - Updating the solar-vs-standard-time map after geopolitical zone changes.
- [xkcd 1179: ISO 8601] - The definitive comic case for ISO 8601 date formatting.

[Falsehoods programmers believe about time]: https://infiniteundo.com/post/25326999628/falsehoods-programmers-believe-about-time
[More falsehoods programmers believe about time]: https://infiniteundo.com/post/25509354022/more-falsehoods-programmers-believe-about-time
[Falsehoods programmers believe about time zones]: https://www.zainrizvi.io/blog/falsehoods-programmers-believe-about-time-zones/
[Falsehoods programmers believe about time and time zones]: https://www.creativedeletion.com/2015/01/28/falsehoods-programmers-date-time-zones.html
[A Practical Guide to Timezones for Developers]: https://www.ryanthomson.net/articles/practical-guide-timezones/
[The Complexity of Time Data Programming]: https://www.mojotech.com/blog/the-complexity-of-time-data-programming/
[Storing UTC is not a silver bullet]: https://codeblog.jonskeet.uk/2019/03/27/storing-utc-is-not-a-silver-bullet/
[ITU overview of UTC]: https://www.itu.int/hub/2023/07/coordinated-universal-time-an-overview/
[Year 2038 problem]: https://en.wikipedia.org/wiki/Year_2038_problem
[Five years on UTC]: https://timestripe.com/magazine/blog/timezone/
[All clocks are 30 seconds late]: https://victorpoughon.fr/all-clocks-are-30-seconds-late/
[It's About Time]: https://hackaday.com/2024/03/23/its-about-time/
[Use "1700s" not "18th century"]: https://dynomight.net/centuries/
[How much is time wrong around the world?]: https://blog.poormansmath.net/how-much-is-time-wrong-around-the-world/
[The time it takes to change the time]: https://blog.poormansmath.net/the-time-it-takes-to-change-the-time/
[xkcd 1179: ISO 8601]: https://xkcd.com/1179/


## Talks

- [UTC is Enough for Everyone, Right?] - Zach Holman's widely-cited talk on why "just UTC" is not enough.
- [The Problem with Time & Timezones] - Computerphile / Tom Scott.
- [Two Hard Things] - Martin Fowler on the "cache invalidation, naming, off-by-one" joke (includes the timezone variant).

[UTC is Enough for Everyone, Right?]: https://zachholman.com/talk/utc-is-enough-for-everyone-right
[The Problem with Time & Timezones]: https://www.youtube.com/watch?v=-5wpm-gesOY
[Two Hard Things]: https://martinfowler.com/bliki/TwoHardThings.html


## Alternative Proposals

- [Metric Time] - Advocacy site for a base-10 day with 10 hours of 100 minutes.
- [Universal Internet Time (UIT)] - Proposal for a decimal, timezone-free internet time.
- [So You Want To Abolish Time Zones] - qntm on what everyone-on-UTC would actually entail.
- [Transitional Date-Time Formats] - Staged path from ISO 8601 toward a radically simplified global format.

[Metric Time]: https://metric-time.com/
[Universal Internet Time (UIT)]: https://kybernetikos.github.io/UIT/
[So You Want To Abolish Time Zones]: https://qntm.org/abolish
[Transitional Date-Time Formats]: https://www.robertwarrengilmore.com/blog/transitional-date-time-formats/
