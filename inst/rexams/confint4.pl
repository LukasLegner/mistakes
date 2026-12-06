:- module(confint4, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem 
intermediate(confint4/5).
intermediate(stderror/4).

expert(X, Y, stderror, []) :-
    X = confint4(N, D, D0, Q, Sd),
    lang(se, Text),
    StdError = denote(se, Sd / sqrt(N), Text),
    Y = stderror(D, Q, D0, StdError).

expert(X, Y, ci, []) :-
    X = stderror(D, Q, _D0, StandardError),
    Y = interval(D - dot(Q, StandardError), D + dot(Q,  StandardError)).

lang(Id, Text),
    lang(L),
    lang(L, Id, Text0)
 => Text = Text0.

lang(en, se, "with ~m denoting the standard error").
lang(de, se, "mit ~m für den Standardfehler").

% Mistakes

% Reference value mu0 instead of mean
buggy(X, Y, reference, []) :-
    X = stderror(_D, Q, D0, StandardError),
    Y = interval(D0 - dot(Q, StandardError), D0 + dot(Q, StandardError)).

% No square root
buggy(X, Y, nosqrt, []) :-
    X = confint4(N, D, D0, Q, Sd),
    lang(se, Text),
    StdError = denote(se, Sd / N, Text),
    Y = stderror(D, Q, D0, StdError).

% Feedback
praise(en, stderror, "You correctly calculated the estimated standard error of the mean difference.").

praise(en, ci, "You correctly used the observed mean difference to center the confidence interval.").

blame(en, reference, "Careful, you used the expected reduction instead of the observed mean difference.").

blame(en, nosqrt, "Careful, you used the sample size $N$ 
    instead of the square root of the sample size $N$ to calculate the standard error.").


praise(de, stderror, "Du hast korrekt den geschätzten Standardfehler des Mittelwertsunterschieds berechnet.").

praise(de, ci, "Du hast korrekt den beobachteten Mittelwertsunterschied herangezogen, um das Konfidenzintervall zu zentrieren.").

blame(de, reference, "Vorsicht, du hast die erwartete Reduzierung anstelle des beobachteten Mittelwertsunterschieds verwendet.").

blame(de, nosqrt, "Vorsicht, du hast die Stichprobengröße $N$ anstelle der Quadratwurzel der Stichprobengröße $N$ zur Berechnung des Standardfehlers verwendet.").