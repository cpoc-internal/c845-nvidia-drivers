cat << 'SCRIPT' > netplan-2.sh
#!/bin/bash
# eargueda

# To apply this configuration on another server, double-check the ETHERNET interface names and update the IP addresses as needed.

set -e

# ----------------- Configuration Variables -----------------
NETPLAN_FILE="/etc/netplan/50-config.yaml"

sudo tee "$NETPLAN_FILE" > /dev/null << 'EOF'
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

echo "Validating and applying Netplan configuration..."
sudo netplan generate
sudo netplan apply

echo "----------------------------------------"
echo "Netplan configuration created and applied successfully."
echo "File location: $NETPLAN_FILE"
echo "Content:"
sudo cat "$NETPLAN_FILE"
echo "----------------------------------------"

if ! command -v ifconfig &> /dev/null; then
    echo "Installing net-tools..."
    sudo apt-get update -qq && sudo apt-get install -y net-tools
fi

sleep 2
ifconfig
echo "Done."
SCRIPT

chmod +x netplan-2.sh
