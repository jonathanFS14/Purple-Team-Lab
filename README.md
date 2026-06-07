# Purple-lab

The first time, you need to start the machines manually with Terraform and then set them up with Ansible. This can take 1 to 2 hours.
After everything is set up, create snapshots of the VMs for example "Baseline". 

## Networking
### Static IP Addresses
The scenario is configured for static ip addresses. The default settings can be manually updated in the terraform/main.tf file for each machine present in the current scenario. 

### 2. Proxmox Server (Target)
The Proxmox server must have the following ISOs uploaded to its storage (e.g., `local:iso/`):

1.  **Windows Server 2019 ISO:**
    *   Filename: `WINDOWS_SERVER_2019_EVAL_x64FRE_en-us.iso` (or update variables to match).
2.  **VirtIO Drivers ISO:**
    *   Filename: `virtio-win-0.1.285.iso` (Check for latest stable version).
3.  **Scripts Helper ISO:**
    *   Filename: `scripts_withcloudinit.iso`
    *   **Note:** This ISO is *generated locally* by the `build_proxmox_iso.sh` script (see Step 1 below) and **MUST be manually uploaded** to the Proxmox ISO storage.

### Installing Terraform
 ```
wget -O - https://apt.releases.hashicorp.com/gpg | sudo gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
 ```
 ```
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(grep -oP '(?<=UBUNTU_CODENAME=).*' /etc/os-release || lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/hashicorp.list
 ```

 ```
sudo apt update && sudo apt install terraform
 ```

### Installing Ansible

Ansible is bundled with the dependencies in the main python script, or can be installed separately with:
 ```
python3 -m pip install --user ansible
 ```
## Manuel startup
### Terraform
#### Go to the terraform folder and run in terminal:
 ```
terraform init - initialize terraform on your machine
 ```
 ```
terraform apply - creating machines in main.tf
 ```
 ```
terraform destroy - deleting machines
 ```
 ```
terraform plan - see what terraform will execute with apply without running it
 ```
### Ansible
#### When the machines are up and running go to ansible folder and run:
 ```
- ansible-playbook -i hosts.ini -i inventory main.yml (this will take a while, 1-2 hours)
 ```
#### Check if the machines are ready:
 ```
- ansible all -i hosts.ini -i inventory -m win_ping
 ```
#### If a machine fails some tasks during the build you can limit main.yml to only run scripts for the limited machine: 
 ```
- ansible-playbook -i hosts.ini -i inventory main.yml --limit srv02
 ```
# Good reads: 
https://owasp.org/www-chapter-bangkok/slides/2025/2025-02-07_Breaking-the-Ticket-A-Beginners-Guide-to-Kerberos-Attacks.pdf

https://www.hackingarticles.in/active-directory-pentesting-using-netexec-tool-a-complete-guide/ 

https://www.ibm.com/think/topics/kerberoasting 

https://hashcat.net/wiki/doku.php?id=example_hashes 

https://hackviser.com/tactics/tools/rpcclient 

https://www.netexec.wiki/ldap-protocol/asreproast 

https://www.hackingarticles.in/a-detailed-guide-on-certipy/ 

https://netwrix.com/en/cybersecurity-glossary/cyber-security-attacks/dcsync-attack/ 

https://www.semperis.com/blog/esc1-attack-explained/ 

https://www.pingcastle.com/ 

https://www.vaadata.com/blog/ad-cs-security-understanding-and-exploiting-esc-techniques/#aioseo-esc4-with-great-power-comes-great-responsibility 

https://xbz0n.sh/blog/adcs-complete-attack-reference 

https://www.hackingarticles.in/active-directory-pentesting-using-netexec-tool-a-complete-guide/ 
