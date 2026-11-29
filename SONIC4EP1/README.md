# Sonic 4 Episode I - 2D Special Stage

This folder is a separate Godot implementation. Existing Sonic 1, Sonic 2, and Sonic CD content is not modified.

## First playable prototype

Open `SONIC4EP1/levels/special_stage_01.tscn` in Godot 4.7.2 and press Play Current Scene.

- Left / Right (or mapped controller axis): rotate the maze beneath the runner.
- Collect the 18 rings around the rotating spherical layout.
- Once all rings are collected, align the stage to unlock and collect the center Chaos Emerald.
- Enter or Back resets the prototype after the result.

The stage is drawn with Godot 2D primitives, so it does not require external assets. The blue runner is a temporary vector placeholder, not an original Sonic sprite. This is a mechanics/layout foundation; the exact Sonic 4 Episode I stage geometry, animations, sound, obstacles, and art still need to be added and tuned against reference footage.

The project-wide input actions `Left`, `Right`, `Enter`, and `Back` are reused.
