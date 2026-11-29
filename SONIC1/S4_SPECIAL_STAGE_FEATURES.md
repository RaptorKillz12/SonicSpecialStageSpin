# Sonic 4 Episode I Special Stage Features (Sonic 1 folder)

This implementation is stored inside the existing `SONIC1/` project structure as requested. It does not create a separate top-level game folder and does not overwrite the original Sonic 1 stages.

## Test
Open `SONIC1/levels/s4_special_stage_01.tscn` in Godot 4.7.2 and use Play Current Scene.

- Left / Right: rotate the maze beneath the runner.
- Collect the 18 rings.
- Align the stage to unlock the center Chaos Emerald.
- Enter or Back: restart after the result.

The prototype uses 2D Godot drawing and does not need extra assets. The runner is a temporary vector placeholder. Exact Sonic 4 stage geometry, art, obstacles, animations, sound and original movement tuning remain to be implemented.
