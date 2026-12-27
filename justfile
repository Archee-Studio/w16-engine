arc := env("ARC", "arc")

verify:
    {{arc}} verify design/w16.arcl design/w16.arql
    {{arc}} verify design/w16.arcl --sweep "w16.turn=0deg..720deg:15deg"
