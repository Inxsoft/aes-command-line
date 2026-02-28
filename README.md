# aes-command-line

These are simple command-line scripts for file encryption/decryption.

It consists of three tiny shell scripts that call `openssl enc` using the symmetric cipher **AES-256** in **CBC mode**.

---

## Usage

### `aes-encrypt <file>`
- Encrypts file using `aes-256-cbc` with salt.
- Writes the result to `<file>.aes` in the same directory.
- Deletes the original file.

### `aes-decrypt <file>.aes`
- Decrypts a file encrypted with `aes-encrypt`.
- Writes the result to `<file>` (without the `.aes` extension) in the same directory.
- Deletes the encrypted file.

### `aes-view <file>.aes`
- Decrypts and prints the contents of an encrypted file to `stdout`.
- Does **not** delete the encrypted file.

## Security

Encrypted files contain no metadata about which key derivation settings, hash function, or number of iterations were used. You must use the same settings to decrypt as were used to encrypt—keep a record of your settings alongside your encrypted files.

## Installation

### Run `sh install.sh`
- Copies scripts as `aes-encrypt`, `aes-decrypt`, and `aes-view` to `/usr/local/bin`.
- Use the `DESTDIR` environment variable for other locations.
- To install to your home directory bin, use:

```bash
DESTDIR=~ sh install.sh
```

## Requirements

* Uses **OpenSSL**; security is dependent on `aes-256-cbc`.
* Tested with **OpenSSL 3.0.13** (30 Jan 2024).

## Contact

[product-aescmd@inxsoft.net](mailto:product-aescmd@inxsoft.net)

## Special Mentions

* Based on [AndrianBdn/aes-command-line](https://github.com/AndrianBdn/aes-command-line/) (archived) by Andrian Budantsov.
* Sponsored by [INXSOFT](https://www.inxsoft.net/).


