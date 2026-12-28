(define
  (domain everyday-oracle)
  (:requirements
    :strips
    :typing
    :negative-preconditions
    :disjunctive-preconditions
    :equality
    :existential-preconditions
    :universal-preconditions
    :conditional-effects)
  (:types
    entity
    goal
    bodypart
    property
    objstate
    -
    object
    physobj
    location
    -
    entity
    hand
    arm
    -
    bodypart)
  (:constants
    left-hand
    right-hand
    -
    hand
    left-arm
    right-arm
    -
    arm
    graspable
    heavy
    fragile
    rigid
    flexible
    long
    short
    thin
    sharp
    blunt
    sticky
    absorbent
    soft
    waterproof
    container
    openable
    has-gap
    liquid
    granular
    hot
    electric
    powered
    magnetic
    metal
    hook-shaped
    climbable
    supports-weight
    weak
    stable
    wobbly
    sealed
    precious
    small
    large
    porous
    tall
    -
    property
    opened
    folded
    twisted
    modified
    disassembled
    plucked
    used
    wiggled
    pressed
    broken
    steadied
    -
    objstate)
  (:predicates
    (actor-at ?e - entity)
    (on-ground)
    (elevated)
    (standing-on ?o - physobj)
    (fallen)
    (free ?h - hand)
    (in-hand ?o - physobj ?h - hand)
    (holding ?o - physobj)
    (extended ?a - arm)
    (rotated ?h - hand)
    (placed-at ?o - physobj ?e - entity)
    (on ?top - physobj ?bottom - physobj)
    (inside ?x - physobj ?c - physobj)
    (in-gap ?x - physobj ?g - physobj)
    (high ?o - physobj)
    (out-of-reach ?o - physobj)
    (part-of ?p - physobj ?w - physobj)
    (connected ?a - physobj ?b - physobj)
    (wrapped-around ?w - physobj ?o - physobj)
    (inserted ?i - physobj ?g - physobj)
    (hooked ?m - physobj ?t - physobj)
    (struck ?target - entity ?o - physobj)
    (dabbed ?o - physobj ?s - physobj)
    (poked ?t - physobj ?x - physobj)
    (dug-at ?e - entity)
    (walked)
    (achieved ?g - goal)
    (has-property ?o - physobj ?p - property)
    (in-state ?o - physobj ?s - objstate)
    (coaxes ?t - physobj ?x - physobj)
    (harms ?t - physobj ?x - physobj))
  (:action pickup :parameters (?o - physobj) :precondition (and) :effect (and))
  (:action
    insertobjectintogap
    :parameters
    (?i - physobj ?obstacle - physobj)
    :precondition
    (and)
    :effect
    (and
      (forall
        (?x - physobj)
        (forall
          (?c - physobj)
          (when
            (and
              (in-gap ?x ?obstacle)
              (coaxes ?i ?x)
              (holding ?i)
              (placed-at ?c ?obstacle)
              (has-property ?c container))
            (and (inside ?x ?c) (not (in-gap ?x ?obstacle)) (not (out-of-reach ?x))))))))
  (:action
    connecttwoobjects
    :parameters
    (?a - physobj ?b - physobj)
    :precondition
    (and
      (or (holding ?b) (actor-at ?b) (exists (?e - entity) (and (actor-at ?e) (placed-at ?b ?e))))
      (or
        (has-property ?a sticky)
        (has-property ?b sticky)
        (exists
          (?c - physobj)
          (and
            (not (= ?c ?a))
            (not (= ?c ?b))
            (or (has-property ?c sticky) (and (has-property ?c flexible) (has-property ?c long)))
            (or
              (holding ?c)
              (actor-at ?c)
              (exists (?e - entity) (and (actor-at ?e) (placed-at ?c ?e))))))))
    :effect
    (and)))
