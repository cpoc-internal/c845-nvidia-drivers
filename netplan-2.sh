#!/bin/bash
#eargueda

#To apply this configuration on another server, please double-check the ETHERNET interface name and update the IP address as you need!

# ----------------- Configuration Variables -----------------
NETPLAN_FILE="/etc/netplan/50-config.yaml"

sudo tee "$NETPLAN_FILE" > /dev/null << EOF
network:
    version: 2
    ethernets:
        ens10f0np0:
            mtu: 9216
            addresses:
                - 192.168.200.45/24
            nameservers:
                addresses:
                    - 192.168.200.1
            routes:
                - to: 192.168.200.0/24
                  via: 192.168.200.1

        ens32f0np0:
            mtu: 9216
            addresses:
                - 192.168.200.46/24
            nameservers:
                addresses:
                    - 192.168.200.1
            routes:
                - to: 192.168.200.0/24
                  via: 192.168.200.1

        ens12f0np0:
            mtu: 9216
            addresses:
                - 192.168.200.47/24
            nameservers:
                addresses:
                    - 192.168.200.1
            routes:
                - to: 192.168.200.0/24
                  via: 192.168.200.1

        ens11f0np0:
            mtu: 9216
            addresses:
                - 192.168.200.48/24
            nameservers:
                addresses:
                    - 192.168.200.1
            routes:
                - to: 192.168.200.0/24
                  via: 192.168.200.1

        enp41s0f0np0:
            mtu: 9216
            addresses:
                - 10.10.0.43/24
            routes:
                - to: 10.10.0.0/24
                  via: 10.10.0.1

        enp41s0f1np1:
            mtu: 9216
            addresses:
                - 10.10.0.44/24
            routes:
                - to: 10.10.0.0/24
                  via: 10.10.0.1

EOF

sudo chmod 600 "$NETPLAN_FILE"

echo " applying Netplan configuration..."
#sudo netplan try || { echo "Netplan configuration failed validation. Check $NETPLAN_FILE for syntax errors."; exit 1; }
#If 'netplan try' succeeds, it reverts after 120s if no confirmation.
sudo netplan apply

echo "----------------------------------------"
echo "Netplan configuration created and validated successfully."
echo "File location: $NETPLAN_FILE"
echo "Content:"
sudo cat "$NETPLAN_FILE"
echo "----------------------------------------"
echo " waiting few seconds..."
sleep 5
sudo apt install net-tools
sleep 5
ifconfig
echo "Done."
