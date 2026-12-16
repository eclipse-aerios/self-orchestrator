# Copyright (c) 2024 Contributors to the Eclipse Foundation
#
# See the NOTICE file(s) distributed with this work for additional
# information regarding copyright ownership.
#
# This program and the accompanying materials are made available under
# the terms of the Apache License, Version 2.0, which is available at
# https://www.apache.org/licenses/LICENSE-2.0
#
# SPDX-License-Identifier: Apache-2.0

FROM node:22.12.0-bookworm-slim
WORKDIR /self-orchestrator
COPY package.json ./
COPY script.js ./
RUN mkdir facts rules
RUN npm install
EXPOSE 8001
ENTRYPOINT [ "node", "script.js" ]
