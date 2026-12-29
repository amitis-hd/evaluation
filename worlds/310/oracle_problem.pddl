(define (problem chair-310)
  (:domain everyday-oracle)
  (:objects marker-pens laptop-stand paper-clips duct-tape stapler books pillow chair - physobj
            office - location
            seat-raised - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at marker-pens office) (placed-at laptop-stand office) (placed-at paper-clips office)
    (placed-at duct-tape office) (placed-at stapler office) (placed-at books office)
    (placed-at pillow office) (placed-at chair office)
    (has-property marker-pens graspable) (has-property laptop-stand graspable) (has-property paper-clips graspable) (has-property duct-tape graspable)
    (has-property stapler graspable) (has-property books graspable) (has-property pillow graspable) (has-property chair graspable)
    (has-property pillow soft) (has-property laptop-stand rigid) (has-property books heavy) (has-property paper-clips small) (has-property stapler small)
    (has-property books large)                   ; @stated "the books are too large for the chair"
    (has-property duct-tape weak)                ; @stated "the duct tape has lost its stickiness"
    (too-large-for books chair)                  ; @stated "the books are too large for the chair"
    (raises-seat-of pillow chair seat-raised)    ; @hidden
    (rocks-on laptop-stand chair)                ; @hidden
    (lifts books chair seat-raised)              ; @hidden
  )
  (:goal (and (achieved seat-raised) (not (has-property chair wobbly)))))
