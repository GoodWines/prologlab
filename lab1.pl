% lab1.pl
% =======================================
% Варіант: 16. До збірки завдань контрольної роботи можуть увійти три завдання, які
% відносяться до різних розділів однієї і тієї ж навчальної дисципліни.
% Мета: навчитися роботі в середовищі SWI Prolog
% =======================================

% --- Завдання 1: Можливість спілкування людей (індивідуальне завдання) ---
% Люди можуть спілкуватися, якщо знають одну мову
can_speak(X, Y) :-
    know_language(X, Lang),
    know_language(Y, Lang),
    X \= Y.

% База фактів: хто яку мову знає
know_language(adam, english).
know_language(bob, english).
know_language(adam, ukrainian).
know_language(mike, english).
know_language(pete, ukrainian).

% Приклади запитів:
% ?- can_speak(pete, X). -> X = adam
% ?- can_speak(adam, X). -> X = bob ; X = mike ; X = pete
% ?- can_speak(A, B). -> усі пари людей, що можуть спілкуватися

% --- Завдання 2: Родинні звязки ---
% Визначення батьків
parent(alex, bob).
parent(alex, carol).
parent(bob, dave).

% Правило: X є дідусем/бабусею Y
grandparent(X, Y) :-
    parent(X, Z),
    parent(Z, Y).

% Приклади запитів:
% ?- grandparent(alex, Who). -> Who = dave

% --- Завдання 3: Робота зі списками (сума чисел) ---
% sum_list(L, S) - S = сума всіх елементів списку L
sum_list([], 0).
sum_list([H|T], S) :-
    sum_list(T, S1),
    S is H + S1.

% Приклади запитів:
% ?- sum_list([1,2,3,4], S). -> S = 10
% ?- sum_list([5,10,15], S). -> S = 30
