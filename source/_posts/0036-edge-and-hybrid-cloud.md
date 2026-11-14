---
episode: 0036
date: 2026-11-09
libsynId: 43756229
summary: |
  The cloud is not always where the work needs to happen. Carl and Brandon
  explore how latency, connectivity, and data boundaries shape hybrid and edge
  systems, from local video inference to configuration twins and cloud-managed,
  edge-executed workloads.
---

# Edge + Hybrid Cloud: Building for Low Latency, Local Control, and Cloud Scale

## Summary

The cloud is fast, but it cannot outrun physics or conjure an internet
connection in the middle of the ocean. Carl and Brandon explore why latency,
privacy, and unreliable connectivity push compute closer to the work. Chemical
leak detection, robotics video, and financial trading show how local processing
and cloud analysis serve different roles. The practical patterns keep real-time
decisions and state local, then send insights or synchronize data when
connectivity allows.

Cloud-native tools still fit at the edge, but containers do not erase the
challenges of disconnected operation. Configuration twins, missed updates, and
device retirement make compatibility and lifecycle management essential, while
local compute still needs its own resilience plan. The trade-offs span central
control versus autonomy, data residency, and hardware costs. Neither moving
everything to the cloud nor putting Kubernetes at every site is a universal
answer. Good hybrid architecture models reality: what must happen locally, what
can wait, and what keeps working when the connection disappears?

## Links

- [Device twins: desired and reported state in Azure IoT Hub](https://learn.microsoft.com/en-us/azure/iot-hub/iot-hub-devguide-device-twins)
- [Azure ExpressRoute overview](https://learn.microsoft.com/en-us/azure/expressroute/expressroute-introduction)
- [GitHub Actions self-hosted runners](https://docs.github.com/en/actions/concepts/runners/self-hosted-runners)
