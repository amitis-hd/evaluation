(define (problem chair-310)
  (:domain everyday-agent)
  (:objects marker-pens laptop-stand paper-clips duct-tape stapler books pillow chair - physobj
            office - location
            seat-raised - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at marker-pens office) (placed-at laptop-stand office) (placed-at paper-clips office)
    (placed-at duct-tape office) (placed-at stapler office) (placed-at books office)
    (placed-at pillow office) (placed-at chair office)
    (has-property books large)                   ; @stated "the books are too large for the chair"
    (has-property duct-tape weak)                ; @stated "the duct tape has lost its stickiness"
    (too-large-for books chair)                  ; @stated "the books are too large for the chair"
  )
  (:goal (and (achieved seat-raised) (not (has-property chair wobbly)))))
