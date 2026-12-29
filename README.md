# Rh-like Security Hardening

A modular collection of Bash scripts designed to automate **Rh-like security hardening**, enforce **security best practices**, and configure **automatic security updates**.

The project aims to provide a simple, consistent, and extensible approach to improving Rh-like system security.

## Features

- **Security Hardening**: Apply recommended security configurations.
- **Automatic Security Updates**: Configure automated installation of security patches.
- **Modular Architecture**: Independent, self-contained configuration modules.
- **Easy Extensibility**: Add new modules without modifying the main script.

## Usage

Run all available modules with root privileges:

`sudo bash init.sh`

Each module is executed independently from its own directory through its `install.sh` script.

## Modules

| module | description |
|---|---|
| `dnf-automatic` | Automatic security updates using DNF. |
| `aide` | Integrity. |
| `clamav` | Antivirus. |
| `lynis` | Audit and Hardening. |
| `fail2ban` | Intrusion prevention. |
| `rkhunter` | Rootkit, backdoors, exploits hunter. |

## Disclaimer

Review and test all configurations before deploying them to production environments.


## Debug Examples

``` bash
echo "========== AIDE =========="
journalctl -u aide-check.service -n 100 --no-pager | grep -Ei 'changed|added|removed|entries|error|warning'

echo "========== RKHUNTER =========="
journalctl -u rkhunter-check.service -n 100 --no-pager | grep -Ei 'warning|infected|suspicious|error'

echo "========== CLAMAV =========="
journalctl -u clamav-check.service -n 100 --no-pager | grep -Ei 'infected|found|scanned|error|warning'

echo "========== LYNIS =========="
grep -Ei '^(warning|suggestion|hardening_index)=' /var/log/lynis-report.dat

echo "========== FAIL2BAN =========="
fail2ban-client status sshd
```