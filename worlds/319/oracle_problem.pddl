(define (problem shelf-319)
  (:domain everyday-oracle)
  (:objects printer ethernet-cable boxes bookshelf chair drawer scanner files - physobj
            office - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at printer office) (placed-at ethernet-cable office) (placed-at boxes office)
    (placed-at bookshelf office) (placed-at chair office) (placed-at drawer office)
    (placed-at scanner office) (placed-at files bookshelf)
    (high files)                                     ; "a high shelf ... where the files are kept"
    (has-property ethernet-cable graspable) (has-property boxes graspable) (has-property chair graspable)
    (has-property drawer graspable) (has-property scanner graspable) (has-property files graspable)
    (has-property ethernet-cable flexible)
    (has-property bookshelf heavy) (has-property bookshelf tall)
    (has-property chair supports-weight) (has-property bookshelf supports-weight)
    (has-property printer supports-weight) (has-property drawer supports-weight)
    (has-property scanner fragile)                   ; glass top
    (has-property printer heavy)          ; @stated "a printer with heavy cartridges"
    (has-property ethernet-cable long)    ; @stated "a long ethernet cable"
    (has-property boxes weak)             ; @stated "the boxes are too weak to hold your weight"
    (has-property chair wobbly)           ; @stated "the office chair is wobbly without wheels"
    (anchor bookshelf)                               ; @hidden
    (tips-over bookshelf)                            ; @hidden  a laden bookshelf tips if climbed
    (too-low drawer) (too-low printer)               ; @hidden
  )
  (:goal (and (holding files) (not (fallen)))))
