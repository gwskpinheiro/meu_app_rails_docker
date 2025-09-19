FROM ruby:3.2

# Instalar dependências
RUN apt-get update -qq && apt-get install -y \
    nodejs \
    npm \
    postgresql-client \
 && npm install -g yarn \
 && rm -rf /var/lib/apt/lists/*

# Criar diretório da aplicação
WORKDIR /meu_app

# Copiar Gemfile e Gemfile.lock primeiro (para cache das gems)
COPY ./meu_app/Gemfile* /meu_app/

# Instalar gems
RUN bundle install

# Copiar o restante do código
COPY ./meu_app /meu_app
