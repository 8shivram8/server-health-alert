# Server Health Alert Script (Linux + Postfix)

This project sends **email alerts** when your Linux server's:

- CPU usage is too high
- Memory usage is too high
- Disk usage is too high

It is intended to be run as a **cron job** and uses:
- `top`, `free`, `df` to get metrics
- `mail` (Postfix + Gmail SMTP) to send emails

---

## 🚀 Features

- Alert on high CPU usage
- Alert on high Memory usage
- Alert on high Disk usage
- Configurable thresholds
- Simple Bash script

---

## 🧩 Requirements

- Linux (tested on Ubuntu)
- `postfix` configured with Gmail SMTP
- `mailutils` package
- `bc` command-line calculator

Install dependencies (Ubuntu):

```bash
sudo apt update
sudo apt install postfix mailutils bc -y


Configure Postfix with Gmail SMTP before using this script

📂 Files

health_alert.sh – main script



⚙️ Usage

Clone or copy the script:

git clone https://github.com/<your-username>/server-health-alert.git
cd server-health-alert



Edit the script and set your email:

nano health_alert.sh




Change:

RECEIVER="your-email@gmail.com"



Make it executable:

chmod +x health_alert.sh


Test manually:

./health_alert.sh


Set up a cron job (every 10 minutes):

crontab -e


Add:

*/10 * * * * /path/to/server-health-alert/health_alert.sh


Save and exit. The script will now run every 10 minutes.




🧪 Testing Alerts

To test quickly, you can temporarily lower thresholds inside the script, like:

THRESHOLD_CPU=1
THRESHOLD_MEM=1
THRESHOLD_DISK=1


Run the script and check your email.

🧠 Notes

This project is for learning Linux, Postfix, and monitoring basics.

You can extend it with logging, Slack alerts, Telegram bots, etc.

📜 License

You can use, modify, and share this script freely


Save and exit.


