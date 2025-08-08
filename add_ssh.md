# **Setting up SSH on Ubuntu (Port 22)**

## **1. Install SSH Server**

Run:

```bash
sudo apt update
sudo apt install openssh-server -y
```

---

## **2. Start and Enable SSH**

```bash
sudo systemctl enable ssh
sudo systemctl start ssh
sudo systemctl status ssh
```

You should see:

```
Active: active (running)
```

---

## **3. Allow SSH Through Firewall**

If firewall (`ufw`) is active:

```bash
sudo ufw allow 22/tcp
sudo ufw enable   # only if firewall is not already enabled
sudo ufw status
```

You should see:

```
22/tcp  ALLOW  Anywhere
```

---

## **4. Verify SSH is Listening**

```bash
sudo ss -tulpn | grep :22
```

Example output:

```
LISTEN 0 128 0.0.0.0:22  0.0.0.0:*  users:(("sshd",pid=1234,fd=3))
```

---

## **5. Find Your IP**

```bash
hostname -I
```

Example:

```
192.168.1.50
```

---

## **6. Connect to Your Machine**

From another device on the same network:

```bash
ssh username@<your-ip>
```

Example:

```bash
ssh tejas@192.168.1.50
```

* Replace `username` with your Ubuntu username.

---

## **Common Errors & Fixes**

| Error Message                            | Cause                       | Fix                                         |
| ---------------------------------------- | --------------------------- | ------------------------------------------- |
| `Connection refused`                     | SSH service not running     | Run `sudo systemctl start ssh`              |
| `Permission denied (publickey,password)` | Wrong username or password  | Check username and try again                |
| `No route to host`                       | Network issue               | Check that both devices are on same network |
| `Port 22: Connection timed out`          | Firewall or router blocking | Run `sudo ufw allow 22/tcp`                 |
| `ssh: Could not resolve hostname`        | Wrong IP or hostname        | Verify with `hostname -I`                   |

---
