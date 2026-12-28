(define (problem screw-1610)
  (:domain everyday-oracle)
  (:objects straw butter-knife tape paperclip coin rubber-band screw - physobj
            office - location
            screw-out - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at office)
    (placed-at straw office) (placed-at butter-knife office) (placed-at tape office) (placed-at paperclip office) (placed-at coin office) (placed-at rubber-band office) (placed-at screw office)
    (has-property straw graspable) (has-property butter-knife graspable) (has-property tape graspable) (has-property paperclip graspable) (has-property coin graspable) (has-property rubber-band graspable)
    (has-property rubber-band flexible) (has-property paperclip metal) (has-property paperclip thin) (has-property coin metal) (has-property screw has-gap)
    (in-state screw broken)              ; @stated "has been stripped"
    (has-property butter-knife blunt)    ; @stated "The butter knife is far too wide and blunt"
    (has-property coin large)            ; @stated "a small commemorative coin that's too large to fit into the screw slot"
    (has-property straw flexible)        ; @stated "a bendy plastic drinking straw"
    (grip-pad rubber-band) (driver coin) ; @hidden
    (screw-goal screw screw-out)         ; @hidden
  )
  (:goal (achieved screw-out)))
