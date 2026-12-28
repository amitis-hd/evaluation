(define (problem border-1853)
  (:domain everyday-agent)
  (:objects tablecloth clips clothesline skewers knee-pads badges border seed-bed - physobj
            backyard - location
            area-marked - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at backyard)
    (placed-at tablecloth backyard) (placed-at clips backyard) (placed-at clothesline backyard) (placed-at skewers backyard) (placed-at knee-pads backyard) (placed-at badges backyard)
    (placed-at border backyard) (placed-at seed-bed backyard)
    (has-property tablecloth weak)       ; @stated "a flimsy plastic tablecloth that is easily torn"
    (has-property clips weak)            ; @stated "laundry clips with weak springs"
    (has-property clothesline thin)      ; @stated "a thin clothesline"
    (has-property skewers short)         ; @stated "BBQ skewers that are short and thin"
    (has-property seed-bed soft)         ; @stated "the soft, loose and muddy soil cannot support the stakes"
  )
  (:goal (and (achieved area-marked) (not (in-state seed-bed broken)))))
