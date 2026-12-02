| input result current mapping counting | 
input:='rgoogrovyrvrrgyorvrrgroryorvyvrrovyroggoogogoygrovyyogyoovogrvrorogyrogggygooyvvvgygvvygoogoorvoroyovorryorrryryvyygrvrvgrrgoyrgooyovvgggvyrrgoyrrgyvvryrgvyovryogrryrrovyrvoyroovrvgorygyyrgggooggyrryyyygovvoyoyrroryvoorygvgvrryyggrrrvggoovrovyyvgrrygvvygoyyygooyyrroyoyoogggyggyvryvyoggyryvrgoygrogyovvrryyrogrgyvyvoggyryyggyyyryvrgoyvyoygryygorgogygooyrrvggryyyvrrryogvyrgvyggyvyorggoygorrovyyryyyyrogryygvyyvggyvygyogyryoyvggrryorovyyvroyygvgvgryrygggyyyyvggogvgovrovoggvrgyogyvorvroroorrrrrrvryyyyoyvgrgoooggggogryyygrororyvygoorvvyoygyygoyvyygryryvvoooyorrgyovroyorygrrrgrooyooryvyyoogovyyvgrgyyryoroyrgryggvrvyygvggroggyyyrgyovooogyoogvgrroroogyvyryrrgrvoggoryygvvrooorvgyryyvrrrorvgvrygyoogvygyoooryoooyrogoyyovgvrryrgrgyggoygryyoyrggrvgrvyyyggvvrgrvvorvyoyrrooyooooyyoygryrrrgogoggorroovyggyvyygggyggoygovyyyogryyoyvrgyygyoooryyorygrvyvgyyoygyyyyyyovygoyrvygyyvvvvrgyorgyrvrgyryyyoovogggovvyvorrgrogrgorgvgyvygvgggogyrgrrvvyyrvgorgyvorgyryggvgoyvooygrvyrrvrrrvyvyovvyyvoyygyrryrororgrgorvyryoyryryrgyyrgyyyyryovygrrogyovrygyovggygrrvryrovyygrgvyrvgyrorrggvrgovyyoyvogryvg'.
result := 0.
current := 1.
mapping := Dictionary new.
mapping
	at: $r put: 1;
	at: $o put: 2;
	at: $y put: 3;
	at: $g put: 4;
	at: $b put: 5;
	at: $v put: 6.
input do: [ :anInstruction |
	| instructionValue steps |
	instructionValue := mapping at: anInstruction.
	steps := (instructionValue - current \\ 6) abs.
	steps = 0 ifTrue: [ steps := 6].
	current := instructionValue.
	result := result + steps].
result.
"part 2 assuming we have always one instruction of each"
counting := Dictionary new.
counting
	at: $r put: 0;
	at: $o put: 0;
	at: $y put: -1;
	at: $g put: -1;
	at: $b put: -1;
	at: $v put: -1.
input do: [ :anInstruction |
	counting at: anInstruction put: ((counting at: anInstruction) + 1)].
result := 0.
counting valuesDo: [ :aCount | result := result + (aCount * 6)].
result := result + 19.
result.
