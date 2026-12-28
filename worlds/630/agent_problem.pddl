(define (problem core-630)
  (:domain everyday-agent)
  (:objects cupcake-corer screwdriver straw key funnel melon-baller apple - physobj
            kitchen - location
            apple-cored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cupcake-corer kitchen) (placed-at screwdriver kitchen) (placed-at straw kitchen) (placed-at key kitchen) (placed-at funnel kitchen) (placed-at melon-baller kitchen) (placed-at apple kitchen)
    (has-property screwdriver large)     ; @stated "a screwdriver with a head too large to make a small core"
    (has-property straw thin)            ; @stated "a thin strong straw"
    (has-property straw rigid)           ; @stated "a thin strong straw"
    (has-property melon-baller short)    ; @stated "a too shallow melon baller"
  )
  (:goal (achieved apple-cored)))
