# itu-t-e-164

An independent implementation of ITU T E 164. Not affiliated with, endorsed by or certified by the ITU.

Use this package when you need an international telephone number as a value: an E.164 country code and a national significant number, at most 15 digits in all.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

Only this package's own tests cover it: no public test program and no public test data does.

## Install

- `.package(url: "https://github.com/rule-codes/itu-t-e-164", branch: "main")`
- `.product(name: "ITU T E 164", package: "itu-t-e-164")`

## Products

- `ITU T E 164` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### ITU_T_E_164

- `ITU.T.E.164` (enum)
- `ITU.T.E.164.Country` (enum)
- `ITU.T.E.164.Country.Code` (struct)
- `ITU.T.E.164.Number` (struct)
- `ITU.T.E.164.Number.Error` (enum)
