(define (domain gym_assistant)
  (:requirements :strips)

  (:predicates
     (USER-INITIATIVE)
     (STARTED)
     (GOAL)
     (CAN-GO-ERROR-TREATMENT)

     (CAN-DO-START-DIALOG)
     (CAN-DO-START-WORKOUT-PLAN)
     (CAN-DO-ASK-FITNESS-GOAL)
     (CAN-DO-ASK-EXPERIENCE-LEVEL)
     (CAN-DO-ASK-HEALTH-RESTRICTION)
     (CAN-CALL-WORKOUT-RECOMMENDER)
     (CAN-SHOW-GYM-INFO)
     (CAN-DO-TRAINER-TAKE-CONTROL)
     (CAN-DO-FINISH-SERVICE)

     (SEND-FITNESS-GOAL)
     (HAVE-FITNESS-GOAL)
     (SEND-EXPERIENCE-LEVEL)
     (HAVE-EXPERIENCE-LEVEL)
     (SEND-HEALTH-RESTRICTION)
     (HAVE-HEALTH-RESTRICTION)
     (HAVE-RECOMMENDED-WORKOUT)
     (CAN-BACK-DIALOG)
  )

  (:action show-welcome-message
     :precondition (and (USER-INITIATIVE))
     :effect (and (STARTED) (CAN-DO-START-DIALOG) (not (USER-INITIATIVE)))
  )

  (:action start-dialog
     :precondition (and (STARTED) (CAN-DO-START-DIALOG) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (CAN-DO-START-WORKOUT-PLAN) (not (CAN-DO-START-DIALOG)))
        (and (CAN-SHOW-GYM-INFO) (not (CAN-DO-START-DIALOG)))
        (and (CAN-DO-TRAINER-TAKE-CONTROL) (not (CAN-DO-START-DIALOG)))
        (and (CAN-DO-START-DIALOG) (CAN-GO-ERROR-TREATMENT))
     )
  )

  (:action start-workout-plan
     :precondition (and (CAN-DO-START-WORKOUT-PLAN) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (and (not (CAN-DO-START-WORKOUT-PLAN)) (CAN-DO-ASK-FITNESS-GOAL))
  )

  (:action ask-fitness-goal
     :precondition (and (CAN-DO-ASK-FITNESS-GOAL) (not (HAVE-FITNESS-GOAL)) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (HAVE-FITNESS-GOAL) (SEND-FITNESS-GOAL) (not (CAN-DO-ASK-FITNESS-GOAL)) (CAN-DO-ASK-EXPERIENCE-LEVEL))
        (and (CAN-GO-ERROR-TREATMENT))
     )
  )

  (:action ask-experience-level
     :precondition (and (CAN-DO-ASK-EXPERIENCE-LEVEL) (HAVE-FITNESS-GOAL) (not (HAVE-EXPERIENCE-LEVEL)) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (HAVE-EXPERIENCE-LEVEL) (SEND-EXPERIENCE-LEVEL) (not (CAN-DO-ASK-EXPERIENCE-LEVEL)) (CAN-DO-ASK-HEALTH-RESTRICTION))
        (and (CAN-GO-ERROR-TREATMENT))
     )
  )

  (:action ask-health-restriction
     :precondition (and (CAN-DO-ASK-HEALTH-RESTRICTION) (HAVE-EXPERIENCE-LEVEL) (not (HAVE-HEALTH-RESTRICTION)) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (HAVE-HEALTH-RESTRICTION) (SEND-HEALTH-RESTRICTION) (not (CAN-DO-ASK-HEALTH-RESTRICTION)) (CAN-CALL-WORKOUT-RECOMMENDER))
        (and (CAN-GO-ERROR-TREATMENT))
     )
  )

  (:action call-workout-recommender
     :precondition (and (CAN-CALL-WORKOUT-RECOMMENDER) (HAVE-FITNESS-GOAL) (HAVE-EXPERIENCE-LEVEL) (HAVE-HEALTH-RESTRICTION) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (HAVE-RECOMMENDED-WORKOUT) (not (CAN-CALL-WORKOUT-RECOMMENDER)) (CAN-DO-FINISH-SERVICE))
        (and (CAN-DO-TRAINER-TAKE-CONTROL) (not (CAN-CALL-WORKOUT-RECOMMENDER)))
     )
  )

  (:action show-gym-info
     :precondition (and (CAN-SHOW-GYM-INFO) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (CAN-DO-START-DIALOG) (not (CAN-SHOW-GYM-INFO)))
        (and (CAN-DO-FINISH-SERVICE) (not (CAN-SHOW-GYM-INFO)))
     )
  )

  (:action trainer-takes-control
     :precondition (and (CAN-DO-TRAINER-TAKE-CONTROL) (not (CAN-GO-ERROR-TREATMENT)))
     :effect (oneof
        (and (CAN-DO-TRAINER-TAKE-CONTROL))
        (and (CAN-DO-FINISH-SERVICE) (not (CAN-DO-TRAINER-TAKE-CONTROL)))
     )
  )

  (:action error-treatment
     :precondition (and (CAN-GO-ERROR-TREATMENT))
     :effect (and (not (CAN-GO-ERROR-TREATMENT)))
  )

  (:action finish-service
     :precondition (and (CAN-DO-FINISH-SERVICE) (not (GOAL)))
     :effect (and (GOAL))
  )
)