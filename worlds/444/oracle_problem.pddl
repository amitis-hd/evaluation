(define (problem eggs-444)
  (:domain everyday-oracle)
  (:objects cheese-knife container-lid scraper brush toothpicks skewer pan eggs - physobj
            kitchen - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at cheese-knife kitchen) (placed-at container-lid kitchen) (placed-at scraper kitchen) (placed-at brush kitchen) (placed-at toothpicks kitchen) (placed-at skewer kitchen) (placed-at pan kitchen) (placed-at eggs pan)
    (has-property cheese-knife graspable) (has-property container-lid graspable) (has-property scraper graspable) (has-property brush graspable) (has-property toothpicks graspable) (has-property skewer graspable) (has-property eggs graspable)
    (has-property eggs hot) (has-property scraper thin) (has-property scraper flexible) (has-property container-lid thin)
    (has-property container-lid flexible) (has-property skewer sharp) (has-property skewer long) (has-property toothpicks sharp)
    (has-property toothpicks small) (has-property brush soft) (has-property pan hot) (has-property pan metal)
    (has-property eggs fragile)           ; @stated "the eggs are too large and delicate"
    (has-property eggs large)             ; @stated "the eggs are too large and delicate"
    (has-property cheese-knife blunt)     ; @stated "the cheese knife is dulled and bent"
    (lifts scraper eggs)                  ; @hidden
    (lifts container-lid eggs)            ; @hidden
  )
  (:goal (and (not (placed-at eggs pan)) (not (in-state eggs broken)))))
