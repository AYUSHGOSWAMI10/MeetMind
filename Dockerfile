FROM node:22

RUN apt-get update && apt-get install -y python3 python3-pip && rm -rf /var/lib/apt/lists/*

RUN pip3 install --break-system-packages jupyterlab jupyter-server-proxy

WORKDIR /app

COPY --chown=1000:1000 client/package*.json ./client/
RUN cd client && npm install

COPY --chown=1000:1000 . .

RUN chown -R 1000:1000 /app

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--ServerApp.allow_origin=*", "--ServerApp.root_dir=/app"]
