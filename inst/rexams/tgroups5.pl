:- module(tgroups5, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem
intermediate(tgroups/5).
expert(X, Y, mu, []) :-
    X = tgroups(N_A, Mu_A, N_B, Mu_B, S2_Pool),
    Y = tstat1(Mu_A - Mu_B, N_A, N_B, S2_Pool).

intermediate(tstat1/4).
expert(X, Y, square, []) :-
    X = tstat1(Mu, N_A, N_B, S2_Pool),
    Denominator = sqrt(dot(S2_Pool, (1 / N_A + 1 / N_B))),
    lang(tvar, TS),
    T = denote(t, dfrac(Mu, Denominator), TS),
    Y = pval(T, N_A + N_B - 2).

lang(Id, Elem),
    lang(L),
    lang(L, Id, Elem0)
 => Elem = Elem0.

lang(en, tvar, "with ~m denoting the $t$-statistic.").
lang(de, tvar, "mit ~m für die $t$-Statistik.").

intermediate(pval/2).
expert(X, Y, twotailed, []) :-
    X = pval(T, Df),
    Y = 2 * pt(-(abs(T)), Df).

% Mistakes
buggy(X, Y, nosqrt, []) :-
    X = tstat1(Mu, N_A, N_B, S2_Pool),
    Denominator = dot(S2_Pool, (1 / N_A + 1 / N_B)),
    lang(tvar, TS),
    T = denote(t, dfrac(Mu, Denominator), TS),
    Y = pval(T, N_A + N_B - 2).

buggy(X, Y, oppositetail, []) :-
    X = pval(T, Df),
    Y = 1 - pt(-(abs(T)), Df).

buggy(X, Y, onetailed, []) :-
    X = pval(T, Df),
    Y = pt(-(abs(T)), Df).

% Feedback
praise(en, mu, "You correctly subtracted the mean of Therapy B from the mean of Therapy A.").
praise(en, square, "You correctly calculated the standard error of the difference between two independent group means.").
praise(en, twotailed, "You correctly doubled the tail probability to obtain the two-tailed $p$-value.").
blame(en, nosqrt, "Careful, you forgot to take the square root when calculating the standard error.").
blame(en, oppositetail, "Careful, you used the tail opposite to the sign of the $t$-statistic.").
blame(en, onetailed, "Careful, you calculated the probability in only one tail. For a two-tailed test, the one-tailed probability must be doubled.").

% Feedback
praise(de, mu, "Du hast den Mittelwert von Therapie B korrekt vom Mittelwert von Therapie A subtrahiert.").
praise(de, square, "Du hast den Standardfehler der Differenz zweier unabhängiger Gruppenmittelwerte korrekt berechnet.").
praise(de, twotailed, "Du hast die Wahrscheinlichkeit am Rand der Verteilung korrekt verdoppelt, um den zweiseitigen $p$-Wert zu erhalten.").
blame(de, nosqrt, "Vorsicht, du hast vergessen, bei der Berechnung des Standardfehlers die Wurzel zu ziehen.").
blame(de, oppositetail, "Vorsicht, du hast den falschen Rand der Verteilung verwendet.").
blame(de, onetailed, "Vorsicht, du hast die Wahrscheinlichkeit nur an einem Rand der Verteilung berechnet. Bei einem zweiseitigen Test muss die einseitige Wahrscheinlichkeit verdoppelt werden.").


