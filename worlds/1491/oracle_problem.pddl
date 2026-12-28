(define (problem mask-1491)
  (:domain everyday-oracle)
  (:objects plastic-wrap mayonnaise straightener avocado blender hairdryer hair - physobj
            bathroom - location
            frizz-tamed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at bathroom)
    (placed-at plastic-wrap bathroom) (placed-at mayonnaise bathroom) (placed-at straightener bathroom) (placed-at avocado bathroom) (placed-at blender bathroom) (placed-at hairdryer bathroom) (placed-at hair bathroom)
    (has-property plastic-wrap graspable) (has-property mayonnaise graspable) (has-property straightener graspable) (has-property avocado graspable) (has-property blender graspable) (has-property hairdryer graspable)
    (has-property mayonnaise soft) (has-property straightener hot) (has-property hairdryer electric) (has-property plastic-wrap flexible)
    (has-property plastic-wrap thin)     ; @stated "a plastic wrap (which is very thin and easily torn)"
    (has-property avocado soft)          ; @stated "avocado (which is over-ripened and mushy)"
    (in-state blender broken)            ; @stated "your blender is broken"
    (mask-base mayonnaise) (mash-base avocado)   ; @hidden
    (mask-goal hair frizz-tamed)         ; @hidden
  )
  (:goal (achieved frizz-tamed)))
