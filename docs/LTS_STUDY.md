# LTS study notebook | Orientation

Baseline fa6f889 plus local run_ev_lap.m. This notebook is a new documentation file. The inventory excludes Git internals, installed packages, caches and generated output.

## Source tree

```text
ev-lap-time-simulator/
.gitattributes
.gitignore
LICENSE
README.md
USER_GUIDE.md
conftest.py
docs/
  01_chassissim_parametros_e_engenharia.md
  DOSSIE_TECNICO_LapTimeSimu.md
  img/
    gg_diagram.png
    ocv_soc_p45b.png
    speed_trace.png
ev_lap_sim/
  __init__.py
  dashboard/
    __init__.py
    app.py
  io/
    __init__.py
    telemetry_export.py
    track_import.py
  models/
    __init__.py
    aero.py
    battery.py
    damper.py
    powertrain.py
    suspension.py
    tire.py
    track.py
    vehicle.py
  physics/
    __init__.py
    battery_sim.py
    lap_simulation.py
    load_transfer.py
    solver.py
    vertical.py
  run.py
  tools/
    __init__.py
    convert_track_xlsx.py
    seven_post.py
    sweep.py
examples/
  car_configs/
    fse_example.json
  track_configs/
    ENDURANCE GERMANY.xlsx
    autocross_example.gpx
    autocross_fsae.json
    endurance_germany.json
    skidpad.json
pyproject.toml
requirements.txt
run_ev_lap.m
validation/
  references.json
  test_against_known_laptimes.py
  test_battery.py
  test_dashboard.py
  test_physics.py
  test_references.py
  test_track_import.py
  test_transient.py
  test_vertical.py
```

## Learning record

Orientation presented. Awaiting confirmation before Lesson 1. No lessons confirmed yet.

### Orientation checkpoint

1. What jobs do models/ and physics/ perform?
2. Which two methods calculate lap time?
3. Would changing a damper setting affect a default QSS lap?
4. Why could a mathematically tested model disagree with a real car?

### Lesson tracker

Record examples, units, assumptions, questions and evidence as we go. Check each lesson after learner confirmation.

- [ ] 01 Simulator startup
- [ ] 02 Python variables, functions, classes and objects
- [ ] 03 JSON configuration and input loading
- [ ] 04 Straights, corners and segments
- [ ] 05 Radius, curvature and distance intervals
- [ ] 06 GPS, CSV, GPX and spreadsheet processing
- [ ] 07 Mass, geometry and weight distribution
- [ ] 08 Newton's laws and friction
- [ ] 09 Tyre load sensitivity and simplified Pacejka
- [ ] 10 Drag, downforce and balance
- [ ] 11 Motor torque, power and speed
- [ ] 12 Gear ratio and wheel force
- [ ] 13 Braking and regeneration
- [ ] 14 Battery voltage, resistance, current and charge
- [ ] 15 Point-mass assumptions
- [ ] 16 Corner speed and iteration
- [ ] 17 Acceleration and braking passes
- [ ] 18 Speed profile, time and energy
- [ ] 19 Springs, dampers and motion ratios
- [ ] 20 Roll stiffness and anti-roll bars
- [ ] 21 Load transfer
- [ ] 22 Coordinates and motion
- [ ] 23 Bicycle model, slip angles, yaw and roll
- [ ] 24 Driver and steering
- [ ] 25 Differential equations and Runge-Kutta integration
- [ ] 26 Transient lap trace
- [ ] 27 Sprung and unsprung mass, seven degrees of freedom
- [ ] 28 Seven-post rig and dampers
- [ ] 29 Telemetry, dashboard and MATLAB
- [ ] 30 Parameter sweeps and sensitivity
- [ ] 31 Analytical tests and numerical accuracy
- [ ] 32 End-to-end trace, assumptions and limitations

### Findings to revisit

- Lesson 18. QSS battery post-processing is conditional on a battery being configured (physics/lap_simulation.py lines 240-243).
- Lesson 23. pyproject.toml says 3-DOF. The solver.py header counts three chassis motions plus roll, giving four.

