#!/bin/sh -eu

_echo_stdin(){
	local _line;

	while IFS='' read -r _line;
	do
		echo "${_line}";
	done;

	return 0;
}

_main(){

	# Set the global constants.

	local SELF="${0##*/}";
	local ROOT="${0%/*}";
	local README="${ROOT}/README.md";
	local WARNING=$(
		_echo_stdin << \
───────────────────────────────────────────────────────────────────────────────
The script \`${SELF}\` in the project's root generates this document from the
project's sources.  In order to change this document, edit the sources and call
\`${SELF}\`.
───────────────────────────────────────────────────────────────────────────────
	);

	# Write text to the README file.

	_echo_stdin > "${README}" <<\
───────────────────────────────────────────────────────────────────────────────
<!--
${WARNING}
-->

Introduction
============

The documentation for [\`cosign\`][CSO] claims that one [can sign a container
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

The \`create_ecdsa_key_pair\` Script
==================================

$(./create_ecdsa_key_pair -?)

The \`create_ed25519_key_pair\` Script
====================================

$(./create_ed25519_key_pair -?)

The \`create_rsa_pkcs1_key_pair\` Script
======================================

$(./create_rsa_pkcs1_key_pair -?)

The \`create_rsa_pkcs8_key_pair\` Script
======================================

$(./create_rsa_pkcs8_key_pair -?)

The \`create_certificate_for_key_pair\` Script
============================================

$(./create_certificate_for_key_pair -?)

Warning
=======

${WARNING}
───────────────────────────────────────────────────────────────────────────────

	return 0;
}

_main "${@}";
