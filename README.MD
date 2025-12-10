# 💻 PowerShell Hyper-V VM Provisioner (Debian Base)

This repository hosts a foundational PowerShell script designed to automate the creation and configuration of a Debian Virtual Machine (VM) within a Hyper-V environment.

This initial script serves as **Stage 1: VM Provisioning** for a planned complete **Zero-Touch Provisioning (ZTP)** solution.

---

## ✨ Current Features (Stage 1: Provisioning)

The `Deploy-Debian.ps1` script handles the creation and configuration of the VM's hardware, demonstrating proficiency in Hyper-V administration via PowerShell.

* **IaC Implementation:** Defines all VM hardware parameters (CPU, RAM, Disk Size) in a repeatable, version-controlled script.
* **Hyper-V Management:** Leverages the native `New-VM` and `Set-VM` PowerShell cmdlets.
* **Ready for Install:** Automatically creates and attaches the VHDX, mounts the Debian installation ISO, and configures the VM to boot from the installation media.

---

## 🛠️ Planned Roadmap (Stage 2: Zero-Touch Provisioning)

The next phase of this project will focus on automating the OS installation itself to achieve a complete, hands-off deployment process.

| Feature | Goal | DevOps Principle |
| :--- | :--- | :--- |
| **Preseed Integration** | Integrate a `preseed.cfg` file to answer all Debian installer prompts non-interactively. | Configuration Management |
| **Silent Boot** | Modify the ISO or use a network server (HTTP/TFTP) to pass the preseed URL automatically, eliminating manual input at the boot menu. | Full Automation/Efficiency |
| **Post-Configuration** | Use PowerShell Direct or SSH to run post-OS installation setup (e.g., install Hyper-V integration services, update packages). | Pipeline Orchestration |