/*
Q22. Predict weather conditions using probabilistic/Bayesian
reasoning based on observations.
*/

prior(rainy, 0.3).   prior(sunny, 0.5).   prior(cloudy, 0.2).
l_temp(rainy, low, 0.6).   l_temp(sunny, low, 0.1).   l_temp(cloudy, low, 0.3).
l_hum(rainy, high, 0.8).   l_hum(sunny, high, 0.2).   l_hum(cloudy, high, 0.6).

weather_score(W, Temp, Hum, Score) :-
    prior(W, P),
    l_temp(W, Temp, LT),
    l_hum(W, Hum, LH),
    Score is P * LT * LH.

main :-
    weather_score(rainy, low, high, S1),
    weather_score(sunny, low, high, S2),
    weather_score(cloudy, low, high, S3),
    write('Rainy Score: '), write(S1), nl,
    write('Sunny Score: '), write(S2), nl,
    write('Cloudy Score: '), write(S3), nl.