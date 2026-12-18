% Классы
class(software_component).
class(microservice).
class(database).

% Подклассы
subclass(microservice, software_component).
subclass(database, software_component).

% Экземпляры
instance(order_service, microservice).
instance(payment_service, microservice).
instance(payment_database, database).

% Отношения между компонентами
direct_dependency(order_service, payment_service).
direct_dependency(payment_service, payment_database).

% Свойства компонентов
port(order_service, 8080).
port(payment_service, 8081).
port(payment_database, 5432).

% Принадлежность к классу
is_a(X, C) :-
    instance(X, C).

% Принадлежность к родительскому классу
is_a(X, C) :-
    instance(X, S),
    subclass(S, C).

% Прямая зависимость
depends_on(X, Y) :-
    direct_dependency(X, Y).

% Косвенная зависимость
depends_on(X, Y) :-
    direct_dependency(X, Z),
    depends_on(Z, Y).