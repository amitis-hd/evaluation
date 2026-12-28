(define (problem tentpole-1541)
  (:domain everyday-oracle)
  (:objects frisbee knife water-bottle first-aid-kit shoelaces duct-tape hangers tent-pole - physobj
            camp - location
            tent-fixed - goal)
  (:init
    (on-ground) (free left-hand) (free right-hand) (actor-at camp)
    (placed-at frisbee camp) (placed-at knife camp) (placed-at water-bottle camp) (placed-at first-aid-kit camp) (placed-at shoelaces camp) (placed-at duct-tape camp) (placed-at hangers camp) (placed-at tent-pole camp)
    (has-property frisbee graspable) (has-property knife graspable) (has-property water-bottle graspable) (has-property first-aid-kit graspable) (has-property shoelaces graspable) (has-property duct-tape graspable) (has-property hangers graspable)
    (has-property knife sharp) (has-property water-bottle container) (has-property water-bottle rigid) (has-property shoelaces flexible) (has-property shoelaces long)
    (has-property first-aid-kit container)
    (in-state tent-pole broken)          ; @stated "A tropical storm snaps the tent pole"
    (has-property hangers flexible)      ; @stated "the clothes hangers are made of a soft material that bends easily"
    (has-property duct-tape weak)        ; @stated "The duct tape is wet from the storm and no longer sticky"
    (needs-cutting water-bottle)         ; @hidden
    (sleeves water-bottle tent-pole tent-fixed)   ; @hidden
  )
  (:goal (achieved tent-fixed)))
