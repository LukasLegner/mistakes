dir("C:/Users/c7201178/Downloads/Resultate_Test__alle_Teilnehmerinnen_07122026/Resultate/test6184665188/").

exercise(Exercise) :-
    exercise("imsmanifest.xml", Exercise).

exercise(File, Exercise) :-
    dir(Dir),
    directory_file_path(Dir, File, Path),
    load_xml(Path, DOM, []),
    sub_term(element(resources, _, Resources), DOM),
    once(member(element(resource, _Prop, Resource), Resources)),
    sub_term(element(file, Prop, _), Resource),
    !, option(href(Exercise), Prop).

sections(File, Sections) :-
    dir(Dir),
    directory_file_path(Dir, File, Path),
    load_xml(Path, DOM, []),
    findall(Section,
            (   sub_term(element(assessmentItemRef, Prop, _), DOM),
                option(href(Section), Prop)
            ), Sections).

section_info(File, Correct, Bugs) :-
    dir(Dir),
    directory_file_path(Dir, File, Path),
    load_xml(Path, DOM, []),

    correct(DOM, Correct, Total),
    findall(Index-Codes,
            (   between(1, Total, Index),
                bugs(DOM, Index, Codes)
            ), Bugs).

correct(DOM, Correct, Total) :-
    % Find key of correct response in correctResponse
    sub_term(element(correctResponse, _, Responses), DOM),
    sub_term(element(value, _, [Resp]), Responses),
    !,
    % Index of correct response in list of keys
    findall(Key-Value,
            (   sub_term(element(mapEntry, Prop, _), DOM),
                option(mapKey(Key), Prop),
                option(mappedValue(Value), Prop)
            ), Map),
    length(Map, Total),
    nth1(Correct, Map, Resp-'1').

bugs(DOM, Index, Bugs) :-
    findall(FB, sub_term(element(modalFeedback, _, FB), DOM), Feedbacks),
    nth1(Index, Feedbacks, FB),
    sub_term(element(p, Prop, _), FB),
    option(bug1(_), Prop),
    findall(Bug, member(_=Bug, Prop), Bugs).
