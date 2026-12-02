// Copyright 2025 International Digital Economy Academy
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

///|
test "inflate_zlib decodes a standard stream" {
  let compressed = b"\x78\x9c\x63\x64\x62\x66\x61\x65\x63\xe7\xe0\xe4\x02\x00\x00\xe6\x00\x38"
  let output = @scale.inflate_zlib(compressed)
  assert_eq(
    Bytes::from_array(output[:]),
    b"\x01\x02\x03\x04\x05\x06\x07\x08\x09\x0a",
  )
}

///|
test "inflate_zlib rejects an invalid Adler-32 trailer" {
  // The same payload with the last checksum byte altered.
  let compressed = b"\x78\x9c\x63\x64\x62\x66\x61\x65\x63\xe7\xe0\xe4\x02\x00\x00\xe6\x00\x39"
  let output = Some(@scale.inflate_zlib(compressed)) catch { _ => None }
  assert_true(output is None)
}
