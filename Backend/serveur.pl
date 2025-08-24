:- use_module(library(http/http_server)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/http_json)).
:- use_module(library(http/http_cors)).

% Configuration encodage
:- set_prolog_flag(encoding, utf8).

% Activer CORS avec la configuration par défaut
:- cors_enable.

:- consult('enquete.pl').

:- http_handler(root(crimes), crimes_handler, []).
:- http_handler(root(decision), decision_handler, []).

server :- http_server(http_dispatch, [port(8010)]).

crimes_handler(_Request) :-
    cors_enable,
    findall(Cr, crime_type(Cr), Crimes),
    reply_json_dict(_{crimes: Crimes}).

decision_handler(Request) :-
    cors_enable,
    http_parameters(Request, [crime(Crime, [])]),
    findall(
        _{suspect: Suspect, verdict: Verdict, path: Path, gender: Gender},
        (suspect(Suspect),
         (is_guilty(Suspect, Crime) -> Verdict='Coupable' ; Verdict='Innocent'),
         decision_path(Suspect, Crime, Path),
         gender(Suspect, Gender)
        ),
        Results),
    reply_json_dict(_{results: Results}).