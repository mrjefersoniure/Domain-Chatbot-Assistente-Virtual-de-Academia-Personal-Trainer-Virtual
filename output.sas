begin_version
3
end_version
begin_metric
0
end_metric
19
begin_variable
var0
-1
2
Atom can-call-workout-recommender()
NegatedAtom can-call-workout-recommender()
end_variable
begin_variable
var1
-1
2
Atom can-do-ask-experience-level()
NegatedAtom can-do-ask-experience-level()
end_variable
begin_variable
var2
-1
2
Atom can-do-ask-fitness-goal()
NegatedAtom can-do-ask-fitness-goal()
end_variable
begin_variable
var3
-1
2
Atom can-do-ask-health-restriction()
NegatedAtom can-do-ask-health-restriction()
end_variable
begin_variable
var4
-1
2
Atom can-do-finish-service()
NegatedAtom can-do-finish-service()
end_variable
begin_variable
var5
-1
2
Atom can-do-start-dialog()
NegatedAtom can-do-start-dialog()
end_variable
begin_variable
var6
-1
2
Atom can-do-start-workout-plan()
NegatedAtom can-do-start-workout-plan()
end_variable
begin_variable
var7
-1
2
Atom can-do-trainer-take-control()
NegatedAtom can-do-trainer-take-control()
end_variable
begin_variable
var8
-1
2
Atom can-go-error-treatment()
NegatedAtom can-go-error-treatment()
end_variable
begin_variable
var9
-1
2
Atom can-show-gym-info()
NegatedAtom can-show-gym-info()
end_variable
begin_variable
var10
-1
2
Atom goal()
NegatedAtom goal()
end_variable
begin_variable
var11
-1
2
Atom have-experience-level()
NegatedAtom have-experience-level()
end_variable
begin_variable
var12
-1
2
Atom have-fitness-goal()
NegatedAtom have-fitness-goal()
end_variable
begin_variable
var13
-1
2
Atom have-health-restriction()
NegatedAtom have-health-restriction()
end_variable
begin_variable
var14
-1
2
Atom have-recommended-workout()
NegatedAtom have-recommended-workout()
end_variable
begin_variable
var15
-1
2
Atom send-experience-level()
NegatedAtom send-experience-level()
end_variable
begin_variable
var16
-1
2
Atom send-fitness-goal()
NegatedAtom send-fitness-goal()
end_variable
begin_variable
var17
-1
2
Atom send-health-restriction()
NegatedAtom send-health-restriction()
end_variable
begin_variable
var18
-1
2
Atom started()
Atom user-initiative()
end_variable
1
begin_mutex_group
2
18 0
18 1
end_mutex_group
begin_state
1
1
1
1
1
1
1
1
1
1
1
1
1
1
1
1
1
1
1
end_state
begin_goal
1
10 0
end_goal
19
begin_operator
ask-experience-level_DETDUP_0 
2
8 1
12 0
4
0 1 0 1
0 3 -1 0
0 11 1 0
0 15 -1 0
0
end_operator
begin_operator
ask-experience-level_DETDUP_1 
3
1 0
11 1
12 0
1
0 8 1 0
0
end_operator
begin_operator
ask-fitness-goal_DETDUP_0 
1
8 1
4
0 1 -1 0
0 2 0 1
0 12 1 0
0 16 -1 0
0
end_operator
begin_operator
ask-fitness-goal_DETDUP_1 
2
2 0
12 1
1
0 8 1 0
0
end_operator
begin_operator
ask-health-restriction_DETDUP_0 
2
8 1
11 0
4
0 0 -1 0
0 3 0 1
0 13 1 0
0 17 -1 0
0
end_operator
begin_operator
ask-health-restriction_DETDUP_1 
3
3 0
11 0
13 1
1
0 8 1 0
0
end_operator
begin_operator
call-workout-recommender_DETDUP_0 
4
8 1
11 0
12 0
13 0
3
0 0 0 1
0 4 -1 0
0 14 -1 0
0
end_operator
begin_operator
call-workout-recommender_DETDUP_1 
4
8 1
11 0
12 0
13 0
2
0 0 0 1
0 7 -1 0
0
end_operator
begin_operator
error-treatment 
0
1
0 8 0 1
0
end_operator
begin_operator
finish-service 
1
4 0
1
0 10 1 0
0
end_operator
begin_operator
show-gym-info_DETDUP_0 
1
8 1
2
0 5 -1 0
0 9 0 1
0
end_operator
begin_operator
show-gym-info_DETDUP_1 
1
8 1
2
0 4 -1 0
0 9 0 1
0
end_operator
begin_operator
show-welcome-message 
0
2
0 5 -1 0
0 18 1 0
0
end_operator
begin_operator
start-dialog_DETDUP_0 
2
8 1
18 0
2
0 5 0 1
0 6 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_1 
2
8 1
18 0
2
0 5 0 1
0 9 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_2 
2
8 1
18 0
2
0 5 0 1
0 7 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_3 
2
5 0
18 0
1
0 8 1 0
0
end_operator
begin_operator
start-workout-plan 
1
8 1
2
0 2 -1 0
0 6 0 1
0
end_operator
begin_operator
trainer-takes-control_DETDUP_1 
1
8 1
2
0 4 -1 0
0 7 0 1
0
end_operator
0
