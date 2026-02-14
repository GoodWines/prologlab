% lab2.pl
% =======================================
% Варіант: 16. Шурин (брат дружини)
% Мета: навчитися представляти природньомовні фрази у SWI-Prolog
% =======================================

% Визначення батьків
% is_parent(Parent, Child) - Parent є батьком/матір’ю Child

% Правило: X є шурином Y
% X — брат дружини F, а F — батько/мати Y
is_brother_in_law(X,Y):-
    marriage(F, Spouse),    % F одружений з Spouse
    sibling(X, Spouse),     % X є братом Spouse
    is_parent(F,Y).         % F є батьком/матір’ю Y

% =======================================
% Факти: шлюби
marriage(mike, anna).       % mike одружений з anna
marriage(adam, mary).       % adam одружений з mary

% =======================================
% Факти: брати/сестри
sibling(john, anna).        % john — брат anna
sibling(bob, mary).         % bob — брат mary

% =======================================
% Факти: батьки
is_parent(adam, dick).      % adam — батько dick
is_parent(mary, dick).      % mary — мати dick
is_parent(mike, kate).      % mike — батько kate
is_parent(anna, kate).      % anna — мати kate

% Приклад запиту: is_brother_in_law(john, kate).

% 1) marriage(F, Spouse) → F = mike, Spouse = anna.
% 2) sibling(X, Spouse) → X = john, Spouse = anna, john — брат anna.
% 3) is_parent(F, Y) → F = mike, Y = kate, mike — батько kate.
% Тоді john — шурин kate.

% is_brother_in_law(bob, dick).

