FROM ghcr.io/scaryrawr/fedora-base:45

RUN dnf install -y gcc gcc-c++ make patch autoconf bison perl-core \
    openssl-devel libyaml-devel libffi-devel readline-devel zlib-devel gdbm-devel \
    && dnf clean all

ARG RUBY_BUILD_VERSION=v20261209
COPY .ruby-version Gemfile.lock /tmp/ruby-toolchain/
RUN git clone --depth 1 --branch "${RUBY_BUILD_VERSION}" \
        https://github.com/rbenv/ruby-build.git /tmp/ruby-build \
    && RUBY_CONFIGURE_OPTS="--disable-install-doc" \
        /tmp/ruby-build/bin/ruby-build "$(cat /tmp/ruby-toolchain/.ruby-version)" /opt/ruby \
    && /opt/ruby/bin/gem install bundler --no-document \
        --version "$(awk '/BUNDLED WITH/ { getline; print $1 }' /tmp/ruby-toolchain/Gemfile.lock)" \
    && rm -rf /tmp/ruby-build /tmp/ruby-toolchain

ENV PATH="/opt/ruby/bin:${PATH}"
