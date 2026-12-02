# Host power-on hours on the X570D4U

## Stock BMC 3.09.00

The dashboard labels the value **Up Time**. The `models/app_config` module in
the shipped web bundle fetches `/api/status/uptime`. `StatsView.updateUptime`
multiplies `minutes_per_count` by `poh_counter_reading` and displays the result
in days and hours. The corresponding bundle lines are 42510–42519 and
42765–42770.

The REST handler `get_poh_counter_func` in `spx_restservice` calls
`LIBIPMI_HL_ChassisPOH`. ARM disassembly of that wrapper in `libipmi.so.6.49.0`
at `0x3b11c` shows chassis net function `0x00`, command `0x0f`, with no request
payload. `GetPOHCounter` at `0x49264` in `libipmimsghndlr.so.6.205.0` returns
60 minutes per count and a 32-bit little-endian count. It reads the value from
the same BMC state field as `Get_BMCInfo_GENConfig_POHCounterReading` in
`libipmi_helper.so.6.4.0` at `0x3cb6c`. The stock counter's write and persistence
path and this board's historical value remain unverified.

REA reported `get_poh_counter_func` as
`ev_9349dd98ca03dc1d686b7ac4bf423eac0725051d0ed21ed1324f5defa5de1bb8` and
`GetPOHCounter` as
`ev_ca9af7a48536b567c2d3409ed5b97bc654e58b77c36befe8f8bdc29146ed111e`.
ARM disassembly confirmed the argument values and response byte order.

## Stock BIOS L1.79C

UEFIExtract decoded 4,216 section bodies, including 1,880 unique bodies. A
string search found no chassis power-on-hours label in either `ServerMgmtSetup`
variant. FullShell's SMBIOS label `NextScheduledPowerOnHour` describes the
scheduled power-on time. Instruction inspection of the BIOS's AMI IPMI
transport callers found no direct chassis `0x00/0x0f` request. REA PE inventory
evidence is `ev_49ed8ac43d9ac6308875c675a30dda2545631700a27de15cb26bfa34968a8261`.
Computed requests, alternate transports and the live BIOS setup screen were
outside the verification. The confirmed display is on the stock BMC dashboard.

## OpenBMC integration

`x86-power-control` increments `xyz.openbmc_project.State.PowerOnHours.POHCounter`
once per complete hour while it sees the host as running. It restarts the hour
timer when the host turns on or the service starts with the host running. The
X570D4U settings override provides the previously missing D-Bus object and
persists the count through the existing Settings service. The new counter
starts at zero unless the Settings service already has a saved value.

OpenBMC's existing IPMI handler serves the same command with the same units.
The Overview page reads `Oem.OpenBmc.PowerOnHours` from the Redfish ComputerSystem
resource. Both interfaces return the persisted counter even when the host is off.
