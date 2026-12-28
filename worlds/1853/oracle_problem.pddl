(define (problem border-1853)
  (:domain everyday-oracle)
  (:objects tablecloth clips clothesline skewers knee-pads badges border seed-bed - physobj
            backyard - location
            area-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at tablecloth backyard) (placed-at clips backyard) (placed-at clothesline backyard) (placed-at skewers backyard) (placed-at knee-pads backyard) (placed-at badges backyard)
    (has-property tablecloth graspable) (has-property clips graspable) (has-property clothesline graspable) (has-property skewers graspable) (has-property knee-pads graspable) (has-property badges graspable)
    (placed-at border backyard) (placed-at seed-bed backyard) (has-property clothesline flexible) (has-property clothesline long) (has-property knee-pads heavy)
    (has-property tablecloth weak)       ; @stated "a flimsy plastic tablecloth that is easily torn"
    (has-property clips weak)            ; @stated "laundry clips with weak springs"
    (has-property clothesline thin)      ; @stated "a thin clothesline"
    (has-property skewers short)         ; @stated "BBQ skewers that are short and thin"
    (has-property seed-bed soft)         ; @stated "the soft, loose and muddy soil cannot support the stakes"
    (outline clothesline) (weight knee-pads) (seeds seed-bed) (border-site border area-marked)   ; @hidden
  )
  (:goal (and (achieved area-marked) (not (in-state seed-bed broken)))))