### Module map

- [ ] 1. Launch and inputs | run.py, Vehicle.from_json, Track.from_json
- [ ] 2. Track distance and curvature | track.py, track_import.py, convert_track_xlsx.py
- [ ] 3. Car and forces | vehicle.py, tire.py, aero.py
- [ ] 4. Drive, braking and energy | powertrain.py, battery.py, battery_sim.py
- [ ] 5. Distance-based lap calculation | lap_simulation.py
- [ ] 6. Suspension and wheel loads | suspension.py, damper.py, load_transfer.py
- [ ] 7. Time-based lap and driver | solver.py
- [ ] 8. Separate vertical test rig | vertical.py, seven_post.py
- [ ] 9. Results and comparisons | LapResult, telemetry_export.py, app.py, sweep.py, run_ev_lap.m
- [ ] 10. Evidence and limitations | validation/, documentation and references

## Connections

The command line, dashboard and sweep tool select one of two lap functions. Both consume Vehicle and Track and return LapResult. The command line can export the result. MATLAB calls the command line and reads its CSV. The vertical rig has its own SevenPostResult.

## Declaration index

Static inventory only. Line numbers refer to the baseline. Imports include conditional imports. A declaration here still needs a walkthrough.

### `conftest.py`

No executable statements.

### `ev_lap_sim/__init__.py`


### `ev_lap_sim/dashboard/__init__.py`

No executable statements.

### `ev_lap_sim/dashboard/app.py`

Imports `from __future__ import annotations` ? `from dash import Dash, Input, Output, State, dcc, html` ? `from dash import ctx` ? `from ev_lap_sim.io.track_import import import_track` ? `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import Vehicle` ? `from ev_lap_sim.physics.lap_simulation import LapResult, simulate_lap` ? `from ev_lap_sim.physics.solver import simulate_lap_transient` ? `from pathlib import Path` ? `from plotly.subplots import make_subplots` ? `import argparse` ? `import numpy as np` ? `import plotly.graph_objects as go`

- [ ] L54 `_axis`
- [ ] L58 `_empty_fig`
- [ ] L72 `load_track_any`
- [ ] L79 `run_sim`
- [ ] L90 `make_speed_fig`
- [ ] L107 `make_delta_fig`
- [ ] L129 `make_gg_fig`
- [ ] L147 `make_map_fig`
- [ ] L171 `make_steering_fig`
- [ ] L193 `make_slip_fig`
- [ ] L258 `make_powertrain_fig`
- [ ] L281 `make_battery_fig`
- [ ] L305 `lap_card_text`
- [ ] L317 `_options_cars`
- [ ] L321 `_options_tracks`
- [ ] L329 `create_app`
- [ ] L335 `create_app.panel`
- [ ] L407 `create_app._all_figs`
- [ ] L423 `create_app._run`

### `ev_lap_sim/io/__init__.py`

Imports `from .telemetry_export import export_telemetry` ? `from .track_import import import_track, track_from_xy`


### `ev_lap_sim/io/telemetry_export.py`

Imports `from ..physics.lap_simulation import LapResult` ? `from __future__ import annotations` ? `from pathlib import Path`

- [ ] L14 `export_telemetry`

### `ev_lap_sim/io/track_import.py`

Imports `from ..models.track import Track` ? `from __future__ import annotations` ? `from pathlib import Path` ? `from scipy.signal import savgol_filter` ? `import numpy as np` ? `import pandas as pd` ? `import re` ? `import xml.etree.ElementTree as ET`

- [ ] L37 `_read_gpx`
- [ ] L51 `_read_kml`
- [ ] L70 `_read_csv`
- [ ] L89 `latlon_to_xy`
- [ ] L101 `track_from_xy`
- [ ] L165 `import_track`

### `ev_lap_sim/models/__init__.py`

