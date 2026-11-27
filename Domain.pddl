(define (domain gym_assistant_expanded)
  (:requirements :strips :non-deterministic)
  (:predicates
    (user-initiative)
    (started)
    (goal)
    (can-go-error-treatment)
    (can-do-start-dialog)
    (can-do-workout-plan)
    (can-do-ask-goal)
    (can-do-ask-experience)
    (can-do-ask-restriction)
    (can-do-fitness-assessment)
    (can-do-ask-assessment-date)
    (can-do-show-plans)
    (can-do-show-classes)
    (can-do-human-transfer)
    (can-do-ask-feedback)
    (can-do-finish-service)
    (have-goal)
    (have-experience)
    (have-restriction)
    (have-workout-recommended)
    (have-assessment-date)
    (have-plan-selected)
    (have-feedback)
  )
  (:action show-welcome-message
    :precondition (and (user-initiative))
    :effect (and (started) (can-do-start-dialog) (not (user-initiative)))
  )
  (:action start-dialog
    :precondition (and (started) (can-do-start-dialog) (not (can-go-error-treatment)))
    :effect (oneof
      (and (can-do-workout-plan) (not (can-do-start-dialog)))
      (and (can-do-fitness-assessment) (not (can-do-start-dialog)))
      (and (can-do-show-plans) (not (can-do-start-dialog)))
      (and (can-do-show-classes) (not (can-do-start-dialog)))
      (and (can-do-human-transfer) (not (can-do-start-dialog)))
      (and (can-go-error-treatment))
    )
  )
  (:action start-workout-plan
    :precondition (and (can-do-workout-plan) (not (can-go-error-treatment)))
    :effect (and (can-do-ask-goal) (not (can-do-workout-plan)))
  )
  (:action ask-fitness-goal
    :precondition (and (can-do-ask-goal) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-goal) (can-do-ask-experience) (not (can-do-ask-goal)))
      (and (can-go-error-treatment))
    )
  )
  (:action ask-experience-level
    :precondition (and (can-do-ask-experience) (have-goal) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-experience) (can-do-ask-restriction) (not (can-do-ask-experience)))
      (and (can-go-error-treatment))
    )
  )
  (:action ask-health-restriction
    :precondition (and (can-do-ask-restriction) (have-experience) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-restriction) (not (can-do-ask-restriction)))
      (and (can-go-error-treatment))
    )
  )
  (:action call-workout-recommender
    :precondition (and (have-goal) (have-experience) (have-restriction) (not (have-workout-recommended)))
    :effect (oneof
      (and (have-workout-recommended) (can-do-ask-feedback))
      (and (can-do-human-transfer))
    )
  )
  (:action ask-assessment-date
    :precondition (and (can-do-fitness-assessment) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-assessment-date) (can-do-ask-feedback) (not (can-do-fitness-assessment)))
      (and (can-go-error-treatment))
    )
  )
  (:action show-plans-info
    :precondition (and (can-do-show-plans) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-plan-selected) (can-do-ask-feedback) (not (can-do-show-plans)))
      (and (can-do-start-dialog) (not (can-do-show-plans)))
    )
  )
  (:action show-classes-schedule
    :precondition (and (can-do-show-classes) (not (can-go-error-treatment)))
    :effect (oneof
      (and (can-do-ask-feedback) (not (can-do-show-classes)))
      (and (can-do-start-dialog) (not (can-do-show-classes)))
    )
  )
  (:action trainer-takes-control
    :precondition (and (can-do-human-transfer) (not (can-go-error-treatment)))
    :effect (oneof
      (and (can-do-ask-feedback) (not (can-do-human-transfer)))
      (and (can-do-finish-service) (not (can-do-human-transfer)))
    )
  )
  (:action error-treatment
    :precondition (and (can-go-error-treatment))
    :effect (and (not (can-go-error-treatment)))
  )
  (:action ask-user-feedback
    :precondition (and (can-do-ask-feedback) (not (can-go-error-treatment)))
    :effect (oneof
      (and (have-feedback) (can-do-finish-service) (not (can-do-ask-feedback)))
      (and (can-go-error-treatment))
    )
  )
  (:action finish-service
    :precondition (and (can-do-finish-service) (not (goal)))
    :effect (and (goal))
  )
)