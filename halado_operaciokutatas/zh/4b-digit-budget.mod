set Items;

param weight{i in Items} := (i mod 10) + ((i div 10) mod 10) + (i div 100);
param value{i in Items} := i;
param capacity;
param max_contribution;

var x{Items} >= 0, integer;

s.t. Weight_Limit:
	sum{i in Items} weight[i] * x[i] <= capacity;

s.t. Contribution_Limit{i in Items}:
	value[i] * x[i] <= max_contribution;

maximize Total_Value:
	sum{i in Items} value[i] * x[i];

solve;

printf "Total weight: %g\n", Weight_Limit;
printf "Total value: %d\nSelected items:\n", Total_Value;

for {i in Items : x[i] > 0} {
	printf "  %d x %d\n", i, x[i];
}

data;

set Items := 19 27 38 46 57 68 79 84 93 107 118 129 137 148 159 173 184 196 207 218 239 287;

param capacity := 103;
param max_contribution := 410;

end;
