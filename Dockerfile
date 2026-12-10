FROM node:22

RUN apt-get update && apt-get install -y python3 python3-pip && rm -rf /var/lib/apt/lists/*

RUN pip3 install --break-system-packages jupyterlab

WORKDIR /app

COPY client/package*.json ./client/
RUN cd client && npm install

COPY . .

EXPOSE 8888

CMD ["jupyter", "lab", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--ServerApp.allow_origin=*", "--ServerApp.root_dir=/app"]
