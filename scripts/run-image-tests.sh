# Copyright 2025-2026 Docker, Inc.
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

# Runs the unit test binaries packaged in the test image.
set -u
dir="${TESTS_DIR:-/tests}"
status=0
for t in "$dir"/*.test; do
  name=$(basename "$t" .test)
  if "$t" -test.count=1 > /tmp/test-output.txt 2>&1; then
    echo "ok    $name"
  else
    echo "FAIL  $name"; cat /tmp/test-output.txt; status=1
  fi
done
exit $status
