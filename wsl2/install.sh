#!/bin/bash -ev

systemctl --user mask --now gpg-agent.service gpg-agent.socket gpg-agent-ssh.socket gpg-agent-extra.socket gpg-agent-browser.socket

sudo apt update
sudo apt install -y socat iproute2
