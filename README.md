# 🛡️ Enterprise Patch Management Lab: Windows Server Update Services (WSUS)

An automated on-premises patch management and staged deployment lab built on **Windows Server** and **Active Directory (`Lab-test.local`)**. This project demonstrates how an enterprise IT team centralizes Windows Update distribution, saves WAN bandwidth, enforces Group Policy (GPO) client-side targeting, and validates patches in a **Pilot ring** before deploying to **Production**.

---

## 🎯 Project Objectives
* **Centralized Patch Governance:** Eliminate unmanaged direct internet downloads by routing all workstation update requests through an internal WSUS server (`http://lab-test.local`).
* **Storage Isolation:** Dedicate a separate volume (`E:\WSUS`) for Windows Update binaries so patch storage cannot exhaust the `C:\` operating system drive.
* **Staged Ring Deployment:** Segment endpoints into `Pilot-Workstations` and `Production-Workstations` via Active Directory Group Policy to test critical and security updates safely before broad rollout.
* **Verification & Auditing:** Confirm GPO registry injection, client check-in status, and successful patch installation on managed endpoints.

---

## 🏗️ Lab Environment & Architecture

| Role | Hostname (FQDN) | Operating System | Key Configuration |
| :--- | :--- | :--- | :--- |
| **Domain Controller & DNS** | `DC01.Lab-test.local` | Windows Server | Active Directory (`Lab-test.local`), DNS, Group Policy Management |
| **WSUS Patch Server** | `SRV-WSUS.Lab-test.local` | Windows Server | WSUS Role (WID Database), HTTP Port `8530`, Storage on `E:\WSUS` |
| **Managed Endpoint** | `CLIENT01.Lab-test.local` | Windows 10/11 Pro | Domain-joined client inside `Workstations` OU (`Pilot-Workstations` group) |

---

## 📸 Implementation & Verification Evidence

### 1. WSUS Role Installation & Initial Synchronization (`SRV-WSUS`)
Installed the WSUS role via PowerShell, initialized the update content directory on `E:\WSUS`, and completed metadata synchronization with Microsoft Update for Windows 10/11 Critical and Security updates.

![WSUS Synchronization Status](evidences/01-wsus-sync-status.PNG)

---

### 2. Staged Rollout Rings (Computer Groups)
Configured two custom computer groups (`Pilot-Workstations` and `Production-Workstations`) and enabled **Group Policy / Registry Client-Side Targeting** so endpoints automatically register into their designated patch ring.

![WSUS Computer Groups](evidences/02-wsus-computer-groups.png)

---

### 3. Group Policy Object (GPO) Configuration (`DC01`)
Created and linked the **`WSUS-Client-Configuration`** GPO to the `Workstations` Organizational Unit, enforcing automatic update scheduling, intranet WSUS server targeting (`http://lab-test.local`), and `Pilot-Workstations` group assignment.

![GPO WSUS Settings](evidences/03-gpo-wsus-settings.PNG)

---

### 4. Client GPO Enforcement & Registry Verification (`CLIENT01`)
Forced a Group Policy refresh (`gpupdate /force`), triggered an update scan (`UsoClient StartScan`), and audited the Windows Registry (`HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate`) to confirm the endpoint received the intranet WSUS URL and target group.

![Client Registry Verification](evidences/04-client-registry-gpresult.PNG)

---

### 5. Update Approval for Pilot Ring (`SRV-WSUS`)
Verified that `CLIENT01.Lab-test.local` checked into the `Pilot-Workstations` group and approved selected Critical and Security updates specifically for the Pilot ring.

![WSUS Update Approval](evidences/05-wsus-update-approval.PNG)

---

### 6. End-to-End Patch Installation Verification (`CLIENT01`)
Confirmed that `CLIENT01` downloaded and installed the approved updates directly from `SRV-WSUS.Lab-test.local`, completing the end-to-end patch lifecycle.

![Client Update Installed](evidences/06-client-update-installed.PNG)

---

## 📁 Repository Structure
```text
windows-server-wsus-patch-management/
├── README.md                              # Project documentation and verification evidence
├── scripts/
│   ├── Install-WSUS-Role.ps1              # Automated WSUS role install & E:\WSUS configuration
│   └── Force-Client-WSUS-CheckIn.ps1      # Client gpupdate, registry audit & update scan
└── evidence/
    ├── 01-wsus-sync-status.png
    ├── 02-wsus-computer-groups.png
    ├── 03-gpo-wsus-settings.png
    ├── 04-client-registry-gpresult.png
    ├── 05-wsus-update-approval.png
    └── 06-client-update-installed.png
```

---

## 💡 Industry Context & Cloud Transition
While Microsoft announced the deprecation of new feature development for WSUS starting in Windows Server 2025, on-premises WSUS remains widely deployed across regulated, air-gapped, and hybrid corporate environments. The patch governance principles demonstrated in this lab—**staged rollout rings, GPO enforcement, bandwidth optimization, and compliance verification**—directly translate to modern cloud management platforms such as **Microsoft Intune** and **Windows Autopatch**.
