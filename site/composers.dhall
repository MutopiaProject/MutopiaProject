-- Composers of datafiles/composers.dhall as the JSON that site/catalog.jq
-- reads, an object with the fields of each composer under its key.
-- dhall-to-json writes the value of a union without the name of its
-- alternative, so each composer becomes optional fields, which
-- dhall-to-json leaves out when they are None: name, real-name, born and
-- died, born-approx and died-approx ("circa", "uncertain", or "century"),
-- born-alt and died-alt, living, floruit as [first, last] or [year],
-- floruit-approx ("circa"), and undated.
--
-- A century is the year whose hundreds in its era are those of Century:
-- Century +15 is +1500, and Century -2 is -199, which is 200 BCE.  Dhall
-- has no arithmetic on an Integer, so century computes with the magnitude
-- as a Natural.
let types = ../datafiles/Composer.dhall

let Year = types.Year

let Active = types.Active

let Composer = types.Composer

let Side =
      { year : Optional Integer
      , approx : Optional Text
      , alt : Optional Integer
      }

let unknown = { year = None Integer, approx = None Text, alt = None Integer }

let century =
      \(n : Integer) ->
        let before = Integer/clamp (Integer/negate n)

        in  if    Natural/isZero before
            then  Natural/toInteger (Integer/clamp n * 100)
            else  Integer/negate
                    (Natural/toInteger (Natural/subtract 1 (before * 100)))

let side =
      \(year : Optional Year) ->
        merge
          { None = unknown
          , Some =
              \(y : Year) ->
                merge
                  { Exact = \(n : Integer) -> unknown // { year = Some n }
                  , Circa =
                      \(n : Integer) ->
                        unknown // { year = Some n, approx = Some "circa" }
                  , Uncertain =
                      \(n : Integer) ->
                        unknown // { year = Some n, approx = Some "uncertain" }
                  , Century =
                      \(n : Integer) ->
                            unknown
                        //  { year = Some (century n), approx = Some "century" }
                  , Either =
                      \(e : { year : Integer, alt : Integer }) ->
                        unknown // { year = Some e.year, alt = Some e.alt }
                  }
                  y
          }
          year

let Json =
      { name : Text
      , real-name : Optional Text
      , born : Optional Integer
      , born-approx : Optional Text
      , born-alt : Optional Integer
      , died : Optional Integer
      , died-approx : Optional Text
      , died-alt : Optional Integer
      , living : Optional Bool
      , floruit : Optional (List Integer)
      , floruit-approx : Optional Text
      , undated : Optional Bool
      }

let fields =
      \(c : Composer.Type) ->
      \(born : Side) ->
      \(died : Side) ->
        { name = c.name
        , real-name = c.realName
        , born = born.year
        , born-approx = born.approx
        , born-alt = born.alt
        , died = died.year
        , died-approx = died.approx
        , died-alt = died.alt
        , living = None Bool
        , floruit = None (List Integer)
        , floruit-approx = None Text
        , undated = None Bool
        }

let toJson =
      \(c : Composer.Type) ->
        merge
          { Dates =
              \(d : { born : Optional Year, died : Optional Year }) ->
                fields c (side d.born) (side d.died)
          , Living =
              \(d : { born : Optional Year }) ->
                fields c (side d.born) unknown // { living = Some True }
          , Floruit =
              \(f : { years : Active, circa : Bool }) ->
                    fields c unknown unknown
                //  { floruit = Some
                        ( merge
                            { Year = \(n : Integer) -> [ n ]
                            , Span =
                                \(s : { first : Integer, last : Integer }) ->
                                  [ s.first, s.last ]
                            }
                            f.years
                        )
                    , floruit-approx =
                        if f.circa then Some "circa" else None Text
                    }
          , Undated = fields c unknown unknown // { undated = Some True }
          }
          c.life
        : Json

let Entry = { mapKey : Text, mapValue : Composer.Type }

let Field = { mapKey : Text, mapValue : Json }

in  List/fold
      Entry
      (toMap ../datafiles/composers.dhall : List Entry)
      (List Field)
      ( \(e : Entry) ->
        \(rest : List Field) ->
          [ { mapKey = e.mapKey, mapValue = toJson e.mapValue } ] # rest
      )
      ([] : List Field)
