#!/bin/sh
# Only the matixkg user may reach the ID/relay ports over loopback. hbbr treats a loopback TCP connection as its admin
# console, and 21118/21119 trust X-Real-IP, so host-networked containers (agents-backend, the linker) must not reach them.
set -e
for T in iptables ip6tables; do
  for P in tcp udp; do
    R="OUTPUT -o lo -p $P --dport 21114:21119 -m owner ! --uid-owner matixkg -j REJECT"
    $T -C $R 2>/dev/null || $T -I $R
  done
done
