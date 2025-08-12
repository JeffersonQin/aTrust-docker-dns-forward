# start the udp proxy server
source $HOME/.cargo/env
udpproxy -b 0.0.0.0 -l 1153 -h 198.18.255.1 -r 53 &

# original service
start.sh
