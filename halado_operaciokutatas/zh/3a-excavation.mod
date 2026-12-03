set Workers;
set Tasks;
param AssignmentCost {w in Workers, t in Tasks};

var x {w in Workers, t in Tasks}, binary;

s.t. One_worker_for_each_task {t in Tasks}:
	sum {w in Workers} x[w,t] = 1;

s.t. One_task_for_each_worker {w in Workers}:
	sum {t in Tasks} x[w,t] <= 1;

minimize TotalCost:
	sum {w in Workers, t in Tasks}
		x[w,t] * AssignmentCost[w,t];

solve;

printf "Total cost = %.10g\n", TotalCost;
for {w in Workers, t in Tasks : x[w,t] == 1}
{
	printf "%s -> %s, costs: %.10g\n", w, t, AssignmentCost[w,t];
}

data;

set Workers := R1 R2 R3 R4 R5 R6 R7;
set Tasks := T1 T2 T3 T4 T5 T6 T7;
param AssignmentCost :
		T1		T2		T3		T4		T5		T6		T7 :=
	R1	50.199	47.868	41.350	42.712	43.347	44.146	38.468
	R2	49.580	40.229	46.859	46.188	42.561	51.533	44.152
	R3	33.351	31.617	31.566	38.388	32.674	40.326	33.909
	R4	57.753	47.470	50.526	54.829	48.364	45.583	42.735
	R5	45.446	40.498	44.419	41.325	39.260	46.717	32.744
	R6	37.602	46.781	39.603	45.286	36.961	42.645	31.489
	R7	39.425	42.304	35.206	49.061	39.268	50.649	49.406
	;

end;
