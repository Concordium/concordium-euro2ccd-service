# Unreleased changes

# 0.8.4

- Read the initial update sequence number at the last finalized block, so the service starts behind a load balancer with several nodes.
- Publish a Docker image on release.

# 0.8.3

- Confirm a sent update by its sequence number at the last finalized block, instead of by its transaction status.

# 0.8.2

- Connect with TLS to node endpoints that use the `https` scheme.

# 0.8.1

- Updated the `concordium-rust-sdk` dependency and adjust project to be forward-compatible.
- Bug fix for providing a populated user agent header for coin gecko.

# 0.8.0

- Updated the Concordium Rust SDK.
- Updated the MSRV to 1.85, as required by the updated Rust SDK.
- Log the version on startup.

# 0.7.1

- Lowered severity of failure upon being unable to reach the source backend

# 0.7.0

- Updated the Concordium Rust SDK to support the changes introduced in protocol 8.
- Updated the MSRV to 1.73, as required by the updated Rust SDK.

# 0.6.1

- Fix coin market cap response, by using slug instead of symbol to avoid mutiple answers.

# 0.6.0

- Set minimum supported Rust version to 1.65.
- Support for protocol 6. This version of the service now requires node version 6.

# 0.5.1

- Make the service more robust against database connection reset.

# 0.5.0
 - Support for protocol 5.
 - The service now uses V2 GRPC node API.

# 0.4.1
 - Bump the SDK to fix a JSON parsing error that would sometimes lead to block
   summary parsing errors.

# 0.4.0

 - Compatibility with node version 4.

# 0.3.2

## Fixed
 - show updated rates in prometheus again (after first update)
 - error when getting blockSummary to a delegation node

# 0.3.1

## Fixed
 - Fix assumption that coinMarketCap response's status always has a error_message field

# 0.3.0

## Added

 - Allow multiple sources, update is the median of the medians of each sources history

# 0.2.2

## Fixed
-   Rejects negative readings from exchanges
