#!/bin/sh
set -eu

cd "$(dirname "$0")/.."
umask 077
lab_uid=$(id -u)
if [ "$lab_uid" -eq 0 ]; then
    echo 'Run init.sh as the Debian operator account, without sudo.' >&2
    exit 1
fi

mkdir -p secrets state workspace tls
chmod 700 secrets state tls
if [ ! -e .env ]; then
    {
        printf 'LAB_UID=%s\n' "$lab_uid"
        printf 'LAB_GID=%s\n' "$(id -g)"
        printf 'LAB_PORT=8080\n'
    } > .env
fi
if [ ! -e llm.env ]; then
    cp llm.env.example llm.env
fi
if [ ! -s secrets/web_password ]; then
    openssl rand -hex 32 > secrets/web_password.tmp
    mv secrets/web_password.tmp secrets/web_password
fi
if [ ! -e secrets/llm_api_key ]; then
    : > secrets/llm_api_key
fi
chmod 600 .env llm.env secrets/web_password secrets/llm_api_key
