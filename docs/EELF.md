# EMCU executable format (EELF) — v2

[← Back to documentation](../README.md#documentation)

EELF is a custom binary image format, not the standard ELF object/executable format. It specifies where the loader copies two contiguous payloads into the machine's byte-addressed memory.

## File layout

| Offset | Size | Field |
|---:|---:|---|
| 0 | 4 | elf_size: total TEXT + DATA payload length |
| 4 | 4 | data_size: DATA length |
| 8 | 4 | text_base: absolute TEXT load address |
| 12 | 4 | data_base: absolute DATA load address |
| 16 | elf_size − data_size | TEXT bytes |
| 16 + elf_size − data_size | data_size | DATA bytes |

All header fields are unsigned little-endian 32-bit integers. The header is 16 bytes, not included in elf_size. The file length is 16 + elf_size. There is no magic, version field, entry point, relocation table, checksum, stack-size field or padding in this format.

The host descriptor `emem_elf_hdr_t` additionally contains pointers `text` and `data`. These pointers are not serialized and must be populated by the host loader. Never interpret payload bytes as host pointers.

## Loading

Decode the header; derive text_size; copy TEXT to text_base and DATA to data_base. A zero-length segment may be omitted. For a robust loader, validate file length, size arithmetic, address ranges, segment overlap and full mapped-region containment before copying. These are recommended validation requirements, not a claim that the current core implements all checks.

The available `mem_program()` snapshot checks aggregate payload size and missing nonempty segment pointers. Its declared return codes are 0 (success), 1 (ELF size), 2 (missing TEXT), and 4 (missing DATA), combinable as flags.

Loading does not establish an entry point or initialize the stack. The initialized CPU starts at address zero. A data-only firmware image can be loaded independently of the application.

## Example

A data-only 2,375-byte font image at ROM base has the following 16-byte header:

```text
47 09 00 00  47 09 00 00  00 00 00 00  00 00 10 00
```

It is followed immediately by 2,375 bytes of font data. The example uses zero for the unused text_base field.
