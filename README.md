<img alt="We typed an engine. Valves and pistons of a W16 engine melting out of a golden sky." src=".github/assets/banner.png">

This W16 has 16 cylinders, 4 turbos and 731 parts. Our agents wrote all of it in [Arc](https://github.com/Archee-Studio/arc), a language for machines.

<a href=".github/assets/film.mp4"><img alt="Lines of text are typed, and a W16 engine builds itself beside them: crankshaft, pistons, rods, valves, springs, camshafts." src=".github/assets/film.webp" width="100%"></a>

## Break it

On a Mac (or [Windows and Linux](https://github.com/Archee-Studio/arc/blob/main/docs/install.md)):

```sh
brew install archee-studio/tap/arc
git clone https://github.com/Archee-Studio/w16-engine
cd w16-engine
arc verify design/w16.arcl
```

That should pass. Now open `design/plan.arcl` and make the rods 4 mm longer:

```diff
- in rod_l = 148 mm
+ in rod_l = 152 mm
```

Run it again and you'll get 16 collisions, one in every piston. Arc tells you which parts hit and where.

We think machines should work like this. You change a line, you see what broke, and nobody has wasted any metal yet.
