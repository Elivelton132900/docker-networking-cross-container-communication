FROM node

WORKDIR /app

COPY package.json .

RUN npm install

COPY . .

CMD ["node", "app.js"]

# Requests de container para API's externas funcionam

# Requests de container para a máquina local, servidor local -> host.docker.internal

# Comunicação de container para container -> Ex: MongoDB: Criar container baseado em imagem do mongoDB, 
# utilizar 'docker container inspect nome-container', utilizar o IPADRESS. NÃO É O IDEAL. Trabalho muito manual.
# Mais sofisticado: Network. Como criar: docker network create nome-network
# Exemplo de como utilizar após a criação do network: docker run -d --name mongodb --network nome-network mongo
# Exemplo de uso: mongoose.connect('mongodb://nome-container:porta')
# para colocar outro container no mesmo network: docker run --name favorites --network nome-network -d --rm -p 3000:3000 favorites-node
# ambos os containers devem fazer parte do mesmo network para poderem conversar entre si