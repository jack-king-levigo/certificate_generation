<!--
The script `readme.sh` in the project's root generates this document from the
project's sources.  In order to change this document, edit the sources and call
`readme.sh`
-->

This project contains shell scripts I am using to construct keys and (chains
of) certificates for trying to sign OCI images with `cosign`.

`create_ecdsa_private_key`
==========================

Usage
-----

    create_ecdsa_private_key [«size»]

Try to quietly create an ECDSA private key with field size `«size»` (default:
521), and write it in PEM format to the standard output.  The valid field
sizes are 192, 224, 256, 384 and 521.

    create_ecdsa_private_key … -? …

Write a help message to the standard output.

Notes
-----

The key has

*   a NIST prime-curve elliptic function with field size `«size»` (default: 521),

*   no encryption, and

*   no password.

The valid field sizes are 192, 224, 256, 384 and 521.

`cosign` version 2.5.0 cannot import these keys.

`cosign` version 3.0.3 can import these keys, but only with the field sizes
256, 384 and 521.

`create_ed25519_private_key`
============================

Usage
-----

    create_ed25519_private_key

Try to quietly create an ED25519 private key, and write it in PEM format to the
standard output.

    create_ed25519_private_key … -? …

Write a help message to the standard output.

Notes
-----

The key has

*   no encryption, and

*   no password.

`cosign` version 2.5.0 can import these keys.

`cosign` version 3.0.3 can import these keys.

`create_rsa_pkcs1_private_key`
==============================

Usage
-----

    create_rsa_pkcs1_private_key [«bits»]

Try to quietly create an RSA private key in PKCS#1 format with `«bits»`
(default: 4096) bits, and write it in PEM format to the standard output.

    create_rsa_pkcs1_private_key … -? …

Write a help message to the standard output.

Notes
-----

The key has

*   PKCS#1 format with `«bits»` (default: 4096) bits,

*   2 primes,

*   public exponent 65537,

*   no encryption, and

*   no password.

TODO: Test which RSA PKCS#1 keys `cosign` can import.

`create_rsa_pkcs8_private_key`
==============================

Usage
-----

    create_rsa_pkcs8_private_key [«bits»]

Try to quietly create an RSA private key in PKCS#8 format with `«bits»`
(default: 4096) bits, and write it in PEM format to the standard output.

    create_rsa_pkcs8_private_key … -? …

Write a help message to the standard output.

Notes
-----

The key has

*   PKCS#8 format with `«bits»` (default: 4096) bits,

*   2 primes,

*   public exponent 65537,

*   no encryption, and

*   no password.

`cosign` version 2.5.0 cannot import these keys.

`cosign` version 3.0.3 can import these keys, but only with
2048 or more bits.

`create_certificate_for_key`
============================

Usage
-----

    create_certificate_for_key [-s «type»:«value»] [-x «days»] «key» «length»

Try to quietly create a *root* self-signed certificate for the key at the path
`«key»`, and write it in PEM format to the standard output.  The certificate
certifies the private key to sign keys and certificate revocation lists, and
has a path length of `«length»`.

    create_certificate_for_key [-s «type»:«value»] [-x «days»] «key» «length» «ca_key» «ca_cert»

Try to quietly create an *intermediate* certificate issued by the CA key and
certificate at the respective paths `«ca_key»` and `«ca_cert»` for the key
at the path `«key»`, and write it in PEM format to the standard output.  The
certificate certifies the private key to sign keys and certificate revocation
lists, and has a path length of `«length»`.

    create_certificate_for_key [-s «type»:«value»] [-x «days»] «key» «ca_key» «ca_cert»

Try to quietly create a *leaf* (or *end-entity*) certificate issued by the CA
key and certificate at the respective paths `«ca_key»` and `«ca_cert»` for
the key at the path `«key»`, and write it in PEM format to the standard
output.  The certificate certifies the private key to make digital signatures,
and the public key to sign code.

    create_certificate_for_key … -? …

Write a help message to the standard output.

Options
-------

*   `-s «type»:«value»`

    Give the certificate the x509v3 "Subject Alternative Name" extension
    `«type»:«value»`.  Call `create_certificate_for_key -?` for details.

    `create_certificate_for_key` accepts at most one Subject Alternative Name.

*   `-x «days»`

    Expire the certificate `«days»` (default: 30) days after the day of
    creation.

Notes
-----

The certificate has

*   the x509v3 "Subject Key Identifier" extension `hash`.

If the certificate is a root or intermediate certificate then the certificate
has

*   the x509v3 "Basic Constraints" extension `critical, CA:true,
    pathlen:«length»`, and

*   the x509v3 "Key Usage" extension `critical, keyCertSign, cRLSign`.

If the certificate is a leaf certificate then the certificate has

*   the x509v3 "Basic Constraints" extension `critical, CA:false`,

*   the x509v3 "Key Usage" extension `critical, digitalSignature`, and

*   the x509v3 "Extended Key Usage" extension `critical, codeSigning`.

If the option `-s «type»:«value»` is used then the certificate has

*   the x509v3 "Subject Alternative Name" extension `«type»:«value»`.

The valid types for the type-value pair `«type»:«value»` are
`dirName`, `DNS`, `email`, `IP`, `otherName`, `RID` and `URI`.

The OpenSSL document [Subject Alternative Name][SAN] details the Subject
Alternative Name types and their values.

References
----------

*   [SAN]: https://docs.openssl.org/master/man5/x509v3_config/#subject-alternative-name
    [OpenSSL Documentation • `x509v3_config` • Subject Alternative Name][SAN]

Warning
=======

The script `readme.sh` in the project's root generates this document from the
project's sources.  In order to change this document, edit the sources and call
`readme.sh`
