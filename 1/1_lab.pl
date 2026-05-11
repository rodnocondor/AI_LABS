cat(butsi).
cat(cornie).
cat(mactavity).
dog(flash).
dog(rover).
dog(spot).

color(butsi, brown).
color(cornie, black).
color(mactavity, red).
color(rover, red).
color(spot, white).

animal(X):-
    cat(X);
    dog(X).

pedigree(Animal) :-
    owns(tom, Animal);
    owns(kate, Animal).

owns(tom, Animal) :-
    color(Animal, black);
    color(Animal, brown).

owns(kate, Animal) :-
    dog(Animal),
    \+ color(Animal, white),
    \+ owns(tom, Animal).

owns(alan, mactavity) :-
    \+ owns(kate, butsi),
    \+ pedigree(spot).

spotting(flash).
