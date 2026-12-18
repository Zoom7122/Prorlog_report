symptom(app1, unavailable).
symptom(app1, database_unreachable).
symptom(app2, unavailable).
symptom(app2, high_load).

diagnosis(X, database_connection) :-
    symptom(X, unavailable),
    symptom(X, database_unreachable).
diagnosis(X, overload) :-
    symptom(X, unavailable),
    symptom(X, high_load).

:- use_module(library(plunit)).

:- begin_tests(service_expert).

test(db) :-
    once(diagnosis(app1, database_connection)).

test(load) :-
    once(diagnosis(app2, overload)).

test(no_overload, [fail]) :-
    diagnosis(app1, overload).

:- end_tests(service_expert).