#!/usr/bin/env bash

# Copyright 2020 The Kubernetes Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

set -o errexit
set -o nounset
set -o pipefail

if [ -f .skip-upload ]; then
  echo "Published index.html is up-to-date, skipping upload"
  exit 0
fi

make update-index

# https://www.fastly.com/documentation/guides/full-site-delivery/purging/working-with-surrogate-keys/
gcloud storage cp dist/* gs://${BUCKET_NAME}/ --recursive \
  --custom-metadata="Surrogate-Key=downloadkubernetes,Surrogate-Control=max-age=86400"
