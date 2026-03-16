The following table lists the RFCs, drafts and standards related to IKE
and IPsec. An overview of IKE and IPsec related RFC's is available in
[RFC 6071](https://datatracker.ietf.org/doc/html/rfc6071).

Implementation status can be: implemented (yes, vX.X), planned (p), not
implemented (-), will not be implemented (X) and work in progress (wip)

All the standards, including drafts can be found at [IP Security
Maintenance and
Extensions](https://datatracker.ietf.org/wg/ipsecme/documents/)

## [IKEv2 RFC 7296](https://datatracker.ietf.org/doc/html/rfc7296)

<table>
<thead>
<tr class="header">
<th style="text-align:left;"><p>Standard</p></th>
<th style="text-align:left;"><p>Description</p></th>
<th style="text-align:left;"><p>Status</p></th>
<th style="text-align:left;"><p>Comments</p></th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc9478">RFC
9478</a></p></td>
<td><p>Labeled IPsec Traffic Selector support for IKEv2</p></td>
<td><p>v4.4</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc9464">RFC
9464</a></p></td>
<td><p>Configuration for Encrypted DNS</p></td>
<td></td>
<td></td>
</tr>

<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc9370">RFC
9370</a></p></td>
<td><p>Intermediate Exchange in the IKEv2 Protocol</p></td>
<td>v5.3<br>Lacks IKE_FOLLOW_UP</td>
<td><p>aka IKE_INTERMEDIATE + IKE_FOLLOWUP_KE</p></td>
</tr>

<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc9347">RFC
9347</a></p></td>
<td><p>Aggregation and Fragmentation Mode for Encapsulating Security
Payload (ESP) and Its Use for IP Traffic Flow Security (IP-TFS)</p></td>
<td><p>p</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc9242">RFC
9242</a></p></td>
<td><p>Intermediate Exchange in the IKEv2 Protocol</p></td>
<td><p>v</p></td>
<td><p>aka IKE_INTERMEDIATE</p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc8784/">RFC
8784</a></p></td>
<td><p>Postquantum Preshared Keys for IKEv2</p></td>
<td><p>v3.25</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc8420">RFC
8420</a></p></td>
<td><p>Using the Edwards-Curve Digital Signature Algorithm (EdDSA) in
the Internet Key Exchange Protocol Version 2 (IKEv2)</p></td>
<td><p>wip</p></td>
<td><p>Code is available in a branch, but requires NSS patches - waiting
on NSS merge before merging into libreswan</p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc8247">RFC
8247</a></p></td>
<td><p>Algorithm Implementation Requirements and Usage Guidance for the
Internet Key Exchange Protocol Version 2 (IKEv2)</p></td>
<td><p>v</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc8229">RFC
8229</a></p></td>
<td><p>TCP Encapsulation of IKE and IPsec Packets</p></td>
<td><p>v4.0</p></td>
<td><p>IKE over TCP implemented and IKE over ESP supported on Linux 5.6+
kernels. Does not currently support IKE/ESP over TLS</p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc8019">RFC
8019</a></p></td>
<td><p>Protecting Internet Key Exchange Protocol Version 2 (IKEv2)
Implementations from Distributed Denial-of-Service Attacks</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7815">RFC
7815</a></p></td>
<td><p>Minimal Internet Key Exchange Version 2 (IKEv2) Initiator
Implementation</p></td>
<td><p><strong>X</strong></p></td>
<td><p>This is a really just a subset of IKEv2 <a
href="http://datatracker.ietf.org/doc/html/rfc7296">RFC
7296</a></p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7670">RFC
7670</a></p></td>
<td><p>Generic Raw Public-Key Support for IKEv2</p></td>
<td><p>p</p></td>
<td><p>raw RSA public keys are supported using the core IKE
RFCs</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7651">RFC
7651</a></p></td>
<td><p>3GPP IP Multimedia Subsystems (IMS) Option for the Internet Key
Exchange Protocol Version 2 (IKEv2)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7634">RFC
7634</a></p></td>
<td><p>ChaCha20, Poly1305, and Their Use in the IKE Protocol and
IPsec</p></td>
<td><p>v3.26</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7619">RFC
7619</a></p></td>
<td><p>The NULL Authentication Method in the Internet Key Exchange
Protocol Version 2 (IKEv2)</p></td>
<td><p>v</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7427">RFC
7427</a></p></td>
<td><p>Signature Authentication in the Internet Key Exchange Version 2
(IKEv2)</p></td>
<td><p>v</p></td>
<td><p>a.k.a. DIGSIG<br />
Implementation supports RSS-PSS (v3.26) and ECDSA(v3.26) and RSA-v1.5
(v4.7)</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7383">RFC
7383</a></p></td>
<td><p>Internet Key Exchange Protocol Version 2 (IKEv2) Message
Fragmentation</p></td>
<td><p>v</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc7296">RFC
7296</a></p></td>
<td><p><strong>Internet Key Exchange Protocol Version 2
(IKEv2)</strong></p></td>
<td><p>v</p></td>
<td><p>Obsoletes <a
href="https://datatracker.ietf.org/doc/html/rfc5996">RFC 5996</a> and <a
href="https://datatracker.ietf.org/doc/html/rfc4718">RFC
4718</a></p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6989">RFC
6989</a></p></td>
<td><p>Additional Diffie-Hellman Tests for the Internet Key Exchange
Protocol Version 2 (IKEv2)</p></td>
<td><p>N/A</p></td>
<td><p>This work is or needs to be done inside the nss library</p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6954">RFC
6954</a></p></td>
<td><p>Using the Elliptic Curve Cryptography (ECC) Brainpool Curves for
the Internet Key Exchange Protocol Version 2 (IKEv2)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6932">RFC
6932</a></p></td>
<td><p>Brainpool Elliptic Curves for the IKE Group Description
Registry</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6867">RFC
6867</a></p></td>
<td><p>An Internet Key Exchange Protocol Version 2 (IKEv2) Extension to
Support EAP Re-authentication Protocol (ERP)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6631">RFC
6631</a></p></td>
<td><p>Password Authenticated Connection Establishment with
IKEv2</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6628">RFC
6628</a></p></td>
<td><p>Efficient Augmented Password-Only Authentication and Key Exchange
for IKEv2</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6617">RFC
6617</a></p></td>
<td><p>Secure Pre-Shared Key (PSK) Authentication for the Internet Key
Exchange Protocol (IKE)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6467">RFC
6467</a></p></td>
<td><p>Secure Password Framework for IKEv2</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6311">RFC
6311</a></p></td>
<td><p>Protocol Support for High Availability of IKEv2/IPsec</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6290">RFC
6290</a></p></td>
<td><p>A Quick Crash Detection Method for the Internet Key Exchange
Protocol (IKE)</p></td>
<td><p>p</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6027">RFC
6027</a></p></td>
<td><p>IPsec Cluster Problem Statement</p></td>
<td><p>N/A</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc6023">RFC
6023</a></p></td>
<td><p>A Childless Initiation of the Internet Key Exchange Version 2
(IKEv2) Security Association (SA)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5998">RFC
5998</a></p></td>
<td><p>An Extension for EAP-only Authentication in IKEv2</p></td>
<td><p>wip</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5930">RFC
5930</a></p></td>
<td><p>Using Advanced Encryption Standard Counter Mode (AES-CTR) with
the Internet Key Exchange version 02 (IKEv2) Protocol</p></td>
<td><p>v</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5903">RFC
5903</a></p></td>
<td><p>ECP Groups for IKE and IKEv2</p></td>
<td><p>v</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5857">RFC
5857</a></p></td>
<td><p>IKEv2 Extensions to Support Robust Header Compression over
IPsec</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5739">RFC
5739</a></p></td>
<td><p>IPv6 Configuration in Internet Key Exchange Protocol Version 2
(IKEv2)</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5723">RFC
5723</a></p></td>
<td><p>Internet Key Exchange Protocol Version 2 (IKEv2) Session
Resumption</p></td>
<td><p>wip</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5685">RFC
5685</a></p></td>
<td><p>Redirect Mechanism for IKEv2</p></td>
<td><p>v3.28</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5282">RFC
5282</a></p></td>
<td><p>Using Authenticated Encryption Algorithms with the Encrypted
Payload of the IKEv2 Protocol</p></td>
<td><p>v</p></td>
<td><p>Only AES_GCM is implemented. AES_CCM requires support in the nss
library</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc5026">RFC
5026</a></p></td>
<td><p>Mobile IPv6 Bootstrapping in Split Scenario</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4806">RFC
4806</a></p></td>
<td><p>Online Certificate Status Protocol (OCSP) Extensions to
IKEv2</p></td>
<td><p>-</p></td>
<td><p>Regular OCSP fetching outside of IKE is supported.</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4754">RFC
4754</a></p></td>
<td><p>IKE and IKEv2 Authentication Using the Elliptic Curve Digital
Signature Algorithm (ECDSA)</p></td>
<td><p>p</p></td>
<td><p>Needs to be interop tested with Microsoft, see <a
href="https://github.com/libreswan/libreswan/issues/659">https://github.com/libreswan/libreswan/issues/659</a></p></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4739">RFC
4739</a></p></td>
<td><p>Multiple Authentication Exchanges in the IKEv2 Protocol</p></td>
<td><p>p</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4621">RFC
4621</a></p></td>
<td><p>Design of the IKEv2 Mobility and Multihoming (MOBIKE)
Protocol</p></td>
<td><p>N/A</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4615">RFC
4615</a></p></td>
<td><p>The AES-Cipher-based Message Authentication Code-Pseudo-Random
Function-128 (AES-CMAC-PRF-128) Algorithm for IKE</p></td>
<td><p>p</p></td>
<td><p>CMAC is supoorted as INTEG (for ESP/IKE) but not as PRF(for IKE)
- this is pending support in the NSS library.</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4595">RFC
4595</a></p></td>
<td><p>Use of IKEv2 in the Fibre Channel Security Association Management
Protocol</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4555">RFC
4555</a></p></td>
<td><p>IKEv2 Mobility and Multihoming Protocol (MOBIKE)</p></td>
<td><p>v</p></td>
<td><p>"Additional Addresses" not supported</p></td>
</tr>
<tr class="odd">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4478">RFC
4478</a></p></td>
<td><p>Repeated Authentication in Internet Key Exchange (IKEv2)
Protocol</p></td>
<td><p>p</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a href="https://datatracker.ietf.org/doc/html/rfc4307">RFC
4307</a></p></td>
<td><p>Cryptographic Algorithms for Use in the Internet Key Exchange
Version 2 (IKEv2)</p></td>
<td><p>v</p></td>
<td><p>Obsoleted by <a
href="https://datatracker.ietf.org/doc/html/rfc8247">RFC
8247</a></p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/draft-brunner-ikev2-mediation">draft-brunner-ikev2-mediation</a></p></td>
<td><p>IKEv2 Mediation Extension</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/draft-laganier-ike-ipv6-cga">draft-laganier-ike-ipv6-cga</a></p></td>
<td><p>Using IKE with IPv6 Cryptographically Generated
Addresses</p></td>
<td><p>-</p></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/draft-ietf-ipsecme-split-dns">draft-ietf-ipsecme-split-dns</a></p></td>
<td><p>Split DNS Configuration for IKEv2</p></td>
<td><p>p</p></td>
<td><p>INTERNAL_DOMAIN implemented, INTERNAL_TA_DNSSEC not yet
implemented</p></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/draft-smyslov-ipsecme-ikev2-auth-announce">draft-ietf-ipsecme-ikev2-auth-announce</a></p></td>
<td><p>Announcing Supported Authentication Methods in IKEv2</p></td>
<td></td>
<td><p>Internet-Draft</p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/draft-pwouters-ipsecme-multi-sa-performance">draft-pwouters-ipsecme-multi-sa-performance</a></p></td>
<td><p>IKEv2 support for per-queue Child SAs</p></td>
<td></td>
<td><p>Internet-Draft</p></td>
</tr>

<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/draft-smyslov-ipsecme-ikev2-qr-alt">draft-smyslov-ipsecme-ikev2-qr-alt</a></p></td>
<td><p>Alternative Approach for Mixing Preshared Keys in IKEv2 for
Post-quantum Security</p></td>
<td></td>
<td><p>Internet-Draft</p></td>
</tr>

<tr>
<td><p><a
href="https://datatracker.ietf.org/doc/draft-ietf-ipsecme-ikev2-sa-ts-payloads-opt">draft-ietf-ipsecme-ikev2-sa-ts-payloads-opt</a></p></td>
<td><p>IKEv2 Optional SA&amp;TS Payloads in Child Exchange</p></td>
<td></td>
<td><p>Internet-Draft</p></td>
</tr>

<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/draft-ietf-ipsecme-ikev2-mlkem/">draft-ietf-ipsecme-ikev2-mlkem</a></p></td>
<td><p>Post-quantum Key Exchange with ML-KEM in the Internet Key Exchange Protocol Version 2 (IKEv2)</p></td>
<td>v5.4<br>lacks IKE_ADDITIONAL_KE</td>
<td><p>Internet-Draft</p></td>
</tr>

<tr class="even">
<td></td>
<td></td>
<td></td>
<td></td>
</tr>

</tbody>
</table>

## IKEv1

| Standard                                                                                                        | Description                                                                                                                                            | Status | Comments                                                       |
|-----------------------------------------------------------------------------------------------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------|--------|----------------------------------------------------------------|
| [RFC 4304](https://datatracker.ietf.org/doc/html/4304)                                                          | Extended Sequence Number (ESN) Addendum to IPsec Domain of Interpretation (DOI) for Internet Security Association and Key Management Protocol (ISAKMP) |        |                                                                |
| [RFC 3947](https://datatracker.ietf.org/doc/html/3947)                                                          | Negotiation of NAT-Traversal in the IKE                                                                                                                | v      | known as "NATT" or "ESPinUDP"                                  |
| [RFC 3706](https://datatracker.ietf.org/doc/html/rfc3706)                                                       | A Traffic-Based Method of Detecting Dead Internet Key Exchange (IKE) Peers                                                                             | v      | known as "DPD"; IKEv2's equivalent is "liveness"               |
| [RFC 3526](https://datatracker.ietf.org/doc/html/rfc3526)                                                       | More Modular Exponential (MODP) Diffie-Hellman groups                                                                                                  | v      |                                                                |
| [RFC 2409](http://datatracker.ietf.org/doc/html/rfc2409)                                                        | **Internet Key Exchange (IKE)**                                                                                                                        | v      | Revised Mode not implemented                                   |
| [RFC 2408](http://datatracker.ietf.org/doc/html/rfc2408)                                                        | **Internet Security Association and Key Management Protocol (ISAKMP)**                                                                                 | v      |                                                                |
| [RFC 2407](http://datatracker.ietf.org/doc/html/rfc2407)                                                        | **IPsec Domain of Interpretation for ISAKMP (IPsec DoI)**                                                                                              | v      |                                                                |
| [draft-dukes-ike-mode-cfg](http://datatracker.ietf.org/doc/html/draft-dukes-ike-mode-cfg)                       | The ISAKMP Configuration Method                                                                                                                        | v      |                                                                |
| [draft-ietf-ipsec-isakmp-xauth](http://datatracker.ietf.org/doc/html/draft-ietf-ipsec-isakmp-xauth)             | Extended Authentication within ISAKMP/Oakley (XAUTH)                                                                                                   | v      |                                                                |
| [draft-jenkins-ipsec-rekeying](http://datatracker.ietf.org/doc/html/draft-jenkins-ipsec-rekeying-06)            | IPsec Re-keying Issues                                                                                                                                 | v      | Implementation differs on some point but accomplishes the same |
| [draft-ietf-ipsec-isakmp-hybrid-auth](http://datatracker.ietf.org/doc/html/draft-ietf-ipsec-isakmp-hybrid-auth) | A Hybrid Authentication Mode for IKE                                                                                                                   | **X**  |                                                                |
|                                                                                                                 |                                                                                                                                                        |        |                                                                |

## IPsec

| Standard                                                                                             | Description                                                                                                                                    | Status | Comments                                                                                                                 |
|------------------------------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------|--------|--------------------------------------------------------------------------------------------------------------------------|
| [RFC 4302](https://datatracker.ietf.org/doc/html/rfc4302)                                            | **IP Authentication Header (AH)**                                                                                                              | v      | Obsoletes: [2402](https://datatracker.ietf.org/doc/html/rfc2402)                                                         |
| [RFC 4303](https://datatracker.ietf.org/doc/html/rfc4303)                                            | **IP Encapsulating Security Payload (ESP)**                                                                                                    | v      | Obsoletes: [2406](https://datatracker.ietf.org/doc/html/rfc2406)                                                         |
|                                                                                                      |                                                                                                                                                |        |                                                                                                                          |
| [RFC 8750](https://datatracker.ietf.org/doc/html/rfc8750)                                            | Implicit Initialization Vector (IV) for Counter-Based Ciphers in Encapsulating Security Payload (ESP)                                          | \-     |                                                                                                                          |
| [RFC 8221](https://datatracker.ietf.org/doc/html/rfc8221)                                            | Cryptographic Algorithm Implementation Requirements and Usage Guidance for Encapsulating Security Payload (ESP) and Authentication Header (AH) | v      | Obsoletes [RFC 7321](http://datatracker.ietf.org/doc/html/rfc7321)                                                       |
| [RFC 7321](https://datatracker.ietf.org/doc/html/rfc7321)                                            | Cryptographic Algorithm Implementation Requirements and Usage Guidance for Encapsulating Security Payload (ESP) and Authentication Header (AH) | v      | Obsoleted by [RFC 8221](http://datatracker.ietf.org/doc/html/rfc8221)                                                    |
| [RFC 7018](https://datatracker.ietf.org/doc/html/rfc7018)                                            | Auto-Discovery VPN Problem Statement and Requirements                                                                                          | N/A    |                                                                                                                          |
| [RFC 6479](https://datatracker.ietf.org/doc/html/rfc6479)                                            | IPsec Anti-Replay Algorithm without Bit Shifting                                                                                               | ?      |                                                                                                                          |
| [RFC 6379](https://datatracker.ietf.org/doc/html/rfc6379)                                            | Suite B Cryptographic Suites for IPsec                                                                                                         | v      | Not all ciphers are implemented                                                                                          |
| [RFC 6380](https://datatracker.ietf.org/doc/html/rfc6380)                                            | Suite B Profile for Internet Protocol Security (IPsec)                                                                                         | v      |                                                                                                                          |
| [RFC 5879](https://datatracker.ietf.org/doc/html/rfc5879)                                            | Heuristics for Detecting ESP-NULL Packets                                                                                                      | N/A    |                                                                                                                          |
| [RFC 5840](https://datatracker.ietf.org/doc/html/rfc5840)                                            | Wrapped Encapsulating Security Payload (ESP) for Traffic Visibility                                                                            | **X**  |                                                                                                                          |
| [RFC 5660](https://datatracker.ietf.org/doc/html/rfc5660)                                            | IPsec Channels: Connection Latching                                                                                                            | **X**  |                                                                                                                          |
| [RFC 5529](https://datatracker.ietf.org/doc/html/rfc5529)                                            | Modes of Operation for Camellia for Use with IPsec                                                                                             | v      |                                                                                                                          |
| [RFC 5114](https://datatracker.ietf.org/doc/html/rfc5114)                                            | Additional Diffie-Hellman Groups for Use with IETF Standards                                                                                   | v      | Only DH22,23,24 - remainder planned                                                                                      |
| [RFC 4868](https://datatracker.ietf.org/doc/html/rfc4868)                                            | Using HMAC-SHA-256, HMAC-SHA-384, and HMAC-SHA-512 with IPsec                                                                                  | v      |                                                                                                                          |
| [RFC 4543](https://datatracker.ietf.org/doc/html/rfc4543)                                            | The Use of Galois Message Authentication Code (GMAC) in IPsec ESP and AH                                                                       | **X**  | Kernel support is availble, ike support is not                                                                           |
| [RFC 4494](https://datatracker.ietf.org/doc/html/rfc4494)                                            | The AES-CMAC-96 Algorithm and Its Use with IPsec                                                                                               | **X**  |                                                                                                                          |
| [RFC 4309](https://datatracker.ietf.org/doc/html/rfc4309)                                            | Using Advanced Encryption Standard (AES) CCM Mode with IPsec ESP                                                                               | v      |                                                                                                                          |
| [RFC 4308](https://datatracker.ietf.org/doc/html/rfc4308)                                            | Cryptographic Suites for IPsec                                                                                                                 |        |                                                                                                                          |
| [RFC 4304](https://datatracker.ietf.org/doc/html/rfc4304)                                            | Extended Sequence Number (ESN) Addendum to IPsec DOI for ISAKMP                                                                                | v      |                                                                                                                          |
| [RFC 4303](https://datatracker.ietf.org/doc/html/rfc4303)                                            | **IP Encapsulating Security Payload (ESP)**                                                                                                    | v      | Obsoletes: [2406](https://datatracker.ietf.org/doc/html/rfc2406)                                                         |
| [RFC 4302](https://datatracker.ietf.org/doc/html/rfc4302)                                            | **IP Authentication Header (AH)**                                                                                                              | v      | Obsoletes: [2402](https://datatracker.ietf.org/doc/html/rfc2402)                                                         |
| [RFC 4301](https://datatracker.ietf.org/doc/html/rfc4301)                                            | Security Architecture for the Internet Protocol                                                                                                | v      |                                                                                                                          |
| [RFC 4106](https://datatracker.ietf.org/doc/html/rfc4106)                                            | The Use of Galois/Counter Mode (GCM) in IPsec ESP                                                                                              | v      |                                                                                                                          |
| [RFC 3948](https://datatracker.ietf.org/doc/html/rfc3948)                                            | UDP Encapsulation of IPsec ESP Packets                                                                                                         | v      |                                                                                                                          |
| [RFC 3686](https://datatracker.ietf.org/doc/html/rfc3686)                                            | Using Advanced Encryption Standard (AES) Counter Mode With IPsec Encapsulating Security Payload (ESP)                                          | v      |                                                                                                                          |
| [RFC 3602](https://datatracker.ietf.org/doc/html/rfc3602)                                            | The AES-CBC Cipher Algorithm and Its Use with IPsec                                                                                            | v      |                                                                                                                          |
| [RFC 2451](https://datatracker.ietf.org/doc/html/rfc2451)                                            | The ESP CBC-Mode Cipher Algorithms                                                                                                             | v      |                                                                                                                          |
| [RFC 2410](https://datatracker.ietf.org/doc/html/rfc2410)                                            | The NULL Encryption Algorithm and Its Use With IPsec                                                                                           | v      |                                                                                                                          |
| [draft-antony-ipsecme-oppo-nat](https://datatracker.ietf.org/doc/html/draft-antony-ipsecme-oppo-nat) | NAT-Traversal support for Opportunistic IPsec                                                                                                  | v      | Experimental                                                                                                             |
| [draft-nikander-esp-beet-mode](https://datatracker.ietf.org/doc/html/draft-nikander-esp-beet-mode)   | A Bound End-to-End Tunnel (BEET) mode for ESP                                                                                                  | **X**  | Never ratified, but it is the scenario where a Linux kernel state's selector does not match the state's src/dst address. |

## EAP

| Standard                                                  | Description                                                            | Status | Comments              |
|-----------------------------------------------------------|------------------------------------------------------------------------|--------|-----------------------|
| [RFC-9190](https://datatracker.ietf.org/doc/html/rfc9190) | EAP-TLS 1.3: Using the Extensible Authentication Protocol with TLS 1.3 | v4.7   |                       |
| [RFC-5998](https://datatracker.ietf.org/doc/html/rfc5998) | An Extension for EAP-Only Authentication in IKEv2                      | v4.7?  |                       |
| [RFC-5216](https://datatracker.ietf.org/doc/html/rfc5216) | The EAP-TLS Authentication Protocol                                    |        | Updated by RFC-9190   |
| [RFC-3748](https://datatracker.ietf.org/doc/html/rfc3748) | Extensible Authentication Protocol (EAP)                               |        |                       |
| [RFC-2716](https://datatracker.ietf.org/doc/html/rfc2716) | PPP EAP TLS Authentication Protocol                                    |        | Obsoleted by RFC-5216 |

## Certificates and PKIX

| Standard                                                  | Description                                                           | Status | Comments |
|-----------------------------------------------------------|-----------------------------------------------------------------------|--------|----------|
| [RFC=4945](https://datatracker.ietf.org/doc/html/rfc4945) | The Internet IP Security PKI Profile of IKEv1/ISAKMP, IKEv2, and PKIX | v?     |          |

## PF KEY V2

- most BSD derived systems implement a flavour of PF KEY v2 using the
  [KAME](https://www.kame.net/) code base as a starting point
- even Linux, which implements XFRM, has borrowed concepts from PF KEY
  v2

| Standard                                                                                                                     | Description                            | Status | Comments                                                                  |
|------------------------------------------------------------------------------------------------------------------------------|----------------------------------------|--------|---------------------------------------------------------------------------|
| [RFC-2367](https://datatracker.ietf.org/doc/html/rfc2367)                                                                    | PF_KEY Key Management API, Version 2   | v4.7   | SADB messages to set up kernel state on BSD machines                      |
| [draft-schilcher-mobike-pfkey-extension-01](https://datatracker.ietf.org/doc/html/draft-schilcher-mobike-pfkey-extension-01) | MOBIKE Extensions for PF_KEY           | v4.7   | also defines KAME's SPD extensions to set up kernel policy on BSD machine |
| [PF_KEY Extensions for IPsec Policy Management in KAME Stack](https://www.kame.net/newsletter/20021210/)                     | Post to KAME mailing list about PF KEY |        | Some background                                                           |

## Cryptography: AEAD, Public Keys (formats, standards, DNS records) ...

<table>
<thead>
<tr class="header">
<th style="text-align:left;"><p>Standard</p></th>
<th style="text-align:left;"><p>Description</p></th>
<th style="text-align:left;"><p>Status</p></th>
<th style="text-align:left;"><p>Comments</p></th>
</tr>
</thead>
<tbody>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc8813">RFC-8813</a></p></td>
<td><p>Clarifications for Elliptic Curve Cryptography Subject Public Key
Information</p></td>
<td></td>
<td></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc7468">RFC-7468</a></p></td>
<td><p>Textual Encodings of PKIX, PKCS, and CMS Structures</p></td>
<td><p>v</p></td>
<td><p>ipsec showhostkey --pem: outputs <a
href="https://datatracker.ietf.org/doc/html/rfc7468#section-13">13.
Textual Encoding of Subject Public Key Info</a></p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc6605">RFC-6605</a></p></td>
<td><p>Elliptic Curve Digital Signature Algorithm (DSA) for
DNSSEC</p></td>
<td></td>
<td><p>"ipsec --ipseckey" and "ipseckey --{left,right}" both dump ECDSA
keys using the format described in <a
href="https://datatracker.ietf.org/doc/html/rfc6605#section-4">4. DNSKEY
and RRSIG Resource Records for ECDSA</a></p></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc5280">RFC-5280</a></p></td>
<td><p>Internet X.509 Public Key Infrastructure Certificate and
Certificate Revocation List (CRL) Profile</p></td>
<td></td>
<td><p>See <a
href="https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.7">4.1.2.7.
Subject Public Key Info</a></p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc4648">RFC-4648</a></p></td>
<td><p>The Base16, Base32, and Base64 Data Encodings</p></td>
<td><p>v</p></td>
<td><p>see datatot()</p></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc4034">RFC-4034</a></p></td>
<td><p>Resource Records for the DNS Security Extensions</p></td>
<td></td>
<td></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc4025">RFC-4025</a></p></td>
<td><p>A Method for Storing IPsec Keying Material in DNS</p></td>
<td><p>v</p></td>
<td><p>ipsec showhostkey --ipseckey: outputs the text for an IPSECKEY RR
record<br />
Algorithm 1, DSA: <a
href="https://datatracker.ietf.org/doc/html/rfc2536#section-2">2. DSA
KEY Resource Records</a><br />
Algorithm 2, RSA: <a
href="https://datatracker.ietf.org/doc/html/rfc3110#section-2">RFC-3110
2. RSA Public KEY Resource Records</a><br />
Algorithm 3, ECDSA: <a
href="https://datatracker.ietf.org/doc/html/rfc6605#section-4">RFC-6605
4. DNSKEY and RRSIG Resource Records for ECDSA</a><br />
Algorithm 4 will probably use <a
href="https://datatracker.ietf.org/doc/html/rfc5280#section-4.1.2.7">RFC-5280
4.1.2.7. Subject Public Key Info</a></p></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc3110">RFC-3110</a></p></td>
<td><p>RSA/SHA-1 SIGs and RSA KEYs in the Domain Name System
(DNS)</p></td>
<td><p>v</p></td>
<td><p>"ipsec --ipseckey" and "ipseckey --{left,right}" dump RSA keys
using the format described in <a
href="https://datatracker.ietf.org/doc/html/rfc3110#section-2">2. RSA
Public KEY Resource Records</a>.</p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc2536">RFC-2536</a></p></td>
<td><p>DSA KEYs and SIGs in the Domain Name System (DNS)</p></td>
<td></td>
<td><p>This won't be implemented.</p></td>
</tr>
<tr class="even">
<td><p><a
href="https://datatracker.ietf.org/doc/html/rfc1421">RFC-1421</a></p></td>
<td><p>Privacy Enhancement for Internet Electronic Mail: Part I: Message
Encryption and Authentication Procedures</p></td>
<td></td>
<td><p>Origins of PEM format.</p></td>
</tr>
<tr class="odd">
<td><p><a
href="https://datatracker.ietf.org/doc/html/html/draft-irtf-cfrg-aead-limits">draft-irtf-cfrg-aead-limits</a></p></td>
<td><p>Usage Limits on AEAD Algorithms</p></td>
<td></td>
<td><p>Hopefully answers the question of what limits to place on
AEAD.</p></td>
</tr>
</tbody>
</table>