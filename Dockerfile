FROM ghcr.io/iximiuz/labs/rootfs:ubuntu-26-04

RUN sudo apt update \
    && sudo apt install -y postgresql-common \
    && sudo /usr/share/postgresql-common/pgdg/apt.postgresql.org.sh -y \
    && cat /etc/apt/sources.list.d/pgdg.sources \
    && sudo apt install -y postgresql-18 \
    && sudo systemctl enable postgresql

RUN { echo "Welcome to iximiuz Labs' PostgreSQL 18 Playground! 🚀\n"; \
      echo "Run \`sudo -u postgres psql\` to connect to the PostgreSQL server\n"; \
      echo "This is also a Ubuntu Playground! Details below!\n"; \
      cat $HOME/.welcome; \
    } > $HOME/.new_welcome && mv $HOME/.new_welcome $HOME/.welcome
