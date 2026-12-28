(define (problem handle-1181)
  (:domain everyday-oracle)
  (:objects clothespin gum razor yarn string toothbrush door handle spindle - physobj
            bathroom - location
            handle-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at clothespin bathroom) (placed-at gum bathroom) (placed-at razor bathroom) (placed-at yarn bathroom) (placed-at string bathroom) (placed-at toothbrush bathroom) (placed-at door bathroom)
    (has-property clothespin graspable) (has-property gum graspable) (has-property razor graspable) (has-property yarn graspable) (has-property string graspable) (has-property toothbrush graspable)
    (placed-at handle door) (part-of handle door) (has-property handle graspable) (placed-at spindle door) (has-property spindle has-gap)
    (has-property gum sticky) (has-property string flexible) (has-property string thin) (has-property yarn flexible) (has-property clothespin small)
    (in-state handle broken)             ; @stated "The handle on your bathroom door is loose"
    (has-property razor blunt)           ; @stated "a blunt razor blade"
    (has-property toothbrush fragile)    ; @stated "a brittle old toothbrush which easily snaps"
    (shims string) (shims gum)           ; @hidden
    (fits handle spindle handle-fixed)   ; @hidden
  )
  (:goal (achieved handle-fixed)))
