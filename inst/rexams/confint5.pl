:- module(confint5, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem 
intermediate(confint5/7).
intermediate(pool/6).
intermediate(stderror1/4).
intermediate(stderror2/4).

expert(X, Y, pool, []) :-
    X = confint5(N_A, N_B, X_A, X_B, Sd_A, Sd_B, Q),
    lang(pool, Text),
    P = denote(s2_pool, dfrac((N_A - 1) * Sd_A^2 + (N_B - 1) * Sd_B^2, N_A + N_B - 2), Text),
    Y = pool(N_A, N_B, X_A, X_B, P, Q).

expert(X, Y, stderror1, []) :-
    X = pool(N_A, N_B, X_A, X_B, P, Q),
    Y = stderror1(X_A, X_B, P * (1 / N_A + 1 / N_B), Q).

expert(X, Y, stderror2, []) :-
    X = stderror1(X_A, X_B, P, Q),
    Y = stderror2(X_A, X_B, sqrt(P), Q).

expert(X, Y, ci, []) :-
    X = stderror2(X_A, X_B, S, Q),
    lang(se, Text),
    StdError = denote(se, S, Text),
    Y = interval(X_A - X_B - dot(Q, StdError), X_A + X_B + dot(Q, StdError)).

lang(Id, Text),
    lang(L),
    lang(L, Id, Text0)
 => Text = Text0.

lang(en, se, "with ~m denoting the standard error").
lang(de, se, "mit ~m für den Standardfehler").
lang(en, pool, "with ~m denoting the pooled variance").
lang(de, pool, "mit ~m für die gepoolte Varianz").

% Mistakes

% Standard deviation instead of variance
buggy(X, Y, sd, []) :-
    X = confint5(N_A, N_B, X_A, X_B, Sd_A, Sd_B, Q),
    lang(pool, Text),
    P = denote(s2_pool, dfrac((N_A - 1) * Sd_A + (N_B - 1) * Sd_B, N_A + N_B - 2), Text),
    Y = pool(N_A, N_B, X_A, X_B, P, Q).

% No square root
buggy(X, Y, nosqrt, []) :-
    X = stderror1(X_A, X_B, P, Q),
    Y = stderror2(X_A, X_B, P, Q).

% 1/N instead of 1/N_A + 1/N_N
buggy(X, Y, reciprocal, []) :-
    X = pool(N_A, N_B, X_A, X_B, P, Q),
    Y = stderror1(X_A, X_B, P * (1 / (N_A + N_B)), Q).

% Feedback
praise(en, pool, "You correctly calculated the pooled variance using the sample variances and their respective degrees of freedom.").

praise(en, stderror1, "You correctly calculated the estimated standard error of the difference between the group means.").

praise(en, stderror2, na).

praise(en, ci, "You correctly used the observed mean difference to center the confidence interval.").

blame(en, sd, "Careful, you used the standard deviations instead of the variances when calculating the pooled variance.").

blame(en, nosqrt, "Careful, you forgot to take the square root when calculating the standard error.").

blame(en, reciprocal, "Careful, when calculating the standard error, you added the two sample sizes before taking the reciprocal, 
    ~m instead of ~m."-[1/(n_A + n_B), 1/n_A + 1/n_B]).


praise(de, pool, "Du hast korrekt die gepoolte Varianz anhand der Stichprobenvarianzen und den entsprechenden Freiheitsgraden berechnet.").

praise(de, stderror1, "Du hast korrekt den geschätzten Standardfehler der Differenz zwischen den Gruppenmittelwerten berechnet.").

praise(de, stderror2, na).

praise(de, ci, "Du hast korrekt den beobachteten Mittelwertsunterschied herangezogen, um das Konfidenzintervall zu zentrieren.").

blame(de, sd, "Vorsicht, du hast die Standardabweichungen anstelle der Varianzen bei der Berechnung der gepoolten Varianz verwendet.").

blame(de, nosqrt, "Vorsicht, du hast die Quadratwurzel bei der Berechnung des Standardfehlers vergessen.").

blame(de, reciprocal, "Vorsicht, bei der Berechnung des Standardfehlers hast du die Stichprobengrößen addiert, bevor du den Kehrwert gebildet hast,
    also ~m anstelle von ~m."-[1/(n_A + n_B), 1/n_A + 1/n_B]).