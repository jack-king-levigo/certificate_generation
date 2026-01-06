<!--
The script `readme.sh` in the project's root generates this document from the
project's sources.  In order to change this document, edit the sources and call
`readme.sh`
-->

Introduction
============

The documentation for [`cosign`][CSO] claims that one [can sign a container
and attach an existing certificate and certificate chain to an image][CSS].
This project contains shell scripts I use to create keys and certificates in
order to explore and evaluate this claim.

References
----------

*   [CSO]: https://docs.sigstore.dev/cosign/signing/overview/
    [Sigstore • Cosign • Signing • Overview][CSO]

*   [CSS]: https://docs.sigstore.dev/cosign/signing/signing_with_containers/#sign-and-attach-a-certificate-and-certificate-chain
    [Sigstore • Cosign • Signing • Sign and attach a certificate and
    certificate chain][CSS]

`create_ecdsa_key_pair`
=======================

Usage
-----

The command

    create_ecdsa_key_pair [«size»]

tries to quietly write an ECDSA key pair in PEM format to the standard output.
The key pair has

*   a NIST prime-curve elliptic function with field size `«size»` (default:
    521),

*   no encryption, and

*   no password.

The valid field sizes are 192, 224, 256, 384 and 521.

-------------------------------------------------------------------------------

The command

    create_ecdsa_key_pair … -? …

writes a help message to the standard output.

Notes
-----

`cosign` version 2.5.0 cannot import these keys.

`cosign` version 3.0.3 can only import these keys with the field sizes
256, 384 and 521.

`create_ed25519_key_pair`
=========================

Usage
-----

The command

    create_ed25519_key_pair

tries to quietly write an ED25519 key pair in PEM format to the standard
output.  The key pair has

*   no encryption, and

*   no password.

-------------------------------------------------------------------------------

The command

    create_ed25519_key_pair … -? …

writes a help message to the standard output.

Notes
-----

`cosign` version 2.5.0 can import these keys.

`cosign` version 3.0.3 can import these keys.

`create_rsa_pkcs1_key_pair`
===========================

Usage
-----

The command

    create_rsa_pkcs1_key_pair [«bits»]

tries to quietly write an RSA PKCS#1 key pair in PEM format to the standard
output.  The key pair has

*   `«bits»` (default: 4096) bits,

*   2 primes,

*   public exponent 65537,

*   no encryption, and

*   no password.

-------------------------------------------------------------------------------

The command

    create_rsa_pkcs1_key_pair … -? …

writes a help message to the standard output.

Notes
-----

`cosign` version 2.5.0 cannot import these keys.

`cosign` version 3.0.3 can only import these keys with 2048
or more bits.

`create_rsa_pkcs8_key_pair`
===========================

Usage
-----

The command

    create_rsa_pkcs8_key_pair [«bits»]

tries to quietly write an RSA PKCS#8 key pair in PEM format to the standard
output.  The key pair has

*   `«bits»` (default: 4096) bits,

*   2 primes,

*   public exponent 65537,

*   no encryption, and

*   no password.

-------------------------------------------------------------------------------

The command

    create_rsa_pkcs8_key_pair … -? …

writes a help message to the standard output.

Notes
-----

`cosign` version 2.5.0 cannot import these keys.

`cosign` version 3.0.3 can only import these keys with 2048
or more bits.

`create_certificate_for_key_pair`
=================================

Usage
-----

    create_certificate_for_key_pair [-s «type»:«value»] [-x «days»] «key» «length»

Try to quietly create a *root* certificate for the key pair at the path
`«key»`, and write it in PEM format to the standard output.  The certificate
certifies the private key of the pair to sign keys and certificate revocation
lists, and has a path length of `«length»`.

    create_certificate_for_key_pair [-s «type»:«value»] [-x «days»] «key» «length» «ca_key» «ca_cert»

Try to quietly create an *intermediate* certificate for the key pair at the
path `«key»` issued by the certificate authority with the key pair and
certificate at the respective paths `«ca_key»` and `«ca_cert»`, and write
it in PEM format to the standard output.  The certificate certifies the private
key of the pair to sign keys and certificate revocation lists, and has a path
length of `«length»`.

    create_certificate_for_key_pair [-s «type»:«value»] [-x «days»] «key» «ca_key» «ca_cert»

Try to quietly create a *leaf* (or *end-entity*) certificate for the key pair
at the path `«path»` issued by the certificate authority with the key pair
and certificate at the respective paths `«ca_key»` and `«ca_cert»`, and
write it in PEM format to the standard output.  The certificate certifies the
private key of the pair to make digital signatures, and the public key of the
pair to sign code.

    create_certificate_for_key_pair … -? …

Write a help message to the standard output.

Options
-------

*   `-s «type»:«value»`

    Give the certificate the x509v3 "Subject Alternative Name" extension
    `«type»:«value»`.  Call `create_certificate_for_key_pair -?` for details.

    `create_certificate_for_key_pair` accepts at most one Subject Alternative Name.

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

*   the x509v3 "Subject Alternative Name" extension `«type»:«value»`,

where the valid types for the type-value pair `«type»:«value»` are

*   `dirName`, `DNS`, `email`, `IP`, `otherName`, `RID` and `URI`.

See the OpenSSL document [Subject Alternative Name][SAN] for details.

References
----------

*   [SAN]: https://docs.openssl.org/master/man5/x509v3_config/#subject-alternative-name
    [OpenSSL Documentation • `x509v3_config` • Subject Alternative Name][SAN]

Warning
=======

The script `readme.sh` in the project's root generates this document from the
project's sources.  In order to change this document, edit the sources and call
`readme.sh`
