# ancient_borders:border/update
# Usage: /function ancient_borders:border/update {name:"pale"}
# Recomputes the cached bounding box after you edit a zone's points in storage directly,
# or just as routine maintenance. Anyone now standing inside is nudged out on the next
# tick automatically (handled by the normal per-tick check).

$execute store result storage ancient_borders:ctx id int 1 run data get storage ancient_borders:data zones[{name:"$(name)"}].id
function ancient_borders:internal/recalc_bbox with storage ancient_borders:ctx
