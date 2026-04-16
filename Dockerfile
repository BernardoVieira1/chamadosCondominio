FROM ruby:3.4.3-slim

RUN apt-get update -qq && \
    apt-get install -y \
    build-essential \
    libpq-dev \
    nodejs \
    libyaml-dev \
    pkg-config \
    curl

WORKDIR /app

# Install application gems
COPY Gemfile Gemfile.lock ./

RUN bundle install

# Copy application code
COPY . .

# Start the server
EXPOSE 3000
CMD ["bash", "-c", "bundle exec rails server -b 0.0.0.0"]