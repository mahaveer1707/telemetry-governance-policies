package envoy.authz

import input.attributes.request.http as http_request

default allow := false

allow if {
    http_request.method == "POST"
    http_request.path == "/v1/logs"
    http_request.headers["x-telemetry-producer"] == "payment-simulator"
}

allow if {
    http_request.method == "POST"
    http_request.path == "/v1/metrics"
    http_request.headers["x-telemetry-producer"] == "payment-simulator"
}


allow if {
    http_request.method == "POST"
    http_request.path == "/v1/traces"
    http_request.headers["x-telemetry-producer"] == "payment-simulator"
}
