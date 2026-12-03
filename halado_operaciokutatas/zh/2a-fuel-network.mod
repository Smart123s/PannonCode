set SupplyNodes;
set DemandNodes;
param Supply {s in SupplyNodes};
param Demand {d in DemandNodes};
param TransportCost {s in SupplyNodes, d in DemandNodes};

var tran {s in SupplyNodes, d in DemandNodes}, >=0;

s.t. Supply_Constraints {s in SupplyNodes}:
	sum {d in DemandNodes} tran[s,d] <= Supply[s];
s.t. Demand_Constraints {d in DemandNodes}:
	sum {s in SupplyNodes} tran[s,d] = Demand[d];

minimize Total_Cost:
	sum {s in SupplyNodes, d in DemandNodes}
		tran[s,d] * TransportCost[s,d];

solve;

printf "Total Cost: %.10g\n", Total_Cost;
for {s in SupplyNodes, d in DemandNodes : tran[s,d] > 0}
{
	printf "%s -> %s : %g goods (costs: %.10g)\n",
		s, d, tran[s,d], tran[s,d] * TransportCost[s,d];
}

data;

set SupplyNodes := Tank1 Tank2 Tank3 Tank4;
set DemandNodes := Station-A Station-B Station-C;
param Supply :=
	Tank1	294
	Tank2	241
	Tank3	204
	Tank4	209
	;
param Demand :=
	Station-A	261
	Station-B	275
	Station-C	278
	;
param TransportCost :
			Station-A	Station-B	Station-C :=
	Tank1	24.63		29.11		27.48
	Tank2	18.71		21.65		24.36
	Tank3	17.46		18.53		20.78
	Tank4	31.44		28.93		32.13
	;

end;