Imports `from .aero import AeroParams` ? `from .powertrain import PowertrainParams` ? `from .tire import TireParams` ? `from .track import Track` ? `from .vehicle import Vehicle, BrakeParams`


### `ev_lap_sim/models/aero.py`

Imports `from dataclasses import dataclass`

- [ ] L13 class `AeroParams`
- [ ] L18 `AeroParams.downforce`
- [ ] L22 `AeroParams.drag`

### `ev_lap_sim/models/battery.py`

Imports `from __future__ import annotations` ? `from dataclasses import dataclass, field` ? `from scipy.interpolate import PchipInterpolator` ? `import numpy as np`

- [ ] L25 class `BatteryParams`
- [ ] L39 `BatteryParams.__post_init__`
- [ ] L49 `BatteryParams.capacity_pack_ah`
- [ ] L53 `BatteryParams.r_pack`
- [ ] L57 `BatteryParams.energy_nominal_kwh`
- [ ] L63 `BatteryParams.ocv_pack`
- [ ] L71 `BatteryParams.current_for_power`
- [ ] L94 `BatteryParams.terminal_voltage`
- [ ] L97 `BatteryParams.max_discharge_power`
- [ ] L106 `BatteryParams.max_regen_power`
- [ ] L117 `BatteryParams.soc_derivative`

### `ev_lap_sim/models/damper.py`

Imports `from dataclasses import dataclass`

- [ ] L22 class `DamperParams`
- [ ] L30 `DamperParams.force`
- [ ] L45 `DamperParams.c_ls_mean`

### `ev_lap_sim/models/powertrain.py`

Imports `from dataclasses import dataclass, field` ? `import numpy as np`

- [ ] L15 class `PowertrainParams`
- [ ] L32 `PowertrainParams.__post_init__`
- [ ] L45 `PowertrainParams.has_regen`
- [ ] L48 `PowertrainParams.motor_rpm`
- [ ] L52 `PowertrainParams.peak_torque`
- [ ] L57 `PowertrainParams.max_wheel_force`
- [ ] L79 `PowertrainParams.max_regen_wheel_force`
- [ ] L89 `PowertrainParams.regen_electrical_power`
- [ ] L96 `PowertrainParams.electrical_power`
- [ ] L102 `PowertrainParams.top_speed`

### `ev_lap_sim/models/suspension.py`

Imports `from dataclasses import dataclass` ? `import numpy as np`

- [ ] L19 class `SuspensionParams`
- [ ] L31 `SuspensionParams.wheel_rate_front`
- [ ] L34 `SuspensionParams.wheel_rate_rear`
- [ ] L37 `SuspensionParams.roll_stiffness_front`
- [ ] L41 `SuspensionParams.roll_stiffness_rear`
- [ ] L44 `SuspensionParams.roll_axis_height_at_cg`
- [ ] L55 `SuspensionParams.roll_damping`

### `ev_lap_sim/models/tire.py`

Imports `from dataclasses import dataclass` ? `import numpy as np`

- [ ] L24 class `TireParams`
- [ ] L38 `TireParams._scale`
- [ ] L42 `TireParams.mu_lat`
- [ ] L45 `TireParams.mu_long`
- [ ] L51 `TireParams.fy_pure`
- [ ] L64 `TireParams.cornering_stiffness`
- [ ] L70 `TireParams.alpha_peak`
- [ ] L74 `TireParams.max_long_force_tire`

### `ev_lap_sim/models/track.py`

Imports `from __future__ import annotations` ? `from dataclasses import dataclass` ? `from pathlib import Path` ? `import json` ? `import numpy as np`

- [ ] L21 class `Track`
- [ ] L29 `Track.length`
- [ ] L33 `Track.ds`
- [ ] L36 `Track.xy`
- [ ] L47 `Track.from_segments`
- [ ] L104 `Track.from_json`

### `ev_lap_sim/models/vehicle.py`

