# Security policy

## Supported version

MoYu is currently an early-alpha project. Security fixes are made on the latest `main` branch; older commits are not maintained as supported releases.

## Reporting a vulnerability

Please do not publish exploit details, credentials, private prototype data, or other sensitive material in a public issue. Use GitHub's private vulnerability-reporting flow for this repository when it is available. If that option is unavailable, open a minimal issue asking the maintainer for a private contact channel without including sensitive details.

Include the affected commit or version, reproduction conditions, likely impact, and any suggested mitigation. You should receive an acknowledgement within seven days, although this is a volunteer-maintained project and response times can vary.

## Data and trust boundary

MoYu stores prototype documents locally and does not require an OpenAI or other cloud API key. Imported JSON is untrusted input and should never be used to carry executable code or secrets. Contributions that add networking, remote content, plugins, or executable automation must document the new trust boundary and include a failure-safe path.
