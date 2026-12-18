direct_dependency(gateway, service).
direct_dependency(service, database).

depends_on(X, Y) :-
    direct_dependency(X, Y).

depends_on(X, Y) :-
    direct_dependency(X, Z),
    depends_on(Z, Y).