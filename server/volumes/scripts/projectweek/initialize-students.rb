require 'projectweek/db'


DATA.readlines.each do |line|
    id, fname, lname = line.strip.split(/,/)

    Database.add_student(id: id, fname: fname, lname: lname, silent: true)
end


__END__
q0000000,Kim,Jong-un
q0000001,Elliot,Alderson
q0000002,Varys,the Spider
q0000003,Martin,Bishop
u0057764,Frederic,Vogels
u0012047,Jan,Van Hee
r0467223,Liesbeth,Vandevenne
r0705890,Amber,Dupont
r0702116,Anusorn,Khongsomprat
r0702967,Anwar,Haidari
r0705829,Arin,Er
r0713225,Arnaud,Vanspauwen
r0625862,Arne,Jansen
r0703015,Arne,Bauters
r0703658,Arne,Vandoorslaer
r0711583,Arno,Torbeyns
r0591782,Arthur,Cuveele
r0702794,Arthur,Joppart
r0705950,Aurel,Demiri
r0637454,Baran,Akat
r0637235,Bart,Van Meervenne
r0713654,Ben,Kada
r0711156,Benjamin,Celis
r0721445,Bert,Heylen
r0631533,Bilal,El Harrasi
r0661034,Bjorn,Aerts
r0702184,Bob,Van der Smissen
r0466408,Bram,Christiaens
r0665625,Bram,Schreurs
r0702435,Bram,Debontridder
r0708306,Brecht,Rome
r0702481,Brent,Van Eyken
r0706989,Brent,De Vos
r0647075,Charlotte,Pieters
r0675462,Cyrus Caspar,Vanderschoot
r0668355,Dante,Kempenaers
r0708251,Dante,Cornet
r0191344,David,Van Cauwenbergh
r0678463,David,Diaz Avilés
r0702229,Derek,Wong
r0703020,Diede,Schepens
r0679146,Dieter,Dehaes
r0653749,Dieter,Maes
r0709214,Dieter,Janssens
r0680743,Dorien,Soyez
r0705945,Edward,Van Cauteren
r0663332,Elewout,Vercaeren
r0635163,Elias,Boushah
r0701401,Emmanuel,Laryea
r0661011,Ewald,Bervoets
r0721596,Florian,Berden
r0624867,Gleb,Shalabotov
r0716728,Guylian,De Wit
r0716543,Hamid,Khodayari
r0619561,Hannes,Neirynck
r0642891,Ismail,Kazli
r0721430,Jacques,Makengo
r0713431,Jarn,Ceusters
r0666962,Jaro,Deklerck
r0586601,Jelle,Pelgrims
r0703970,Jelmer,Berghs
r0702956,Jentse,Vander Hulst
r0696687,Jesse,Stokx
r0632723,Joachim,Opdenakker
r0583570,Joery,Mertens
r0710010,Jonah,Alaerts
r0666791,Joppe,Verberkmoes
r0712911,Joppe,Duthoit
r0704830,Kacper,Michon
r0661830,Karel,Peeters
r0706250,Karol,Michalski
r0683311,Kenzo,Coenaerts
r0380695,Kevin,Franssens
r0459056,Kevin,Aertgeerts
r0666083,Kevin,Cools
r0711138,Kevin,Timmermans
r0711546,Kevin,Sergeant
r0663450,Kobe,Loppe
r0712411,Kwinten,Delrue
r0622566,Lasse,Willems
r0589409,Laurens,Scheers
r0721199,Lazlo,Lucassen
r0672480,Lennert,Verbesselt
r0718757,Lennert,Deweirdt
r0714140,Lennerth,Vossen
r0702452,Levi,Nauwelaerts
r0703601,Liam,Thys
r0709701,Louis,Roobaert
r0708253,Lowie,Jadot
r0709206,Loïc,Delandmeter
r0722885,Lucas,Thöle
r0705624,Maarten,Roedolf
r0677123,Margaret,Oywah
r0489136,Marwa,Sallam
r0709425,Mathias,Schouterden
r0661942,Mathieu,Broeckhoven
r0675467,Matthias,Deby
r0712187,Matthias,Derden
r0672651,Matthis,Verbeemen
r0702226,Maurice,Kempeneers
r0655154,Michaël,Créelle
r0297342,Michiel,Verlaers
r0660050,Michiel,Kesters
r0702766,Michiel,Casteels
r0706266,Michiel,Govaerts
r0673301,Midas,Van Hoey
r0674724,Mieko,Wijsmans
r0703632,Mike,Kraghmann
r0663152,Milan,Schoovaerts
r0717834,Nand,van Dongen
r0625273,Nathan,Criel
r0675672,Nathan,Van de Wildebergh
r0713391,Nathan,Gevaert
r0720916,Nathan,Tshiananga
r0694195,Nick,Vercammen
r0632505,Nicolas,Munafo
r0702754,Niels,Delanghe
r0712175,Nil,Martí Hermans
r0376128,Olmo,Van Oers
r0455362,Peet-Phuong,Bui-Vandeput
r0702161,Pieter,Van Oeffelen
r0443591,Pieter Jan,Vingerhoets
r0702906,Quinten,Geeraerts
r0703024,Randy,Laurent
r0613846,Reda,Boussabat
r0625314,Redginald,Verheyden
r0711413,Rik,Vandenheede
r0703506,Robin,Lievens
r0708397,Robin,Fierens
r0310082,Romano,Rendace
r0709610,Ruben,Claes
r0616493,Ruben,Dhuyvetter
r0662682,Ruben,Stuyck
r0713852,Sam,Arnalsteen
r0373842,Sander,Van Thillo
r0588922,Sander,Vanderlinden
r0715559,Shaiza,Khan
r0468482,Simon,Luyten
r0680926,Simon,Allaert
r0676734,Stan,Vanderperren
r0672310,Stef,Michiels
r0672078,Stef,Simons
r0702574,Stef,Theys
r0679679,Stefanie,Verdoolaege
r0593798,Steven,Zegers
r0706628,Stijn,Taelemans
r0708335,Stijn,Saenen
r0449290,Thibaut,Born
r0709821,Thomas,Koelman
r0705835,Thomas,Nelen
r0705865,Thomas,Vermeersch
r0671052,Thomas,Pede
r0676600,Thomas,Vanheel
r0710725,Thomas,Beirens
r0705828,Tibo,De Clercq
r0451700,Tom,Laermans
r0715570,Tom,Vanhentenrijck
r0720051,Tom,Miliaux
r0720750,Tom,Rutten
r0709949,Vincent,Van de Sompel
r0711543,Vincent,Van den Bosch
r0709642,Ward,Dehaes
r0702132,Wendi,Sun
r0632785,Wietse,Vandeput
r0714121,Wout,De Boeck
r0711611,Wout,Boers
r0630040,Wout Marc,Peeters
r0669851,Wouter,Denolf
r0719212,Wouter,Thielemans
r0706259,Yanne,Vranckx
