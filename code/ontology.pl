:- use_module(library(semweb/rdf11)).
:- use_module(library(semweb/rdfs)).
:- use_module(library(semweb/turtle)).

:- rdf_register_prefix(ex, 'http://example.org/system#').

iri(Name, IRI) :-
    atom_concat('http://example.org/system#', Name, IRI).

% Создание класса
create_class(Name) :-
    iri(Name, IRI),
    rdf_assert(IRI, rdf:type, owl:'Class').

% Установление наследования
subclass(Child, Parent) :-
    iri(Child, C),
    iri(Parent, P),
    rdf_assert(C, rdfs:subClassOf, P).

% Создание экземпляра
instance(Name, Class) :-
    iri(Name, N),
    iri(Class, C),
    rdf_assert(N, rdf:type, C).

% Создание транзитивного свойства
transitive_property(Name) :-
    iri(Name, P),
    rdf_assert(P, rdf:type, owl:'ObjectProperty'),
    rdf_assert(P, rdf:type, owl:'TransitiveProperty').

% Добавление отношения
relation(Subject, Property, Object) :-
    iri(Subject, S),
    iri(Property, P),
    iri(Object, O),
    rdf_assert(S, P, O).

% Удаление отношения
remove_relation(Subject, Property, Object) :-
    iri(Subject, S),
    iri(Property, P),
    iri(Object, O),
    rdf_retractall(S, P, O).

% Создание онтологии
create_ontology :-
    rdf_assert(ex:system, rdf:type, owl:'Ontology'),

    create_class('SoftwareComponent'),
    create_class('Microservice'),
    create_class('Database'),

    subclass('Microservice', 'SoftwareComponent'),
    subclass('Database', 'SoftwareComponent'),

    instance(order_service, 'Microservice'),
    instance(payment_service, 'Microservice'),
    instance(payment_database, 'Database'),

    transitive_property(dependsOn),

    relation(order_service, dependsOn, payment_service),
    relation(payment_service, dependsOn, payment_database),

    rdf_save_turtle('system.ttl', []).