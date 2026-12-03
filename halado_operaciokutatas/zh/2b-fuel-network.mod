set Tanks;
param Reserve {t in Tanks};
param CostPerKm;
param Distance {a in Tanks, b in Tanks}, default 0;
param D {a in Tanks, b in Tanks} := max(Distance[a,b], Distance[b,a]);

param TargetReserve := (sum {t in Tanks} Reserve[t]) / card(Tanks);

var tran {a in Tanks, b in Tanks : a != b}, >=0;

s.t. Balance_Constraints {t in Tanks}:
	Reserve[t]
	+ sum {a in Tanks : a != t} tran[a,t]
	- sum {b in Tanks : b != t} tran[t,b]
	= TargetReserve;

minimize Total_Cost:
	sum {a in Tanks, b in Tanks : a != b}
		tran[a,b] * D[a,b] * CostPerKm;

solve;

printf "Total Cost: %.10g\n", Total_Cost;
for {a in Tanks, b in Tanks : a != b and tran[a,b] > 0}
{
	printf "%s -> %s : %g goods (costs: %.10g)\n",
		a, b, tran[a,b], tran[a,b] * D[a,b] * CostPerKm;
}

data;

set Tanks := Tank1 Tank2 Tank3 Tank4;
param Reserve :=
	Tank1	294
	Tank2	241
	Tank3	204
	Tank4	209
	;
param CostPerKm := 1.17;
param Distance :=
	Tank1	Tank2	14.7
	Tank1	Tank3	18.4
	Tank1	Tank4	29.7
	Tank2	Tank3	9.3
	Tank2	Tank4	17.6
	Tank3	Tank4	7.9
	;

end;
