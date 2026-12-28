(define (problem palm-2165)
  (:domain everyday-oracle)
  (:objects rock bandana branch hat flask wire palm heart - physobj
            jungle - location)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at jungle)
    (placed-at rock jungle) (placed-at bandana jungle) (placed-at branch jungle) (placed-at hat jungle) (placed-at flask jungle) (placed-at wire jungle) (placed-at palm jungle)
    (has-property rock graspable) (has-property bandana graspable) (has-property branch graspable) (has-property hat graspable) (has-property flask graspable) (has-property wire graspable)
    (placed-at heart palm) (part-of heart palm) (high heart) (has-property heart graspable) (has-property branch long) (has-property branch rigid) (has-property rock heavy)
    (has-property wire metal) (has-property flask metal)
    (has-property palm tall)             ; @stated "towering above you at over 2 meters tall"
    (has-property palm rigid)            ; @stated "whose stem is very dense and strong"
    (has-property branch blunt)          ; @stated "A good swing from a sharpened piece of wood would not make a dent"
    (has-property wire weak)             ; @stated "a makeshift wire saw would quickly snap under the pressure"
  )
  (:goal (holding heart)))
