:- module(tgroups6, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem
intermediate(welch/6).
expert(X, Y, mu, []) :-
    X = welch(Mu_A, S_A, N_A, Mu_B, S_B, N_B),
    Y = welch2(Mu_A - Mu_B, S_A, N_A, S_B, N_B).

intermediate(welch2/5).
expert(X, Y, s2, []) :-
    X = welch2(Mu, S_A, N_A, S_B, N_B),
    Y = welch3(Mu, S_A^2 / N_A + S_B^2 / N_B).

intermediate(welch3/2).
expert(X, Y, sqrt, []) :-
    X = welch3(Mu, Denominator),
    Y = dfrac(Mu, sqrt(Denominator)).

% Mistakes
buggy(X, Y, wrongmu, []) :-
    X = welch(Mu_A, S_A, N_A, Mu_B, S_B, N_B),
    Y = welch2(Mu_B - Mu_A, S_A, N_A, S_B, N_B).

buggy(X, Y, brackets, []) :-
    X = welch3(Mu_A - Mu_B, Denominator),
    Y = Mu_A - dfrac(Mu_B, sqrt(Denominator)).

buggy(X, Y, s2pool, []) :-
    X = welch2(Mu, S_A, N_A, S_B, N_B),
    P = dfrac((N_A - 1) * S_A^2 + (N_B - 1) * S_B^2, N_A + N_B - 2),
    lang(pooledvar, Pooled),
    S2_Pool = denote(s2_pool, P, Pooled),
    Y = welch3(Mu, dot(S2_Pool, (1 / N_A + 1 / N_B))).

lang(Id, Elem),
    lang(L),
    lang(L, Id, Elem0)
 => Elem = Elem0.

lang(en, pooledvar, "with ~m denoting the pooled variance.").
lang(de, pooledvar, "mit ~m für die gepoolte Varianz.").

buggy(X, Y, nosqrt, []) :-
    X = welch3(Mu, Denominator),
    Y = dfrac(Mu, Denominator).

% Feedback
praise(en, mu, "You correctly subtracted the mean of Condition B from the mean of Condition A.").
praise(en, s2, "You correctly used the separate sample variances instead of the pooled variance.").
praise(en, sqrt, "You correctly divided each sample variance by its respective sample size.").
blame(en, wrongmu, "Careful, you subtracted the means of the two conditions in the wrong order.").
blame(en, brackets, "Careful, you forgot to put a parenthesis around the numerator.").
blame(en, nosqrt, "Careful, you forgot to take the square root when calculating the standard error.").
blame(en, s2pool, "Careful, you used the pooled-variance formula, which assumes equal population variances.").

praise(de, mu, "Du hast den Mittelwert von Bedingung B korrekt vom Mittelwert von Bedingung A subtrahiert.").
praise(de, s2, "Du hast korrekt die getrennten Stichprobenvarianzen anstelle der gepoolten Varianz verwendet.").
praise(de, sqrt, "Du hast jede Stichprobenvarianz korrekt durch den jeweiligen Stichprobenumfang geteilt.").
blame(de, wrongmu, "Vorsicht, du hast die Mittelwerte der beiden Bedingungen in der falschen Reihenfolge subtrahiert.").
blame(de, brackets, "Vorsicht, du hast vergessen, Klammern um den Zähler zu setzen.").
blame(de, nosqrt, "Vorsicht, du hast vergessen, bei der Berechnung des Standardfehlers die Wurzel zu ziehen.").
blame(de, s2pool, "Vorsicht, du hast die Formel mit gepoolter Varianz verwendet, die gleiche Populationsvarianzen voraussetzt.").