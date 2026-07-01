# Unit Tests for tf-atom-apigateway-resource-aws
#
# These tests use a mock AWS provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
#
# NOTE: computed attributes (aws_api_gateway_resource.id / .path) are UNKNOWN
# under a mock provider, so assertions target plan-known values only:
# the tf-label id, the resource count, input pass-throughs, and the enabled flag.

mock_provider "aws" {}

variables {
  # tf-label identity
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module required inputs
  rest_api_id = "abc123def4"
  parent_id   = "xyz789ghi0"
  path_part   = "users"
}

# ---------------------------------------------------------------------------
# Test: module creates the resource when enabled
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true when the module is enabled"
  }

  assert {
    condition     = length(aws_api_gateway_resource.this) == 1
    error_message = "exactly one aws_api_gateway_resource should be planned when enabled"
  }

  assert {
    condition     = aws_api_gateway_resource.this[0].path_part == "users"
    error_message = "path_part should pass through to the resource unchanged"
  }

  assert {
    condition     = aws_api_gateway_resource.this[0].rest_api_id == "abc123def4"
    error_message = "rest_api_id should pass through to the resource unchanged"
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when the module is disabled"
  }

  assert {
    condition     = length(aws_api_gateway_resource.this) == 0
    error_message = "no aws_api_gateway_resource should be planned when disabled"
  }

  assert {
    condition     = output.id == null
    error_message = "id output should be null when the module is disabled"
  }
}
