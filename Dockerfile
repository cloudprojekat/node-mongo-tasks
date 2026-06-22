# FAZA 1: Build faza (koristi težu sliku sa svim alatima)
FROM node:18 AS builder
WORKDIR /app

# Kopiramo package fajlove i instaliramo sve zavisnosti
COPY package*.json ./
RUN npm install

# Kopiramo ostatak izvornog koda aplikacije
COPY . .

# FAZA 2: Optimizovana produkciona slika (koristi laku Alpine verziju)
FROM node:18-alpine
WORKDIR /app

# Kopiramo package fajlove i instaliramo SAMO produkcione zavisnosti (bez alata za testiranje)
COPY package*.json ./
RUN npm install --only=production

# Kopiramo gotovu aplikaciju iz prve faze
COPY --from=builder /app .

# Izlažemo port 4000 (prema podešavanjima tvoje aplikacije)
EXPOSE 4000

# Komanda za pokretanje servera
CMD ["npm", "start"]