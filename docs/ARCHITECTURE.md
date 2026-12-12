# Integration pipeline

The fixture returns deterministic synthetic block observations with explicit chain ID and parent hashes. The actual API imports the pinned SDK and Core. The actual Go Archive stores the capsule. The actual worker advances and persists a checkpoint via injected callback. The harness verifies authentication failure for writes, capsule digest, archive round trip and bounded worker progress. It is not a real blockchain proof test.
