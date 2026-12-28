(define (problem coffee-2141)
  (:domain everyday-oracle)
  (:objects saucepan spoon pot elastic-bands sock bandana coffee cup - physobj
            kitchen - location
            coffee-made - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at saucepan kitchen) (placed-at spoon kitchen) (placed-at pot kitchen) (placed-at elastic-bands kitchen) (placed-at sock kitchen) (placed-at bandana kitchen) (placed-at coffee kitchen) (placed-at cup kitchen)
    (has-property saucepan graspable) (has-property spoon graspable) (has-property pot graspable) (has-property elastic-bands graspable) (has-property sock graspable) (has-property bandana graspable) (has-property coffee graspable)
    (has-property saucepan container) (has-property saucepan metal) (has-property sock porous) (has-property sock flexible) (has-property coffee granular) (has-property cup container)
    (has-property bandana small)         ; @stated "the bandana, being square and small, can only filter a small amount of coffee at a time"
    (has-property pot small)             ; @stated "The cooking pot has a narrow opening"
    (filter-bag sock) (brew-pan saucepan) (serve-goal cup coffee-made)   ; @hidden
  )
  (:goal (achieved coffee-made)))
