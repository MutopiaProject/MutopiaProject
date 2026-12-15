-- Types of the entries of composers.dhall, and helpers that write the
-- common ones.
--
-- A year is a signed year of the proleptic Gregorian calendar, numbered as
-- in ISO 8601: +1 is 1 CE, 0 is 1 BCE, and -1 is 2 BCE.  The website shows
-- a year before the common era with BCE, as in 128 BCE for -127.
--
--   Composer  Name as printed, such as "J. S. Bach", the real name behind
--             a pseudonym in the name, if any, and the dates
--   Life      Dates of a composer: Dates, the years of birth and death,
--             each shown as ? when missing; Living, the year of birth of a
--             living composer, shown without a year of death; Floruit, the
--             years of activity instead, with circa for fl. c.1750; or
--             Undated, for a collective name, such as Anonymous, shown
--             without dates
--   Year      Year of birth or death: Exact +1685, shown as 1685; Circa
--             +1582, shown as c.1582; Uncertain +1687, shown as 1687?;
--             Century, the hundreds of the year in its era, so that
--             Century +15 is shown as 15?? and Century -2 as 2?? BCE; or
--             Either { year = +1582, alt = +1583 }, shown as 1582/83
--             within the same century and as "1599 or 1601" otherwise
--   Active    Years of activity, shown as fl. 1750 or fl. 1474-1507
--   lived     Composer born and died in exact years, as in
--             lived "F. Abt" +1819 +1885
--   living    Living composer born in an exact year, as in
--             living "C. Brey" +1954
let Year =
      < Exact : Integer
      | Circa : Integer
      | Uncertain : Integer
      | Century : Integer
      | Either : { year : Integer, alt : Integer }
      >

let Active = < Year : Integer | Span : { first : Integer, last : Integer } >

let Life =
      < Dates : { born : Optional Year, died : Optional Year }
      | Living : { born : Optional Year }
      | Floruit : { years : Active, circa : Bool }
      | Undated
      >

let Composer =
      { Type = { name : Text, realName : Optional Text, life : Life }
      , default.realName = None Text
      }

let lived =
      \(name : Text) ->
      \(born : Integer) ->
      \(died : Integer) ->
        Composer::{
        , name
        , life =
            Life.Dates
              { born = Some (Year.Exact born), died = Some (Year.Exact died) }
        }

let living =
      \(name : Text) ->
      \(born : Integer) ->
        Composer::{ name, life = Life.Living { born = Some (Year.Exact born) } }

in  { Year, Active, Life, Composer, lived, living }
