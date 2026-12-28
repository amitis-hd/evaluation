(define (problem core-630)
  (:domain everyday-oracle)
  (:objects cupcake-corer screwdriver straw key funnel melon-baller apple - physobj
            kitchen - location
            apple-cored - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cupcake-corer kitchen) (placed-at screwdriver kitchen) (placed-at straw kitchen) (placed-at key kitchen) (placed-at funnel kitchen) (placed-at melon-baller kitchen) (placed-at apple kitchen)
    (has-property cupcake-corer graspable) (has-property screwdriver graspable) (has-property straw graspable) (has-property key graspable) (has-property funnel graspable) (has-property melon-baller graspable) (has-property apple graspable)
    (has-property cupcake-corer sharp) (has-property key metal) (has-property key short) (has-property funnel container) (has-property screwdriver metal)
    (has-property screwdriver large)     ; @stated "a screwdriver with a head too large to make a small core"
    (has-property straw thin)            ; @stated "a thin strong straw"
    (has-property straw rigid)           ; @stated "a thin strong straw"
    (has-property melon-baller short)    ; @stated "a too shallow melon baller"
    (cores straw apple apple-cored)          ; @hidden
    (cores cupcake-corer apple apple-cored)  ; @hidden
  )
  (:goal (achieved apple-cored)))
