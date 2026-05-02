# reset rule
iptables -F
iptables -X
iptables -Z

#IP forwarding
sysctl -w net.ipv4.ip_forward=1


# traffic on loopback
iptables -A INPUT -i lo -j ACCEPT

#establish connection
iptables -A INPUT -m state --state ESTABLISHED,RELATED -j ACCEPT
iptables -A FORWARD -m state --state ESTABLISHED,RELATED -j ACCEPT

#shh to firewall
iptables -A INPUT -p tcp --dport 22 -j ACCEPT

#rate limiter
iptables -A FORWARD -p tcp --syn -s 10.0.3.0/24 -d 192.168.60.0/24 -m limit --limit 5/s --limit-burst 10 -j ACCEPT

#drop extra packet
iptables -A FORWARD -p tcp --syn -s 10.0.3.0/24 -d 192.168.60.0/24 -j DROP

#allow traffic between network
iptables -A FORWARD -s 192.168.60.0/24 -d 10.0.3.0/24 -j ACCEPT

#log dropped packet
iptables -A FORWARD -j LOG --log-prefix "FW DROP: "

echo "Firewall rules applied successfully."