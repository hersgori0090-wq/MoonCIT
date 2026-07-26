# ancient_borders:internal/warn_styled
# Macro args (storage ancient_borders:ctx): zidx

$data modify storage ancient_borders:ctx particle set from storage ancient_borders:data zones[$(zidx)].particle
$data modify storage ancient_borders:ctx sound set from storage ancient_borders:data zones[$(zidx)].sound
function ancient_borders:internal/warn_styled2 with storage ancient_borders:ctx
