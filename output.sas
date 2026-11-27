begin_version
3
end_version
begin_metric
0
end_metric
13
begin_variable
var0
-1
10
Atom can-do-ask-experience()
Atom can-do-ask-goal()
Atom can-do-ask-restriction()
Atom can-do-show-classes()
Atom can-do-show-plans()
Atom can-do-start-dialog()
Atom can-do-workout-plan()
Atom have-restriction()
Atom user-initiative()
<none of those>
end_variable
begin_variable
var1
-1
2
Atom can-do-ask-feedback()
NegatedAtom can-do-ask-feedback()
end_variable
begin_variable
var2
-1
2
Atom can-do-finish-service()
NegatedAtom can-do-finish-service()
end_variable
begin_variable
var3
-1
3
Atom can-do-fitness-assessment()
Atom have-assessment-date()
<none of those>
end_variable
begin_variable
var4
-1
2
Atom can-do-human-transfer()
NegatedAtom can-do-human-transfer()
end_variable
begin_variable
var5
-1
2
Atom can-go-error-treatment()
NegatedAtom can-go-error-treatment()
end_variable
begin_variable
var6
-1
2
Atom goal()
NegatedAtom goal()
end_variable
begin_variable
var7
-1
2
Atom have-experience()
NegatedAtom have-experience()
end_variable
begin_variable
var8
-1
2
Atom have-feedback()
NegatedAtom have-feedback()
end_variable
begin_variable
var9
-1
2
Atom have-goal()
NegatedAtom have-goal()
end_variable
begin_variable
var10
-1
2
Atom have-plan-selected()
NegatedAtom have-plan-selected()
end_variable
begin_variable
var11
-1
2
Atom have-workout-recommended()
NegatedAtom have-workout-recommended()
end_variable
begin_variable
var12
-1
2
Atom started()
NegatedAtom started()
end_variable
12
begin_mutex_group
9
0 0
0 1
0 2
0 3
0 4
0 5
0 6
0 7
0 8
end_mutex_group
begin_mutex_group
8
0 0
0 1
0 2
0 3
0 4
0 5
0 6
0 8
end_mutex_group
begin_mutex_group
8
0 0
0 1
0 3
0 4
0 5
0 6
7 0
0 8
end_mutex_group
begin_mutex_group
7
0 0
0 1
0 3
0 4
0 5
0 6
0 8
end_mutex_group
begin_mutex_group
7
0 1
0 3
0 4
0 5
0 6
9 0
0 8
end_mutex_group
begin_mutex_group
6
0 1
0 3
0 4
0 5
0 6
0 8
end_mutex_group
begin_mutex_group
6
3 0
0 3
0 4
0 5
3 1
0 8
end_mutex_group
begin_mutex_group
5
3 0
0 3
0 4
0 5
0 8
end_mutex_group
begin_mutex_group
5
0 3
0 4
0 5
0 6
0 8
end_mutex_group
begin_mutex_group
5
0 3
0 4
0 5
10 0
0 8
end_mutex_group
begin_mutex_group
4
0 3
0 4
0 5
0 8
end_mutex_group
begin_mutex_group
2
12 0
0 8
end_mutex_group
begin_state
8
1
1
2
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
6 0
end_goal
28
begin_operator
ask-assessment-date_DETDUP_0 
1
5 1
2
0 1 -1 0
0 3 0 1
0
end_operator
begin_operator
ask-assessment-date_DETDUP_1 
1
3 0
1
0 5 1 0
0
end_operator
begin_operator
ask-experience-level_DETDUP_0 
2
5 1
9 0
2
0 0 0 2
0 7 -1 0
0
end_operator
begin_operator
ask-experience-level_DETDUP_1 
2
0 0
9 0
1
0 5 1 0
0
end_operator
begin_operator
ask-fitness-goal_DETDUP_0 
1
5 1
2
0 0 1 0
0 9 -1 0
0
end_operator
begin_operator
ask-fitness-goal_DETDUP_1 
1
0 1
1
0 5 1 0
0
end_operator
begin_operator
ask-health-restriction_DETDUP_0 
2
5 1
7 0
1
0 0 2 7
0
end_operator
begin_operator
ask-health-restriction_DETDUP_1 
2
0 2
7 0
1
0 5 1 0
0
end_operator
begin_operator
ask-user-feedback_DETDUP_0 
1
5 1
3
0 1 0 1
0 2 -1 0
0 8 -1 0
0
end_operator
begin_operator
ask-user-feedback_DETDUP_1 
1
1 0
1
0 5 1 0
0
end_operator
begin_operator
call-workout-recommender_DETDUP_0 
3
0 7
7 0
9 0
2
0 1 -1 0
0 11 1 0
0
end_operator
begin_operator
call-workout-recommender_DETDUP_1 
4
0 7
7 0
9 0
11 1
1
0 4 -1 0
0
end_operator
begin_operator
error-treatment 
0
1
0 5 0 1
0
end_operator
begin_operator
finish-service 
1
2 0
1
0 6 1 0
0
end_operator
begin_operator
show-classes-schedule_DETDUP_0 
1
5 1
2
0 0 3 9
0 1 -1 0
0
end_operator
begin_operator
show-classes-schedule_DETDUP_1 
1
5 1
1
0 0 3 5
0
end_operator
begin_operator
show-plans-info_DETDUP_0 
1
5 1
3
0 0 4 9
0 1 -1 0
0 10 -1 0
0
end_operator
begin_operator
show-plans-info_DETDUP_1 
1
5 1
1
0 0 4 5
0
end_operator
begin_operator
show-welcome-message 
0
2
0 0 8 5
0 12 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_0 
2
5 1
12 0
1
0 0 5 6
0
end_operator
begin_operator
start-dialog_DETDUP_1 
2
5 1
12 0
2
0 0 5 9
0 3 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_2 
2
5 1
12 0
1
0 0 5 4
0
end_operator
begin_operator
start-dialog_DETDUP_3 
2
5 1
12 0
1
0 0 5 3
0
end_operator
begin_operator
start-dialog_DETDUP_4 
2
5 1
12 0
2
0 0 5 9
0 4 -1 0
0
end_operator
begin_operator
start-dialog_DETDUP_5 
2
0 5
12 0
1
0 5 1 0
0
end_operator
begin_operator
start-workout-plan 
1
5 1
1
0 0 6 1
0
end_operator
begin_operator
trainer-takes-control_DETDUP_0 
1
5 1
2
0 1 -1 0
0 4 0 1
0
end_operator
begin_operator
trainer-takes-control_DETDUP_1 
1
5 1
2
0 2 -1 0
0 4 0 1
0
end_operator
0
