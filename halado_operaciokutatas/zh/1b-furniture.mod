set Products;
set Resources;
param Available_Resource {r in Resources};
param Product_Price {p in Products};
param Required_Resource {r in Resources, p in Products}, default 0;
param Demand {p in Products};

var x {p in Products}, >=0, integer;

s.t. Used_Resource_Constraint {r in Resources}:
	sum {p in Products} Required_Resource[r,p] * x[p] <= Available_Resource[r];

s.t. Demand_Constraint {p in Products}:
	x[p] <= Demand[p];

maximize Revenue:
	sum {p in Products} Product_Price[p] * x[p];

solve;

printf "Revenue: %.10g\n", Revenue;

for {p in Products}
{
	printf "Product %s -> %g units\n", p, x[p];
}
for {r in Resources}
{
	printf "Remaining %s -> %g units\n", r,
		Available_Resource[r] - sum {p in Products} Required_Resource[r,p] * x[p];
}

data;

set Products := A B C D E F;
set Resources := Wood Hours;

param Available_Resource :=
	Wood	790.73
	Hours	251.87
	;

param Product_Price :=
	A	140.27
	B	190.34
	C	172.91
	D	243.57
	E	131.86
	F	363.71
	;

param Demand :=
	A	11
	B	7
	C	8
	D	6
	E	13
	F	9
	;

param Required_Resource:
			A		B		C		D		E		F :=
	Wood	18.37	29.42	25.91	38.76	20.83	59.47
	Hours	6.51	8.72	7.62	10.62	5.31	14.69
	;

end;
