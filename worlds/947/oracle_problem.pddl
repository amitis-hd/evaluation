(define (problem phone-947)
  (:domain everyday-oracle)
  (:objects safety-pin power-bank whistle journal string ziploc smartphone - physobj
            cave - location
            phone-dry - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at cave)
    (placed-at safety-pin cave) (placed-at power-bank cave) (placed-at whistle cave) (placed-at journal cave) (placed-at string cave) (placed-at ziploc cave) (placed-at smartphone cave)
    (has-property safety-pin graspable) (has-property power-bank graspable) (has-property whistle graspable) (has-property journal graspable) (has-property string graspable) (has-property ziploc graspable) (has-property smartphone graspable)
    (has-property ziploc container) (has-property ziploc waterproof) (has-property ziploc flexible) (has-property string flexible)
    (has-property string long) (has-property safety-pin sharp) (has-property smartphone electric) (has-property journal absorbent)
    (in-state ziploc broken)             ; @stated "The Ziploc bag has a small hole in it"
    (keeps-dry-when-twisted ziploc smartphone phone-dry)   ; @hidden
  )
  (:goal (achieved phone-dry)))
