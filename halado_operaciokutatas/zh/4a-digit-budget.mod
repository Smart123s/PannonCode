set Items;

param weight{i in Items} := (i mod 10) + ((i div 10) mod 10) + (i div 100);
param value{i in Items} := i;
param capacity;

var x{Items} binary;

s.t. Weight_Limit:
	sum{i in Items} weight[i] * x[i] <= capacity;

maximize Total_Value:
	sum{i in Items} value[i] * x[i];

solve;

printf "Total weight: %g\n", Weight_Limit;
printf "Total value: %d\nSelected items:\n", Total_Value;

for {i in Items : x[i]} {
	printf "  %d\n", i;
}

data;

set Items := 19 27 38 46 57 68 79 84 93 107 118 129 137 148 159 173 184 196 207 218 239 287;

param capacity := 103;

end;