Imports `from .aero import AeroParams` ? `from .battery import BatteryParams` ? `from .damper import DamperParams` ? `from .powertrain import PowertrainParams` ? `from .suspension import SuspensionParams` ? `from .tire import TireParams` ? `from __future__ import annotations` ? `from dataclasses import dataclass, field` ? `from pathlib import Path` ? `import json`

- [ ] L25 class `BrakeParams`
- [ ] L30 class `Vehicle`
- [ ] L61 `Vehicle.sprung_mass`
- [ ] L65 `Vehicle.sprung_cg_height`
- [ ] L85 `Vehicle.dist_cg_front_axle`
- [ ] L90 `Vehicle.dist_cg_rear_axle`
- [ ] L94 `Vehicle.has_phase2_params`
- [ ] L105 `Vehicle.normal_load`
- [ ] L109 `Vehicle.max_lat_force`
- [ ] L114 `Vehicle.max_long_force`
- [ ] L122 `Vehicle.driven_load_fraction`
- [ ] L136 `Vehicle.max_traction_force`
- [ ] L148 `Vehicle.driven_brake_share`
- [ ] L155 `Vehicle.resistive_force`
- [ ] L163 `Vehicle.from_json`
- [ ] L167 `Vehicle.from_json.clean`

### `ev_lap_sim/physics/__init__.py`

Imports `from .lap_simulation import LapResult, simulate_lap` ? `from .solver import DriverParams, simulate_lap_transient`


### `ev_lap_sim/physics/battery_sim.py`

Imports `from ..models.vehicle import Vehicle` ? `from __future__ import annotations` ? `import numpy as np` ? `import pandas as pd`

- [ ] L22 `regen_electrical_power_available`
- [ ] L34 `battery_postprocess`

### `ev_lap_sim/physics/lap_simulation.py`

Imports `from ..models.track import Track` ? `from ..models.vehicle import G, Vehicle` ? `from .battery_sim import battery_postprocess` ? `from __future__ import annotations` ? `from dataclasses import dataclass` ? `import numpy as np` ? `import pandas as pd`

- [ ] L33 class `LapResult`
- [ ] L40 `LapResult.summary`
- [ ] L68 `_corner_speed_limit`
- [ ] L92 `_ellipse_fraction`
- [ ] L101 `_forward_pass`
- [ ] L131 `_backward_pass`
- [ ] L164 `simulate_lap`

### `ev_lap_sim/physics/load_transfer.py`

Imports `from ..models.vehicle import G, Vehicle` ? `from __future__ import annotations` ? `from dataclasses import dataclass`

- [ ] L27 class `CornerLoads`
- [ ] L34 `CornerLoads.front`
- [ ] L38 `CornerLoads.rear`
- [ ] L42 `CornerLoads.total`
- [ ] L46 `axle_static_loads`
- [ ] L58 `roll_damping_split`
- [ ] L78 `lateral_transfer_per_axle`
- [ ] L105 `corner_loads`
- [ ] L122 `axle_lateral_capacity`
- [ ] L132 `axle_longitudinal_capacity`

### `ev_lap_sim/physics/solver.py`

Imports `from ..models.track import Track` ? `from ..models.vehicle import G, Vehicle` ? `from .battery_sim import regen_electrical_power_available` ? `from .lap_simulation import LapResult, _backward_pass, _forward_pass` ? `from .load_transfer import axle_lateral_capacity, axle_longitudinal_capacity, corner_loads, roll_damping_split` ? `from __future__ import annotations` ? `from dataclasses import dataclass` ? `import numpy as np` ? `import pandas as pd`

- [ ] L50 `_roll_moment_arm`
- [ ] L65 `_steady_state_roll`
- [ ] L74 `_corner_speed_limit_axle_aware`
- [ ] L110 class `DriverParams`
- [ ] L122 class `_Forces`
- [ ] L136 `_vehicle_forces`
- [ ] L200 `_vehicle_forces.ellipse_scale`
- [ ] L213 `_derivatives`
- [ ] L270 `simulate_lap_transient`
- [ ] L296 `simulate_lap_transient.interp_wrap`
- [ ] L377 `simulate_lap_transient.f`

