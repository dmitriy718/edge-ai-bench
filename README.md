# edge-ai-bench

Open hardware pricing, GPU/NPU VRAM & compute benchmarks, power budgets, and runnable Linux config files accompanying **Node & Bench Season 1** (self-hosted edge vision & local AI box testing).

Zero sponsors. No email gate. Data files in `data/` are licensed **CC-BY-4.0**; scripts and configs in `configs/` are **MIT**.

## Interactive Buy-vs-CI Calculator
- Compare DIY hardware CapEx + engineer hours + US EIA power costs (`$0.1864/kWh` Oct 2026) vs burst cloud GPU (`RunPod`) vs single-tenant B2B CI (`Horizon Services EdgeLab`):
  https://nodeandbench.com/tools/edge-ai-buy-vs-ci-calculator/

## Season 1 Datasets & Guides

| Episode | Topic | CSV / Config | Companion Guide |
|---|---|---|---|
| **Ep 1 (Live)** | Pi 5 16GB (`$385`) vs AI HAT+ 2 (`$375`) vs Orin Nano Super (`$399+`) | [`data/ep1_bootable_cost_matrix.csv`](data/ep1_bootable_cost_matrix.csv) · [`configs/pi5_ai_hat2_boot_flags.txt`](configs/pi5_ai_hat2_boot_flags.txt) · [`configs/99-usb-nvme-unmap.rules`](configs/99-usb-nvme-unmap.rules) | [Watch Ep 1](https://www.youtube.com/watch?v=BxXit0sqStI) · [Short #1](https://www.youtube.com/shorts/zHdSe0bhExc) · [Guide](https://nodeandbench.com/pi-5-16gb-vs-ai-hat-2-vs-orin-nano-super-2026/) |
| **Ep 2** | `1,978` Tests Passed. Camera AI Still Crashed (`35.05h` RTX 5060 Soak) | [`data/ep2_soak_bugs.csv`](data/ep2_soak_bugs.csv) | [Guide](https://nodeandbench.com/self-hosted-vision-ai-72-hour-stress-test-rtx-5060/) |
| **Ep 3** | Why 4 AI Boards Break This `$80` PoE+ Switch (`ASUS EBP15 60W`) | [`configs/pi5_ai_hat2_boot_flags.txt`](configs/pi5_ai_hat2_boot_flags.txt) · [`configs/99-usb-nvme-unmap.rules`](configs/99-usb-nvme-unmap.rules) | [Guide](https://nodeandbench.com/asus-ebp15-60w-poe-switch-ai-cluster-vlan/) |
| **Ep 4** | Used x86 Mini PC vs `40 TOPS` Pi 5 | Pending real purchased hardware + Kill-A-Watt capture | [Hardware Hub](https://nodeandbench.com/local-ai-hardware-bench/) |
| **Ep 5** | Squeezed a `27B` AI Agent Into `8 GB` VRAM (`7,696 / 7,709 MiB`) | [`data/ep5_8gb_vram_fits.csv`](data/ep5_8gb_vram_fits.csv) · [`configs/serve-model-8gb.sh`](configs/serve-model-8gb.sh) | [Guide](https://nodeandbench.com/27b-agent-8gb-vram-rtx-5060/) |
| **Ep 6** | Local AI Stalled `11m+` and Started Lying (`-np 1` Thrash & Compaction) | [`configs/verify-invoice-assert.py`](configs/verify-invoice-assert.py) | [Guide](https://nodeandbench.com/local-agent-reliability-kv-thrash-compaction/) |
| **Ep 7** | Why a `$99/mo` AI Board Rental Loses `-$45/mo` | [`data/ep7_loaded_economics_vs_runpod.csv`](data/ep7_loaded_economics_vs_runpod.csv) | [Calculator](https://nodeandbench.com/tools/edge-ai-buy-vs-ci-calculator/) · [Guide](https://nodeandbench.com/why-99-mo-ai-board-rental-loses-money/) |

## Ecosystem Links
- **Node & Bench Hardware Bench Hub:** https://nodeandbench.com/local-ai-hardware-bench/
- **Sentinel GPU NVR (`AGPL-3.0`):** https://github.com/dmitriy718/sentinel
- **Horizon Services EdgeLab (B2B Single-Tenant CI):** https://edgelab.horizonsvc.com/edgelab?ref=github

## Contributing Community Benchmark Rows (PRs Welcome)
Open a PR adding a verified row to `data/community_runs.csv` with exact board SKU, USB/PCIe bridge/NVMe model, PSU voltage, real AC wall-watt readings (`Kill-A-Watt` or smart plug), and reproducible command outputs.
