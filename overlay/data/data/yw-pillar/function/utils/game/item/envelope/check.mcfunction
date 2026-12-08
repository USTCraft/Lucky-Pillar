execute unless data storage yw-pillar:envelopes pending[0] run return 0
execute store result score #letterDue math run data get storage yw-pillar:envelopes pending[0].due
execute if score #letterDue math > #letterClock math run return 0
function yw-pillar:utils/game/item/envelope/resolve with storage yw-pillar:envelopes pending[0]
data remove storage yw-pillar:envelopes pending[0]
function yw-pillar:utils/game/item/envelope/check
