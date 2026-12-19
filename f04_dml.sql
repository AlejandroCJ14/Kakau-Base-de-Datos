
BEGIN;

select*
from produccion.maquina m 
where m.codigo_maquina = 'M-PRUEBA' ;


insert into produccion.maquina (
	codigo_maquina,
	nombre,
	capacidad_gramos
)
values
	('M-PRUEBA', 'Melanger de prueba', 5000);

select*
from produccion.maquina
where codigo_maquina = 'M-PRUEBA';

update produccion.maquina
set capacidad_gramos = 8000
where codigo_maquina = 'M-PRUEBA';

select*
from produccion.maquina
where codigo_maquina = 'M-PRUEBA';

delete from produccion.maquina
where codigo_maquina = 'M-PRUEBA';

select*
from produccion.maquina
where codigo_maquina = 'M-PRUEBA';

ROLLBACK;
