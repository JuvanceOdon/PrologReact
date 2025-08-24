:- discontiguous has_motive/2.
:- discontiguous was_near_crime_scene/2.
:- discontiguous has_fingerprint_on_weapon/2.
:- discontiguous has_bank_transaction/2.
:- discontiguous owns_fake_identity/2.
:- discontiguous is_guilty/2.
:- discontiguous decision_path/3.
:- dynamic eyewitness_identification/2.

% Nos types de crimes (avec majuscule initiale)
crime_type('Assassinat').
crime_type('Vol').
crime_type('Escroquerie').

% La liste de tous les suspects (avec majuscule initiale)
suspect('John').
suspect('Mary').
suspect('Alice').
suspect('Bruno').
suspect('Sophie').

% Genre des suspects pour les icônes
gender('John', male).
gender('Mary', female).
gender('Alice', female).
gender('Bruno', male).
gender('Sophie', female).

% La liste des faits
has_motive('John', 'Vol').
was_near_crime_scene('John', 'Vol').
has_fingerprint_on_weapon('John', 'Vol').

has_motive('Mary', 'Assassinat').
was_near_crime_scene('Mary', 'Assassinat').
has_fingerprint_on_weapon('Mary', 'Assassinat').

has_motive('Alice', 'Escroquerie').
has_bank_transaction('Alice', 'Escroquerie').

has_bank_transaction('Bruno', 'Escroquerie').
owns_fake_identity('Sophie', 'Escroquerie').

% Les règles de logique
is_guilty(Suspect, 'Vol') :-
    has_motive(Suspect, 'Vol'),
    was_near_crime_scene(Suspect, 'Vol'),
    has_fingerprint_on_weapon(Suspect, 'Vol').

is_guilty(Suspect, 'Assassinat') :-
    has_motive(Suspect, 'Assassinat'),
    was_near_crime_scene(Suspect, 'Assassinat'),
    (   has_fingerprint_on_weapon(Suspect, 'Assassinat')
    ;   eyewitness_identification(Suspect, 'Assassinat')
    ).

is_guilty(Suspect, 'Escroquerie') :-
    (   has_motive(Suspect, 'Escroquerie')
    ;   has_bank_transaction(Suspect, 'Escroquerie')
    ;   owns_fake_identity(Suspect, 'Escroquerie')
    ).

% Chemin de décision
decision_path(Suspect, 'Vol', Path) :-
    (has_motive(Suspect, 'Vol') -> S1='Mobile détecté pour vol.' ; S1='Pas de mobile.'),
    (was_near_crime_scene(Suspect, 'Vol') -> S2='Présence sur les lieux (vol).' ; S2='Absence sur les lieux.'),
    (has_fingerprint_on_weapon(Suspect, 'Vol') -> S3='Empreintes trouvées.' ; S3='Pas d’empreintes.'),
    Path=[S1,S2,S3].

decision_path(Suspect, 'Assassinat', Path) :-
    (has_motive(Suspect, 'Assassinat') -> S1='Mobile détecté.' ; S1='Pas de mobile.'),
    (was_near_crime_scene(Suspect, 'Assassinat') -> S2='Présence sur les lieux.' ; S2='Absence sur les lieux.'),
    (has_fingerprint_on_weapon(Suspect, 'Assassinat') -> S3='Empreintes sur l’arme.' ;
     (eyewitness_identification(Suspect, 'Assassinat') -> S3='Témoin identifié.' ; S3='Pas de preuve directe.')),
    Path=[S1,S2,S3].

decision_path(Suspect, 'Escroquerie', Path) :-
    (has_motive(Suspect, 'Escroquerie') -> S1='Mobile détecté.' ; S1='Pas de mobile.'),
    (has_bank_transaction(Suspect, 'Escroquerie') -> S2='Transactions suspectes.' ; S2='Pas de transaction suspecte.'),
    (owns_fake_identity(Suspect, 'Escroquerie') -> S3='Possède une fausse identité.' ; S3='Pas de fausse identité.'),
    Path=[S1,S2,S3].