(define (problem holes-1597)
  (:domain everyday-oracle)
  (:objects wood pencil duct-tape stapler scissors hammer papers - physobj
            desk - location
            papers-punched - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at desk)
    (placed-at wood desk) (placed-at pencil desk) (placed-at duct-tape desk) (placed-at stapler desk) (placed-at scissors desk) (placed-at hammer desk) (placed-at papers desk)
    (has-property wood graspable) (has-property pencil graspable) (has-property duct-tape graspable) (has-property stapler graspable) (has-property scissors graspable) (has-property hammer graspable)
    (has-property pencil sharp) (has-property hammer heavy) (has-property papers thin)
    (has-property wood wobbly)           ; @stated "the wood block is unevenly shaped"
    (in-state stapler broken)            ; @stated "a jam-prone stapler"
    (has-property scissors blunt)        ; @stated "safety scissors with a dull blade"
    (punch pencil) (striker hammer)      ; @hidden
    (hole-goal papers papers-punched)    ; @hidden
  )
  (:goal (achieved papers-punched)))
