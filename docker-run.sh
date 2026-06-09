#!/bin/bash

cd /code

exec gunicorn -k uvicorn.workers.UvicornWorker \
  -b 0.0.0.0:${PORT:-8002} \
  src.main:app