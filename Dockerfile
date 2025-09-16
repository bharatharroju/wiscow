FROM rockylinux:9

# Enable EPEL (Extra Packages) and install dependencies
RUN dnf -y install epel-release && \
    dnf -y install cowsay fortune-mod nmap-ncat && \
    dnf clean all

WORKDIR /app
COPY wisecow.sh /app/wisecow.sh
RUN chmod +x /app/wisecow.sh

EXPOSE 4499
CMD ["./wisecow.sh"]

