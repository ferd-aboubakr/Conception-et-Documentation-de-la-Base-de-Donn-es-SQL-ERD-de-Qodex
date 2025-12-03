create database Qodex;

Use Qodex;

CREATE TABLE Utilisateurs (
    id_utilisateur INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    email VARCHAR(255) unique NOT NULL,
    motdepasse VARCHAR(255) NOT NULL,
    role VARCHAR(255) NOT NULL
);

create table Categories (
id_categorie INT primary key AUTO_INCREMENT,
nom_categorie varchar(255) Not Null 
);

create table Quiz (
id_quiz INT primary key AUTO_INCREMENT,
titre_quiz varchar(255) Not Null,
description varchar(255) Not Null,
id_categorie Int not null ,
id_enseignant Int not null,
duree_minutes Int,
Foreign key (id_categorie) References Categories(id_categorie),
foreign key (id_enseignant) references Utilisateurs(id_utilisateur)
);

create table Questions (
id_question INT primary key AUTO_INCREMENT,
texte_question varchar(255) Not Null ,
reponse_correcte varchar(255) Not Null ,
points Int ,
id_quiz int not null,
foreign key (id_quiz) references Quiz(id_quiz) 
);

create table  Resultats (
id_resultat INT primary key AUTO_INCREMENT ,
score INT ,
date_passage date,
id_etudiant INT not null,
id_quiz INT not null,
foreign key(id_etudiant) references Utilisateurs(id_utilisateur) ,
foreign key (id_quiz) references Quiz(id_quiz) 
);

insert into Utilisateurs (nom,email,motdepasse,role) values ('adam','adam@emailcom','motdepasse','enseignant');
insert into Categories (nom_categorie) values ('Histoire');
insert into Quiz (titre_quiz,description,duree_minutes,id_categorie,id_enseignant) values ('quiz_1','ce quiz se deroule sur le premier chapitre de cette classe','25','1','1');
select * from Quiz;


update Quiz 
Set duree_minutes = 50
where id_quiz = 1;

Select * from Utilisateurs;

Select nom,email from Utilisateurs;

Select * from Quiz;

Select titre_quiz from Quiz;

Select * from Categories;

Select * from Utilisateurs
 where role = 'enseignant' ;
 
 Select * from Utilisateurs
 where role = 'etudiant' ;
 
 Select * from Quiz
 where duree_minutes > 30 ;
 
 Select * from Quiz
 where duree_minutes <=45 ;
 
 Select * from Questions 
 where points > 5;
 
 Select * from Quiz
 where  20 <duree_minutes <=40 ;
 
 Select * from Resultats
 where score >=60 ;
 
 Select * from Resultats
 where score < 50 ;
 
 Select * from Questions 
 where 15 > points > 5;
 
 Select * from Quiz
 where id_enseignant = 1;
 
 Select * from Quiz
 Order by duree_minutes ASC;
 
 Select * from Resultats
 order by score DESC;
 
 Select * from Resultats
 order by score DESC
 limit 5;
 
 Select * from Questions 
 order by points ASC;
 
 Select * from Resultats
 order by date_passage DESC
 limit 3;
 
 Select Q.titre_quiz,C.nom_categorie
 from Quiz Q  Join Categories C 
 On Q.id_categorie = C.id_categorie;
 
 
 
 
 
 
 
 
 
 
 
 