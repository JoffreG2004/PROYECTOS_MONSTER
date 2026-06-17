USE bd_monster_gr02;

UPDATE cargo
SET DescripcionCargo = CONCAT('Documentador T', CONVERT(0xC3A9 USING utf8mb4), 'cnico')
WHERE DescripcionCargo IN ('Documentador Tecnico', 'Documentador T?cnico', 'Documentador TÃ©cnico');

SELECT CodigoCargo, DescripcionCargo
FROM cargo
WHERE DescripcionCargo LIKE 'Documentador%';
