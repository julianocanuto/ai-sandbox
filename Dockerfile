FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

# Install system dependencies including Node.js
RUN apt-get update && \
    apt-get install -y \
    python3 \
    python3-pip \
    curl \
    git \
    build-essential \
    npm \
    nodejs \
    && rm -rf /var/lib/apt/lists/*

# Install Claude Code globally via npm
RUN npm install -g @anthropic-ai/claude-code

# Create the cyberdeck working directory
WORKDIR /opt/cyberdeck

CMD ["/bin/bash"]
