(define (problem pasta-442)
  (:domain everyday-oracle)
  (:objects lid cutting-board oven-mitt ziploc tongs cookie-sheet pot pasta - physobj
            kitchen - location
            pasta-drained - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at kitchen)
    (placed-at lid kitchen) (placed-at cutting-board kitchen) (placed-at oven-mitt kitchen) (placed-at ziploc kitchen) (placed-at tongs kitchen) (placed-at cookie-sheet kitchen) (placed-at pot kitchen) (placed-at pasta pot) (inside pasta pot)
    (has-property lid graspable) (has-property cutting-board graspable) (has-property oven-mitt graspable) (has-property ziploc graspable) (has-property tongs graspable) (has-property cookie-sheet graspable) (has-property pot graspable) (has-property pasta graspable)
    (has-property pasta hot) (has-property pot container) (has-property oven-mitt soft) (has-property ziploc container)
    (has-property cutting-board rigid) (has-property cookie-sheet rigid) (has-property cookie-sheet metal) (has-property tongs metal)
    (has-property pot hot)                ; @stated "the boiling water from your cooked pasta"
    (lifts-hot tongs pasta)               ; @hidden
    (lifts-hot oven-mitt pot)             ; @hidden
    (drained-onto pasta cookie-sheet pasta-drained)    ; @hidden
    (drained-onto pasta cutting-board pasta-drained)   ; @hidden
  )
  (:goal (achieved pasta-drained)))
