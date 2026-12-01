# itu-t-e-164

Use this package when you need an international telephone number as a value: an E.164 country code and a national significant number, at most 15 digits in all. Read a written number with `ITU.T.E.`164`.Number(_:)`, which refuses malformed text with an `ITU.T.E.`164`.Number.Error`, and write the plain international form with `description`, as in `+31201234567`. The package does not check a national significant number against its country's numbering plan. `tel:` URIs (RFC 3966) build on this package in their own.

## Laws

- A written number holds ASCII digits, at most one `+` before the first digit, and the separators space, `.`, `-`, `(` and `)`. Any other character, a letter included, is refused as `character`; a second or late `+` as `plusSign`; text without digits as `empty`.
- A `(0)` after the first digit is a trunk prefix written for national callers and is left out: `+31 (0)20 123 4567` is `+31201234567`.
- The digits start with the country code, with or without the `+`. Country codes are prefix-free, so the digits alone say where it ends. Digits that do not start with an assigned country code are refused as `countryCode`; so are a national number such as `020 1234567` and an international prefix such as `0031`, as no country code starts with 0.
- `ITU.T.E.`164`.Country.Code` exists only for the codes in ITU's List of ITU-T Recommendation E.164 assigned country codes (Annex to Operational Bulletin No. 1114, 2016), the shared codes of global services, networks and trials such as 800, 882 and 991 included. Codes the list marks spare or reserved, such as 259 and 379, give nil. One exception: 970, which the list reserves for the Palestinian Authority, is accepted, because numbers starting +970 are in use.
- More than 15 digits are refused as `length` with the count. A country code with no digits after it is refused as `nationalSignificantNumber`.
- `description` reads back to the same number.
