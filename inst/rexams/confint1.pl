:- module(confint1, []).

:- discontiguous intermediate/1, expert/4, buggy/4, blame/3, praise/3.
:- use_module(library(i18n)).

% Solution of the problem 
intermediate(confint1/4).
intermediate(stderror/3).

expert(X, Y, stderror, []) :-
    X = confint1(Mu, Sigma, N, P),
    Y = stderror(Mu, Sigma/sqrt(N), P).

expert(X, Y, ci, []) :-
    X = stderror(Mu, StandardError, P),
    lang(qnorm, Text),
    Q = denote(quant, qnorm(round(0.5, 1) + P / 2), Text),
    Y = interval(Mu - Q * StandardError, Mu + Q * StandardError).

lang(Id, Text),
    lang(L),
    lang(L, Id, Text0)
 => Text = Text0.

lang(en, qnorm, "with ~m denoting the quantile of the Normal distribution.").
lang(de, qnorm, "mit ~m für das Quantil der Normalverteilung.").

% Mistakes

% Variance instead of standard deviation
buggy(X, Y, variance, []) :-
    X = confint1(Mu, Sigma, _N, Perc),
    Y = stderror(Mu, Sigma^2, Perc).

% No square root
buggy(X, Y, nosqrt, []) :-
    X = confint1(Mu, Sigma, N, Perc),
    Y = stderror(Mu, Sigma/N, Perc).

% Feedback
praise(en, stderror, "You have correctly calculated the standard error of the mean.").

praise(en, ci, "You have correctly used the mean of the population to calculate the central interval.").

blame(en, variance, "Careful, you used the variance instead of the standard deviation to calculate the standard error.").

blame(en, nosqrt, "Careful, you used the sample size $N$ instead of the square root of the sample size $N$
    to calculate the standard error.").

praise(de, stderror, "Du hast den Standardfehler des Mittelwertes korrekt berechnet.").

praise(de, ci, "Du hast den Populationsmittelwert korrekt zur Berechnung des zentralen Intervalls herangezogen.").

blame(de, variance, "Vorsicht, du hast die Varianz anstelle der Standardabweichung zur Berechnung des Standardfehlers verwendet.").

blame(de, nosqrt, "Vorsicht, du hast die Stichprobegröße $N$ anstelle der Quadratwurzel der Stichprobegröße $N$ 
    zur Berechnung des Standardfehlers verwendet.").
