# Auto-Restart Health Checker (Linux / SRE)


## 🛠️ What this script does

This script checks the health of the `cron` service on a Linux system and **safely restarts it only when it is genuinely down**.

✨ It is intentionally designed to behave like a cautious on-call engineer:

- 🔍 Verifies the problem before taking action  
- 🧠 Avoids unsafe or unnecessary restarts  
- 📝 Logs every decision for traceability and later analysis


## 💡 Why this script exists

In real production systems, services do not always fail cleanly.

Sometimes a service manager may report a service as running while the actual process is unhealthy, stuck, or missing — and blindly restarting in such cases can make things worse.

🚦 This script exists to:
- avoid blind automation
- verify service health from more than one angle
- take action only when it is safe and justified


## 🔍 How health is checked

The script validates the health of `cron` using **two independent checks**.

### ⚙️ systemd-level check
- Uses `systemctl is-active cron`
- Confirms what the service manager believes
- Fast and standardized, but not always sufficient on its own

### 🧩 process-level check
- Uses `pgrep -x cron`
- Confirms whether the actual cron process exists
- Acts as a ground-truth validation


## 🛡️ Safety logic

The script is intentionally conservative and avoids acting on uncertain signals.

It follows these rules:

- ✅ **Both checks healthy** → no action taken  
- ❌ **Both checks unhealthy** → safe restart attempted  
- ⚠️ **Checks disagree** → anomaly is logged, but no restart is performed  

This prevents:
- unnecessary restarts
- restart loops
- masking deeper system issues


## 🚪 Exit codes

The script uses explicit exit codes so that its behavior is predictable and easy to integrate with schedulers or monitoring tools.

| Exit Code | Meaning |
|---------:|--------|
| `0` | Service healthy or no action taken |
| `1` | Restart attempted successfully |
| `2` | Restart attempted but failed |

These exit codes make the script composable and automation-friendly.


## ▶️ How to run

Ensure the script has execute permissions:

```bash
chmod +x auto_restart.sh


## 🌍 Why this matters in production

In production environments, automation must be **safe, explainable, and predictable**.

This script demonstrates:
- cautious automation instead of blind restarts
- validation before recovery actions
- clear logging for incident investigation
- behavior that mirrors real on-call decision-making

It is intentionally simple, readable, and focused on correctness over complexity.
