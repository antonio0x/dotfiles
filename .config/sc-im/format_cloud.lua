-- ~/.config/sc-im/format_cloud.lua

-- Obtenemos la fila y columna donde está el cursor actualmente
local row = scim.get_current_row()
local col = scim.get_current_col()

-- Leemos el texto de la celda actual (Columna A)
local raw_data = scim.get_str(row, col)

if raw_data ~= nil and raw_data ~= "" then
	-- Buscamos la última barra diagonal "/" y extraemos lo que sigue
	-- Es una técnica clásica de Lua pattern matching
	local id_limpio = string.match(raw_data, ".*/(.*)")

	if id_limpio == nil then
		-- Si no tiene barras (no es un ARN), simplemente copiamos el texto tal cual
		id_limpio = raw_data
	end

	-- Escribimos el resultado limpio en la columna de la derecha (col + 1)
	scim.set_str(row, col + 1, id_limpio)

	-- Opcional: Escribimos un mensaje en la barra de estado de sc-im
	scim.stat("ID extraído exitosamente.")
else
	scim.stat("La celda está vacía.")
end
