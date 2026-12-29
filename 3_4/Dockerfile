FROM docker:git

WORKDIR /usr/src/app
COPY builder.sh /usr/src/app/builder.sh
RUN chmod +x /usr/src/app/builder.sh

ENTRYPOINT ["/usr/src/app/builder.sh"]
