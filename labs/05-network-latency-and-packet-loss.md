# Lab 05 — Network latency and packet loss

## Safety
Run only in a disposable VM on a test interface. `tc netem` changes traffic behaviour on the selected interface and can disrupt your SSH session. Prefer the VM console. Record the interface and cleanup command before applying changes.

## Part A: Baseline
```bash
ip -br addr
ip route
ping -c 10 1.1.1.1
mtr -rw -c 10 1.1.1.1
ss -s
ip -s link
```
Use a destination you are authorised to test. ICMP may be filtered, so missing ping replies do not alone prove packet loss.

## Part B: Add controlled delay (optional)
Identify the correct interface first:
```bash
ip route get 1.1.1.1
```
Set `IFACE` to the interface shown by the route lookup. From the VM console:
```bash
IFACE="eth0"   # Replace with your actual test interface
sudo tc qdisc add dev "$IFACE" root netem delay 200ms
```
Observe:
```bash
ping -c 10 1.1.1.1
```

## Part C: Remove impairment immediately after the test
Use the same interface:
```bash
sudo tc qdisc del dev "$IFACE" root
sudo tc qdisc show dev "$IFACE"
```
If the add command reports an existing qdisc, inspect it before changing anything; do not blindly replace existing traffic-control configuration.

## Investigation prompts
- What was baseline RTT versus impaired RTT?
- Is latency consistent or variable?
- Does packet loss appear at the host, interface, route, or destination?
- Why can an intermediate hop show loss while the final destination does not?
- What evidence would you gather before escalating to a network team?

## Deliverable
Record the interface, baseline and impaired measurements, exact cleanup performed, and post-cleanup validation.
