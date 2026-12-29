<img alt="We typed an engine. Valves and pistons of a W16 engine melting out of a golden sky." src=".github/assets/banner.png">

This W16 has 16 cylinders, 4 turbos and 731 parts. Our agents wrote all of it in [Arc](https://github.com/Archee-Studio/arc), a language for machines.

<a href=".github/assets/film.mp4"><img alt="Lines of text are typed, and a W16 engine builds itself beside them: crankshaft, pistons, rods, valves, springs, camshafts." src=".github/assets/film.webp" width="100%"></a>

## Break it

On a Mac (or [Windows and Linux](https://github.com/Archee-Studio/arc/blob/main/docs/install.md)):

```sh
brew install archee-studio/tap/arc
git clone https://github.com/Archee-Studio/w16-engine
cd w16-engine
arc check .
arc test .
```

That should pass. Now open `golden.arcl` and make the rods 4 mm longer:

```diff
- let rod_l = 148 mm given "one simulator page, not confirmed by a maker, docs/numbers.md"
+ let rod_l = 152 mm given "one simulator page, not confirmed by a maker, docs/numbers.md"
```

Run `arc test .` or `arc build --emit glb golden.arcl` again and the oil-ring-to-wrist-pin invariant trips in all 16 pistons (+1.09 mm margin at 148 mm, -2.92 mm interference at 152 mm).

We think machines should work like this. You change a line, you see what broke, and nobody has wasted any metal yet.
