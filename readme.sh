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
\`${SELF}\`
───────────────────────────────────────────────────────────────────────────────
	);

	# Write text to the README file.

	_echo_stdin > "${README}" <<\
───────────────────────────────────────────────────────────────────────────────
<!--
${WARNING}
-->

This project contains shell scripts I am using to construct keys and (chains
of) certificates for trying to sign OCI images with \`cosign\`.

\`create_ecdsa_private_key\`
==========================

$(./create_ecdsa_private_key -?)

\`create_ed25519_private_key\`
============================

$(./create_ed25519_private_key -?)

\`create_rsa_pkcs1_private_key\`
==============================

$(./create_rsa_pkcs1_private_key -?)

\`create_rsa_pkcs8_private_key\`
==============================

$(./create_rsa_pkcs8_private_key -?)

\`create_certificate_for_key\`
============================

$(./create_certificate_for_key -?)

Warning
=======

${WARNING}
───────────────────────────────────────────────────────────────────────────────

	return 0;
}

_main "${@}";
