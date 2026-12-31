# edge-ai-bench

Open hardware price, silicon, bus-limit, and Linux config-flag reference accompanying **Node & Bench Episode 1** (`Pi 5 16GB ($385) vs AI HAT+ 2 ($375) vs Orin Super`).

Zero sponsors. No email gate. Data files in `data/` are licensed **CC-BY-4.0**; config snippets and scripts in `configs/` are **MIT**.

## Late-2026 Bootable Cost Matrix (Verified Dec 30, 2026)

| Board / Pair | Launch MSRP | Dec 30, 2026 Street | Real AI Compute | Bus / Power Catch | Mandatory Flag / Pick |
|---|---|---|---|---|---|
| **Raspberry Pi 5 (16 GB bare)** | `$120` | **`$385`** | `0 TOPS` NPU (CPU only) | 4 DRAM hikes (`+$265` for soldered LPDDR4X only); USB 3.0 `~400-450 MB/s` | `usb_max_current_enable=1` on non-PD splitters |
| **Pi 5 (8 GB) + AI HAT+ 2** | `$80 + $200` | **`$375`** (`$175 + $200` CanaKit) / **`$400`** (Adafruit `$225`) | **`40 TOPS INT4`** (`Hailo-10H` + dedicated `8 GB LPDDR4X`) | OS defaults PCIe lane to Gen2 (`~500 MB/s`); blocks top-mount PoE+ HAT; requires compiled `.hef` binaries (not CUDA) | `dtparam=pciex1_gen=3` (`~985 MB/s`) + `RTL9210B`/`ASM2362` (`unmap`) |
| **Pi 5 (16 GB) + AI HAT+ 2** | `$120 + $200` | **`$585-$610`** | **`40 TOPS INT4`** (`Hailo-10H`) | `+$210` over 8 GB pair for host RAM only | Same PCIe Gen3 + USB flags |
| **Jetson Orin Nano Super Dev Kit** | `$249 -> $399` | **`$399+`** official list (watch third-party markups) | **`33.5 TOPS dense INT8`** (`67 TOPS 2:4 sparse`) | Full CUDA + TensorRT over `8 GB LPDDR5 @ 102 GB/s`; `19V` barrel jack (no native PoE); bottom `M.2 Gen3 x4` (`~3.5 GB/s`, tight heatsink clearance) | Wait for `$399` official stock when CUDA/TensorRT is required |

> Raw CSV: [`data/ep1_bootable_cost_matrix.csv`](data/ep1_bootable_cost_matrix.csv)

## Storage & Power Traps Covered in Episode 1

1. **Pi 5 PCIe Gen2 Default Cliff:** Add `dtparam=pciex1` and `dtparam=pciex1_gen=3` to `/boot/firmware/config.txt` and reboot so the Hailo-10H PCIe lane runs at Gen3 x1 (`~985 MB/s`) instead of Gen2 (`~500 MB/s`).
2. **2 TB DRAM-less NVMe Behind Pi 5 USB 3.0:** Drives such as the SanDisk Optimus 7100 / WD_BLACK SN7100 (`7,250 MB/s` rated, `$240-$340+` street) lose Host Memory Buffer (HMB) across USB-to-NVMe bridges, and Pi 5 USB 3.0 caps around `400-450 MB/s` (~94% wasted). Using a `$60-$95` 1 TB NVMe saves `$200+/node`.
3. **Non-PD `600 mA` USB Clamp:** Without `usb_max_current_enable=1`, non-PD 5V supplies clamp USB ports at `600 mA` instead of `1.6 A` shared across all 4 ports.
4. **USB-NVMe TRIM / `unmap`:** Prefer `RTL9210B` or `ASM2362` bridges over flaky `JMS583`, and set `provisioning_mode=unmap` via udev (`configs/99-usb-nvme-unmap.rules`) so `blkdiscard` / `fstrim` works.

## Related Links

- Full Episode 1 video (YouTube): https://www.youtube.com/watch?v=BxXit0sqStI
- 28s Episode 1 Short (YouTube Shorts): https://www.youtube.com/shorts/zHdSe0bhExc
- Companion post & config guide: https://nodeandbench.com/pi-5-16gb-vs-ai-hat-2-vs-orin-nano-super-2026/
- Node & Bench main site: https://nodeandbench.com/
- Sentinel GPU NVR stack (`AGPL-3.0`): https://github.com/dmitriy718/sentinel
- Dedicated B2B HIL CI runners (`Horizon Services — EdgeLab`): https://edgelab.horizonsvc.com/edgelab?ref=github

## Contributing Community Benchmark Rows (PRs Welcome)

Open a PR adding a verified row to `data/community_runs.csv` (Intel N100, Mac mini M4, RK3588, Coral TPU, Jetson Orin, or Pi 5 + Hailo-10H) with:
- Exact board SKU, storage bridge/NVMe model, PSU voltage/type
- Exact `vcgencmd` / `lspci -vv` / `nvpmodel` / `tegrastats` or Kill-A-Watt AC wall-watt notes
- Date verified and reproducible command lines (no unverified marketing claims)
