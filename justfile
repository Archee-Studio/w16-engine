arc := env("ARC", "arc")

check:
    {{arc}} check .

test:
    {{arc}} test .

gate:
    {{arc}} gate golden.arcl

build:
    {{arc}} build --emit glb golden.arcl

verify: check test gate
