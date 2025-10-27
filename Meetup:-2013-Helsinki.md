This meetup was hosted by Tuomo Soini. Besides Tuomo, this meeting was
attended by Antony Antony, D. Hugh Redelmeier, Paul Wouters, Kim and
Mika.

Agenda items

[uncrustify](uncrustify "wikilink")

[Testing Harness](Testing_Harness "wikilink") do we want to integrate
with CISCO?

[crypto boundary and
certification](crypto_boundary_and_certification "wikilink")

[ECC support for IKE and ESP](ECC_support_for_IKE_and_ESP "wikilink")

[/etc/ipsec.d ASN.1/PEM and and NSS /
openssl](/etc/ipsec.d_ASN.1/PEM_and_and_NSS_/_openssl "wikilink")

[Linux Secure Tunnel interface
support](Linux_Secure_Tunnel_interface_support "wikilink")

[pluto and DNS(SEC)](pluto_and_DNS(SEC) "wikilink")

[Logging cleanup](Logging_cleanup "wikilink")

[Retransmit timings](Retransmit_timings "wikilink")

[New OE](New_OE "wikilink")

[interface listening, binding,
updating](interface_listening,_binding,_updating "wikilink")

[TAPROOM / TCLCALLOUT
removal?](TAPROOM_/_TCLCALLOUT_removal? "wikilink")

[ipsec eroute and ipsec auto --status
replacement](ipsec_eroute_and_ipsec_auto_--status_replacement "wikilink")

[remove DEBUG switch for userland, possibly also klips. always
set](remove_DEBUG_switch_for_userland,_possibly_also_klips._always_set "wikilink")

[Status of IKEv2](Status_of_IKEv2 "wikilink")

[IKEv1 / IKEv2 disentanglment](IKEv1_/_IKEv2_disentanglment "wikilink")

[Website user and dev
documentation](Website_user_and_dev_documentation "wikilink")

[Network Manager / whack API](Network_Manager_/_whack_API "wikilink")

[webca management with
addresspool](webca_management_with_addresspool "wikilink")

[git branch/tree policies
review](git_branch/tree_policies_review "wikilink")

[roadmap?](roadmap? "wikilink")

[Feature matrix: strongswan vs
libreswan](Feature_matrix:_strongswan_vs_libreswan "wikilink")

[lib/libpluto/](lib/libpluto/ "wikilink")

[state machine explination](state_machine_explination "wikilink")

[Specific Bug issues](Specific_Bug_issues "wikilink")

Makefile.depend.linux : do we really need it in git? when i locally
re-generate it is different.

Connection validations: check invalid combinations when loading
connections. eg Con without matching CERT in NSS db. subnet(s) &
addresspool. Where is the appropriate place to do it? addcon or
starterwhack.c - set_whack_end . If it is whack we already parsed the
"also" conn lines we may be able to generate warnings/errors