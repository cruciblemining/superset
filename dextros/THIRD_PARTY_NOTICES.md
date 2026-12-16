<!--
Licensed to the Apache Software Foundation (ASF) under one
or more contributor license agreements.  See the NOTICE file
distributed with this work for additional information
regarding copyright ownership.  The ASF licenses this file
to you under the Apache License, Version 2.0 (the
"License"); you may not use this file except in compliance
with the License.  You may obtain a copy of the License at

  http://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing,
software distributed under the License is distributed on an
"AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
KIND, either express or implied.  See the License for the
specific language governing permissions and limitations
under the License.
-->

# Third-party notices: dextrOS Superset image

The `dextros` stage adds one Python package to the upstream lean image. It
contains the LGPL components below, all unmodified and dynamically linked.
Licence texts are in this image under `/usr/share/common-licenses/`.

## psycopg2-binary 2.9.13

- **What it is:** the PostgreSQL driver, installed in `/app/.venv`.
- **Licence:** GNU Lesser General Public License, version 3 or later, with an
  exception for linking OpenSSL. The project's own notice is in the package's
  `dist-info/licenses/LICENSE`. Full texts: `LGPL-3` and `GPL-3`.
- **Source:** <https://github.com/psycopg/psycopg2/tree/2.9.13>, source
  distribution at
  <https://files.pythonhosted.org/packages/ed/76/7b4383014be0fcc6c1c0e24292845a14e1672cf17fca62ca0a2bd5f4563d/psycopg2_binary-2.9.13.tar.gz>.
- **Replacing it:** install another build into the virtual environment with
  `uv pip install --python /app/.venv`.

## Libraries bundled in the psycopg2-binary wheel

The x86_64 wheel carries these in `psycopg2_binary.libs/`. A compatible build
at the same path replaces each one.

- **libkeyutils 1.5.8:** LGPL, version 2 or later. Full text: `LGPL-2`. Source:
  <https://vault.centos.org/7.9.2009/os/Source/SPackages/keyutils-1.5.8-3.el7.src.rpm>.
- **libxcrypt (`libcrypt-*.so.1`):** LGPL, version 2.1 or later. Full text:
  `LGPL-2.1`. Source: <https://github.com/besser82/libxcrypt/releases>.
