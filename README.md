# Godot 4 2D Combat Loop (MIT)
Run Bell Practice in Godot 4.6. The source and procedural geometric placeholder art are MIT licensed.
[2D Combat Loop on itch.io](https://yaotao3000.itch.io/combat-feedback-icons) includes illustrated art and a fuller combat arena ($2.94 on sale, $4.90 regular). [Eight Godot systems for $14.90](https://itch.io/s/230500/small-hours-godot-46-systems-launch-sale) through Dec 19 at 16:00 UTC (Dec 20 at 00:00 in Beijing).

![Bell Practice running in Godot 4.6. The buoy crosses a gold timing gate, flashes on hit, then recovers.](docs/bell-practice.gif)

## Run the project

Download the [v1.0.0 ZIP](https://github.com/yaotao3000/godot-4-2d-combat-loop-free/releases/tag/v1.0.0), extract it, import `project.godot` in Godot 4.6 Standard and press **F5**. Godot's Compatibility renderer runs the project offline.

Click **Ring bell** or press **Space** as the buoy crosses the gold gate. Each accepted hit removes one HP. Hit it three times, then click **Restart** to reset the path, health, and both timers.

| File | Role |
| --- | --- |
| `combat_rules.gd` | Gate distance, 0.40 s target immunity, 0.16 s bell recovery, round state |
| `demo.gd` | Movement, input, feedback, restart |
| `arena_shapes.gd`, `buoy.gd`, `ui.gd` | Geometric art and native UI drawn in code |

The free itch drill uses one target timer. This edition retains its timing gate and three-hit round and adds a separate bell recovery timer. The two timers let you see why an immediate repeat is blocked even when the target stays in range.

## License and disclosure

The MIT [LICENSE](LICENSE) covers the code, code-drawn art, documentation, and gameplay capture in `docs/`. Codex assisted the GDScript adaptation, documentation, and capture automation. The art is drawn by the source code using geometric primitives. The GIF is an actual Godot 4.6 capture.
