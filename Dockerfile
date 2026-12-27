FROM alpine:3.25.1

RUN apk update && apk upgrade && apk add postfix ca-certificates && rm -rf /var/cache/apk/*

EXPOSE 25/tcp
EXPOSE 465/tcp
EXPOSE 587/tcp

LABEL org.opencontainers.image.source="https://github.com/jigfox/smtp-relay"

COPY main.cf /etc/postfix/main.cf

# The package ships /etc/postfix/aliases but not its database; smtpd looks
# it up for local recipients and logs "open database
# /etc/postfix/aliases.lmdb: No such file or directory" on every session.
RUN newaliases

COPY start.sh /start.sh

CMD ["sh", "/start.sh"]
