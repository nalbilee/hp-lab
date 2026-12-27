# HP-LAB — Prometheus Queries

PromQL query reference for HP-LAB monitoring.

Prometheus URL: http://192.168.1.132:9090

## 1. Availability

### All monitoring targets

```promql
up
```

### Host availability

```promql
up{job="node-exporter"}
```

## 2. CPU

### CPU usage by core (%)

```promql
100 * (1 - avg by (cpu) (rate(node_cpu_seconds_total{mode="idle"}[5m])))
```

### Overall CPU usage (%)

```promql
100 * (1 - avg(rate(node_cpu_seconds_total{mode="idle"}[5m])))
```

### CPU I/O Wait (%)

```promql
100 * avg(rate(node_cpu_seconds_total{mode="iowait"}[5m]))
```

## 3. Memory

### RAM usage (%)

```promql
100 * (1 - node_memory_MemAvailable_bytes / node_memory_MemTotal_bytes)
```

### Available RAM (GB)

```promql
node_memory_MemAvailable_bytes / 1024 / 1024 / 1024
```

### Swap usage (%)

```promql
100 * (1 - node_memory_SwapFree_bytes / node_memory_SwapTotal_bytes)
```

## 4. Network

### Incoming traffic (Mbit/s)

```promql
rate(node_network_receive_bytes_total{device!="lo"}[5m]) * 8 / 1000000
```

### Outgoing traffic (Mbit/s)

```promql
rate(node_network_transmit_bytes_total{device!="lo"}[5m]) * 8 / 1000000
```

## 5. Disk

### Root filesystem usage (%)

```promql
100 * (1 - node_filesystem_avail_bytes{mountpoint="/",fstype!~"tmpfs|overlay"} / node_filesystem_size_bytes{mountpoint="/",fstype!~"tmpfs|overlay"})
```

### Free root filesystem space (GB)

```promql
node_filesystem_avail_bytes{mountpoint="/",fstype!~"tmpfs|overlay"} / 1024 / 1024 / 1024
```

### Disk read speed (MB/s)

```promql
rate(node_disk_read_bytes_total[5m]) / 1024 / 1024
```

### Disk write speed (MB/s)

```promql
rate(node_disk_written_bytes_total[5m]) / 1024 / 1024
```

## 6. System

### Server uptime (days)

```promql
(node_time_seconds - node_boot_time_seconds) / 86400
```
