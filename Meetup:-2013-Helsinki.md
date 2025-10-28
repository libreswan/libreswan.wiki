This meetup was hosted by Tuomo Soini. Besides Tuomo, this meeting was
attended by Antony Antony, D. Hugh Redelmeier, Paul Wouters, Kim and
Mika.

Agenda items

[uncrustify](uncrustify)

[Testing Harness](Testing_Harness) do we want to integrate
with CISCO?

[crypto boundary and
certification](crypto_boundary_and_certification)

[ECC support for IKE and ESP](ECC_support_for_IKE_and_ESP)

[/etc/ipsec.d ASN.1/PEM and and NSS /
openssl](/etc/ipsec.d_ASN.1/PEM_and_and_NSS_/_openssl)

[Linux Secure Tunnel interface
support](Linux_Secure_Tunnel_interface_support)

[pluto and DNS(SEC)](pluto_and_DNS(SEC))

[Logging cleanup](Logging_cleanup)

[Retransmit timings](Retransmit_timings)

[New OE](New_OE)

[interface listening, binding,
updating](interface_listening,_binding,_updating)

[TAPROOM / TCLCALLOUT
removal?](TAPROOM_/_TCLCALLOUT_removal?)

[ipsec eroute and ipsec auto --status
replacement](ipsec_eroute_and_ipsec_auto_--status_replacement)

[remove DEBUG switch for userland, possibly also klips. always
set](remove_DEBUG_switch_for_userland,_possibly_also_klips._always_set)

[Status of IKEv2](Status_of_IKEv2)

[IKEv1 / IKEv2 disentanglment](IKEv1_/_IKEv2_disentanglment)

[Website user and dev
documentation](Website_user_and_dev_documentation)

[Network Manager / whack API](Network_Manager_/_whack_API)

[webca management with
addresspool](webca_management_with_addresspool)

[git branch/tree policies
review](git_branch/tree_policies_review)

[roadmap?](roadmap?)

[Feature matrix: strongswan vs
libreswan](Feature_matrix:_strongswan_vs_libreswan)

[lib/libpluto/](lib/libpluto/)

[state machine explination](state_machine_explination)

[Specific Bug issues](Specific_Bug_issues)

Makefile.depend.linux : do we really need it in git? when i locally
re-generate it is different.

Connection validations: check invalid combinations when loading
connections. eg Con without matching CERT in NSS db. subnet(s) &
addresspool. Where is the appropriate place to do it? addcon or
starterwhack.c - set_whack_end . If it is whack we already parsed the
"also" conn lines we may be able to generate warnings/errors