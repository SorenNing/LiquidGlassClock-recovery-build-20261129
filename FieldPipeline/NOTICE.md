FieldPipeline incorporates adapted C implementations from the user-owned
liquidclock-renderer-reference-011 repository, specifically its clock SDF,
field publisher, stable reader, and R16 codec sources.

The reference repository carries LICENSE-upstream-cc-by-nc-4.0.txt (CC BY-NC
4.0) and NOTICES-upstream.md. This adaptation preserves the protocol intent,
adds the LGC-prefixed protocol header, and exposes a read-only observation API.
No producer-side acknowledgement writer is included; acknowledgement remains
owned by the actual consumer.
