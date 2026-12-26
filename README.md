### Disclaimer

This is my personal repository and is provided for my own experiments and learning purposes.  
The code is provided **as-is**, without any warranty or guarantee of correctness or fitness for any purpose.  
You should not rely on this code or Docker image in production or for any critical use.

### Changes in this fork of [bluesky-social/pds](https://github.com/bluesky-social/pds)
- Regularly updated PDS and dependencies.
- [Datadog Supply Chain Firewall (SCFW)](https://github.com/DataDog/supply-chain-firewall) in local proxy mode to check package downloads during the build and fail on blocked installations. No Datadog account or API key is required. SCFW and its Alpine compatibility library (`gcompat`) are only installed in the build stage.
- [goat](https://github.com/bluesky-social/goat) is used on the host instead of being bundled in the container.
- Various other small changes.