### `ev_lap_sim/physics/vertical.py`

Imports `from ..models.vehicle import G, Vehicle` ? `from __future__ import annotations` ? `from dataclasses import dataclass` ? `import numpy as np` ? `import pandas as pd`

- [ ] L36 `_corner_geometry`
- [ ] L68 class `SevenPostResult`
- [ ] L74 `simulate_seven_post`
- [ ] L98 `simulate_seven_post.deriv`
- [ ] L153 `heave_sweep`
- [ ] L171 `heave_sweep.road`
- [ ] L182 `shock_speed_histogram`

### `ev_lap_sim/run.py`

Imports `from .io.telemetry_export import export_telemetry` ? `from .io.track_import import import_track` ? `from .models.track import Track` ? `from .models.vehicle import Vehicle` ? `from .physics.lap_simulation import simulate_lap` ? `from .physics.solver import simulate_lap_transient` ? `from __future__ import annotations` ? `import argparse`

- [ ] L20 `main`

### `ev_lap_sim/tools/__init__.py`

No executable statements.

### `ev_lap_sim/tools/convert_track_xlsx.py`

Imports `from __future__ import annotations` ? `from pathlib import Path` ? `import argparse` ? `import json` ? `import pandas as pd`

- [ ] L25 `xlsx_to_segments`
- [ ] L55 `main`

### `ev_lap_sim/tools/seven_post.py`

Imports `from ..models.vehicle import Vehicle` ? `from ..physics.vertical import heave_sweep, shock_speed_histogram, simulate_seven_post` ? `from __future__ import annotations` ? `from pathlib import Path` ? `from plotly.subplots import make_subplots` ? `import argparse` ? `import numpy as np` ? `import plotly.graph_objects as go`

- [ ] L32 `main`
- [ ] L76 `main.road`

### `ev_lap_sim/tools/sweep.py`

Imports `from ..io.track_import import import_track` ? `from ..models.track import Track` ? `from ..models.vehicle import Vehicle` ? `from ..physics.lap_simulation import simulate_lap` ? `from ..physics.solver import simulate_lap_transient` ? `from __future__ import annotations` ? `from pathlib import Path` ? `import argparse` ? `import dataclasses` ? `import pandas as pd` ? `import plotly.graph_objects as go` ? `import time`

- [ ] L42 `_set_param`
- [ ] L76 `run_sweep`
- [ ] L111 `sweep_figure`
- [ ] L139 `main`

### `validation/test_against_known_laptimes.py`

Imports `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from pathlib import Path` ? `import pytest`

- [ ] L21 `example_car`
- [ ] L25 `test_skidpad_order_of_magnitude`
- [ ] L32 `test_autocross_order_of_magnitude`
- [ ] L41 `test_integration_step_convergence`

### `validation/test_battery.py`

Imports `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from ev_lap_sim.physics.solver import simulate_lap_transient` ? `from pathlib import Path` ? `import dataclasses` ? `import numpy as np` ? `import pytest`

- [ ] L17 `car`
- [ ] L22 `qss_lap`
- [ ] L28 `transient_lap`
- [ ] L33 `test_ocv_curve_monotonic`
- [ ] L43 `test_soc_decreases_and_plausible`
- [ ] L53 `test_current_limits`
- [ ] L61 `test_voltage_window`
- [ ] L71 `test_regen_occurs_under_braking`
- [ ] L80 `test_regen_reduces_consumption`
- [ ] L98 `test_endurance_energy_consistency`

### `validation/test_dashboard.py`

Imports `from ev_lap_sim.dashboard.app import create_app, lap_card_text, make_battery_fig, make_delta_fig, make_gg_fig, make_map_fig, make_powertrain_fig, make_slip_fig, make_speed_fig, make_steering_fig, run_sim` ? `from pathlib import Path` ? `import plotly.graph_objects as go` ? `import pytest`

