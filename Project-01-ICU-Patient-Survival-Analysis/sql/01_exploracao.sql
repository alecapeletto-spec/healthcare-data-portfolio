-- Q1: Quantos pacientes existem na base?
-- A: 91.713
select count(*) from icu_patients;

-- Q2: Quantos registos têm IMC em falta ('NA')?
-- A: 3.429
select count(*) from icu_patients where bmi = 'NA';

-- Q3: Quantos pacientes há por tipo de UCI?
-- A: Med-Surg ICU domina (50.586, cerca de 55%)
select icu_type, count(*) as total
from icu_patients
group by icu_type
order by total desc;

-- Q4 Quantos pacientes há por sexo?
-- A : M = 49.469 and F = 42.219, sem sexo registrado = 25

select gender, count(*) as total
from icu_patients
group by gender
order by total desc;

-- Q4b: Os 25 registos sem sexo são NULL ou texto vazio? A: texto vazio ('') = 25; NULL = 0
select count(*) from icu_patients where gender is null;
select count(*) from icu_patients where gender = '';

-- Q5 quantos sobreviveram (0) e quantos óbitos (1)?
-- A= sobreviveram 83.798 e óbito = 7.915 (taxa de mortalidade global = 8,63%)

select hospital_death , count(*) as total
from icu_patients
group by hospital_death 
order by total desc;
