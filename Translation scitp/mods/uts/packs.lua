local translationPacks = file.GetFiles( "mods/uts/packs/" )
if translationPacks then
   	for i, j in pairs(translationPacks) do
		dofile("mods/uts/packs/" .. j)
	end
end