- [ ] L29 `results`
- [ ] L36 `test_all_figures`
- [ ] L44 `test_empty_figures_do_not_break`
- [ ] L51 `test_steering_figure`
- [ ] L66 `test_slip_figure`
- [ ] L88 `test_final_delta_consistent`
- [ ] L97 `test_lap_time_card`
- [ ] L103 `test_app_builds`

### `validation/test_physics.py`

Imports `from ev_lap_sim.models.aero import AeroParams` ? `from ev_lap_sim.models.powertrain import PowertrainParams` ? `from ev_lap_sim.models.tire import TireParams` ? `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import BrakeParams, G, Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `import numpy as np` ? `import pytest`

- [ ] L22 `analytical_car`
- [ ] L48 `test_skidpad_analytical`
- [ ] L62 `test_straight_top_speed`
- [ ] L73 `test_powertrain_envelope`
- [ ] L91 `test_friction_ellipse`
- [ ] L110 `test_energy_consistency`
- [ ] L131 `test_downforce_increases_cornering_speed`
- [ ] L153 `_car_with_drive`
- [ ] L169 `test_awd_launches_harder_than_rwd`
- [ ] L183 `test_rwd_beats_fwd_with_rear_weight_bias`
- [ ] L193 `test_invalid_drive_type_raises`

### `validation/test_references.py`

Imports `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from ev_lap_sim.physics.solver import simulate_lap_transient` ? `from pathlib import Path` ? `import json` ? `import pytest`

- [ ] L21 `_load_references`
- [ ] L36 `test_external_references`

### `validation/test_track_import.py`

Imports `from ev_lap_sim.io.track_import import import_track, latlon_to_xy, track_from_xy` ? `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import G, Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from pathlib import Path` ? `import numpy as np` ? `import pytest`

- [ ] L16 `_xy_to_latlon`
- [ ] L24 `test_synthetic_circle_curvature`
- [ ] L38 `test_gpx_circle`
- [ ] L58 `test_csv_xy_open_straight`
- [ ] L72 `test_autocross_roundtrip`
- [ ] L96 `test_project_example_gpx`

### `validation/test_transient.py`

Imports `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import G, Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from ev_lap_sim.physics.load_transfer import corner_loads, lateral_transfer_per_axle` ? `from ev_lap_sim.physics.solver import _steady_state_roll, simulate_lap_transient` ? `from pathlib import Path` ? `import numpy as np` ? `import pytest`

- [ ] L18 `car`
- [ ] L23 `skidpad_results`
- [ ] L29 `autocross_results`
- [ ] L34 `test_skidpad_transient_vs_qss`
- [ ] L45 `test_autocross_transient_consistent`
- [ ] L51 `test_load_sum`
- [ ] L63 `test_lateral_transfer_moment_closure`
- [ ] L81 `test_sprung_cg_height_above_combined`
- [ ] L92 `test_corner_loads_correct_direction`
- [ ] L101 `test_roll_angle_plausible`
- [ ] L113 `test_centerline_deviation`
- [ ] L119 `test_energy_positive_and_consistent_with_regen`

### `validation/test_vertical.py`

Imports `from ev_lap_sim.models.damper import DamperParams` ? `from ev_lap_sim.models.track import Track` ? `from ev_lap_sim.models.vehicle import Vehicle` ? `from ev_lap_sim.physics.lap_simulation import simulate_lap` ? `from ev_lap_sim.physics.vertical import heave_sweep, shock_speed_histogram, simulate_seven_post` ? `from ev_lap_sim.tools.sweep import _set_param, run_sweep` ? `from pathlib import Path` ? `import numpy as np` ? `import pytest`

- [ ] L23 `car`
- [ ] L30 `test_damper_curve`
- [ ] L48 `test_static_equilibrium`
- [ ] L60 `test_heave_transmissibility`
- [ ] L72 `test_shock_speed_histogram`
- [ ] L73 `test_shock_speed_histogram.road`
- [ ] L88 `test_set_nested_param`
- [ ] L96 `test_mass_sweep_heavier_is_slower`
