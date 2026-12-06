:- module(confint3, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem 
intermediate(confint3/6).
intermediate(stderror/4).
intermediate(ci/4).

expert(X, Y, stderror, []) :-
    X = confint3(N_A, N_B, Mu_A, Mu_B, Q, S2_Pool),
    Y = stderror(Mu_A, Mu_B, Q, S2_Pool * (1 / N_A + 1 / N_B)).

expert(X, Y, sqrt, []) :-
    X = stderror(Mu_A, Mu_B, Q, S),
    Y = ci(Mu_A, Mu_B, Q, sqrt(S)).

expert(X, Y, ci, []) :-
    X = ci(Mu_A, Mu_B, Q, S),
    lang(se, Text),
    StdError = denote(se, S, Text),
    Y = interval(Mu_A - Mu_B - dot(Q, StdError), Mu_A - Mu_B + dot(Q, StdError)).

lang(Id, Text),
    lang(L),
    lang(L, Id, Text0)
 => Text = Text0.

lang(en, se, "with ~m denoting the standard error").
lang(de, se, "mit ~m für den Standardfehler").

% Mistakes

% 1/N instead of 1/N_A + 1/N_N
buggy(X, Y, reciprocal, []) :-
    X = confint3(N_A, N_B, Mu_A, Mu_B, Q, S2_Pool),
    Y = stderror(Mu_A, Mu_B, Q, S2_Pool * (1 / (N_A + N_B))).

% No square root
buggy(X, Y, nosqrt, []) :-
    X = stderror(Mu_A, Mu_B, Q, S),
    Y = ci(Mu_A, Mu_B, Q, S).

% Feedback
praise(en, stderror, "You correctly used the pooled variance and sample sizes to calculate the standard error.").

praise(en, sqrt, "You correctly took the square root when calculating the standard error.").

praise(en, ci, "You correctly used the observed mean difference to center the confidence interval.").

blame(en, reciprocal, "Careful, when calculating the standard error, you added the two sample sizes before taking the reciprocal, 
    ~m instead of ~m."-[1/(n_A + n_B), 1/n_A + 1/n_B]).

blame(en, nosqrt, "Careful, you forgot to take the square root when calculating the standard error.").


praise(de, stderror, "Du hast korrekt die gepoolte Varianz und die Stichprobengrößen zur Berechnung des Standardfehlers herangezogen.").

praise(de, sqrt, "Du hast korrekt die Quadratwurzel zur Berechnung des Standardfehlers eingesetzt.").

praise(de, ci, "Du hast korrekt den beobachteten Mittelwertsunterschied verwendet, um das Konfidenzintervall zu zentrieren.").

blame(de, reciprocal, "Vorsicht, bei der Berechnung des Standardfehlers hast du die beiden Stichprobengrößen addiert, bevor du den Kehrwert gebildet hast, also ~m anstelle von ~m."-[1/(n_A + n_B), 1/n_A + 1/n_B]).

blame(de, nosqrt, "Vorsicht, du hast die Quadratwurzel bei der Berechnung des Standardfehlers vergessen.").
