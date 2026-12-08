Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770168;
	b=H9EbjR7b46bHTlMmNsLvr5+JSLbXEi4ijcSEQeC2uIAIX3DCQxUD8kmET8MuPMFnSYmC
	 qHufPcf2x3VQzlGv5/HH/DOT1sCojzA9Eqe5iJ/X++3wjCB7z8MWKD1X4RonyK/cZxeaq
	 NhlOZDI9jYFA5+RDOYpflPDTimRwYt+fv4di+PDjzcGczytcWgnf32/3x6+vFVizmizUf
	 EAViRa+z/e7YnO6GkmtkTrUOKZDAkge9lStoj5amj9CEnrPVu257trhCQ8LPG4g79f4XF
	 oQVUy2pHE1U3MNNHSmBhP+qi6uVDHttehX+T0DhbZHLpuMLnf/NgWC2qirXaNK6okVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aypC9yNFKBg4AoYHW4cWcx8CgJuBK3SQBSeanrzpD60=;
	b=ctPT16hf1q2W04NOxMbExwJtV+5PwrwRJlfPRQmqsLAMFD1xxGPdAVBWEWAmNlSv3o9a
	 eRYanC/Hz0SBW4xEhUkRCrRfPFfnLc0XPZalRbVXyp3sCl70gdJjlztxMsmotmSXJpTP1
	 vttR36afi1K1ND0Rsy2VdLcKPCY4Oukren8lPe8QwZrNAhS+Uo7dmsBpt9jZcv+nvlvSD
	 yO8cqDZAQ3FYRbDCJv/J2fTgzryiirVgA84sKJo1NrxBFLm8nVKnqQ5CpyXlN/RsX7NJ6
	 W2GBlbuQ5MfU9DXzTtbwlV8AgUmzQqbZpc3yr5SekZgfKUlnnY2udDM4vBFmY4Sjcaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCBZEvdu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E49606A31D;
	Tue,  8 Dec 2026 22:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CCBZEvdu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BB971F00A04;
	Tue,  8 Dec 2026 22:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770167;
	bh=aypC9yNFKBg4AoYHW4cWcx8CgJuBK3SQBSeanrzpD60=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CCBZEvduZLATy+ehX4JKN4V8+Y9xfwZnZCGhuq2tuamuhPP2ZFIZa5Q1kTZGhPfY9
	 TXaQsZiWZ1d8wRMiqfmcKyGaCnvCOUB3+iM7sa4ZgjuRwzo8KwsBVCS1IyLrW3RiyJ
	 7UkAt63zUQbap6eDx9VNpK8uaFLEIFnWkBW1x8uwjTAi2QAgLe58FY/NPNwZ3f6GfE
	 xNiDaarHn6EeGeD7uyGOn+RkOM0AlETStURy+iVBDBVXxDBNW2Q/U2p4/ZgHtbkCBA
	 CpsXA5mw61sL0VBq8StSwgCWXd3uWYf8ghGXYGXxR42b69w8hLCHiJ+62R/B23R2Yl
	 WrC9AWHmq5teQ==
Message-ID: <sashiko-outbox-257637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 06/13] net/sched: add act_psp for psp
 transport mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-7-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-7-toddfreed@meta.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 22:49:24 +0000

Thank you for your contribution! Sashiko AI review found 8 potential
issues to consider:
- [Medium] net/sched: act_psp missing TC_INDIRECT_SCOPE and tc_wrapper.h
  integration
- [Medium] net/sched: tcf_psp_act() encap silently strips
  METADATA_MACSEC offload
- [Medium] net/sched: tcf_psp_md_free() queues O(CPUs) redundant RCU
  callbacks
- [Medium] net/sched: act_psp: tcf_psp_act() skips mru and
  SKB_EXT_PSP/psp_md checks
- [Medium] net/sched: tcf_psp_set_transport_header() omits pulling GSO
  TCP header
- [Medium] net/sched: act_psp: tcf_psp_act() does not reject skbs with
  xfrm_offload()
- [Low] netdevsim: nsim_do_psp() leaks skb->psp_md to peer RX causing
  forward drops
- [Low] net/sched: tcf_psp_init() allocates per-CPU dsts before cheap
  validation
--

commit f5d7605a0443b0dd1dc37895bcfaf7d61496c982
Author: Todd Freed <toddfreed@meta.com>

net/sched: add act_psp for psp transport mode

This commit introduces the act_psp tc action for PSP transport mode,
supporting egress encapsulation via per-CPU METADATA_PSP dsts and ingress
decapsulation by clearing SKB_EXT_PSP and skb->decrypted.

> diff --git a/net/sched/act_psp.c b/net/sched/act_psp.c
> new file mode 100644
> index 0000000000000..dcf1998d1a4ea
> --- /dev/null
> +++ b/net/sched/act_psp.c

[ ... ]

> +	if (!skb_is_gso(skb)) {
> +		if (len < hlen || skb->len - off < len)
> +			return false;
> +		if (pskb_trim_rcsum(skb, off + len))
> +			return false;
> +	}
> +
> +	skb_set_transport_header(skb, off + hlen);
> +	return true;
> +}

[Severity: Medium]
Does this leave the TCP header unpulled on GSO skbs before psp_xmit_md()
reads tcp_hdr(skb)->doff?

A virtio_net_hdr TCP GSO packet from a tap device (tun_build_skb()) can
arrive with csum_start pointing inside the IP header, so only the IP
header is pulled.  tcf_psp_set_transport_header() then advances
transport_header to off + hlen without pulling sizeof(struct tcphdr).

Because __dev_queue_xmit() calls psp_xmit_md() ->
skb_gso_validate_network_len() -> skb_gso_transport_seglen() before
validate_xmit_skb() or software GSO segmentation can drop a dodgy skb,
tcp_hdrlen(skb) reads tcp_hdr(skb)->doff past skb->tail into uninitialized
tailroom (KMSAN) or past skb->end into struct skb_shared_info when
skb_tailroom(skb) is zero.  Pulling off + hlen + sizeof(struct tcphdr) for
SKB_GSO_TCPV4 and SKB_GSO_TCPV6 skbs would prevent this read.

[ ... ]

> +static int tcf_psp_act(struct sk_buff *skb, const struct tc_action *a,
> +		       struct tcf_result *res)
> +{

[Severity: Medium]
Should tcf_psp_act() use TC_INDIRECT_SCOPE and be wired into
include/net/tc_wrapper.h?

All other TC actions declare their .act callback with TC_INDIRECT_SCOPE
and register it in tc_act() and tc_wrapper_init().  Without this, when
CONFIG_NET_ACT_PSP=3Dy and CONFIG_MITIGATION_RETPOLINE=3Dy, every packet
hitting act_psp walks the built-in action checks in tc_act() and still
falls through to an indirect call, and cnt_act in tc_wrapper_init()
undercounts built-in actions.

[ ... ]

> +		/* PSP on a tunnel isn't supported: the encap would overwrite
> +		 * the inner headers which the device's tunnel offloads use
> +		 */
> +		if (unlikely(skb->encapsulation))
> +			return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> +		/* Don't mix the association with another encryption
> +		 * offload: the packet is already marked decrypted, or its
> +		 * socket has an offload of its own
> +		 */
> +		if (unlikely(skb_is_decrypted(skb) || tcf_psp_sk_offload(skb)))
> +			return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);

[Severity: Medium]
Can an skb with an active XFRM crypto offload pass these checks and run
both PSP and IPsec TX offloads on the same packet?

A GSO UDP or GRE tunnel packet routed over an outbound IPsec tunnel-mode
offload SA enters xfrm_output() -> xfrm_output_gso() -> skb_gso_segment(),
where __skb_udp_tunnel_segment() clears skb->encapsulation while the
segments keep SKB_EXT_SEC_PATH (xfrm_offload(skb) !=3D NULL).  On a NIC
supporting both offloads such as mlx5, mlx5e_accel_tx_begin() then runs
both mlx5e_psp_handle_tx_skb() and mlx5e_ipsec_handle_tx_skb(),
overwriting the PSP header with the IPsec IV and corrupting the TX WQE.

Rejecting xfrm_offload(skb) here would prevent mixing PSP and IPsec
offloads.

> +		if (unlikely(!tcf_psp_set_transport_header(skb)))
> +			return tcf_psp_drop(p, skb, SKB_DROP_REASON_PSP_OUTPUT);
> +		skb_dst_drop(skb);
> +		skb_dst_set(skb, dst_clone(&this_cpu_read(*params->md)->dst));

[Severity: Medium]
Does this skb_dst_drop() silently strip MACsec hardware encryption offload
instead of dropping the packet?

macsec_start_xmit() attaches a METADATA_MACSEC dst and forwards to
real_dev without setting skb->encapsulation, skb->decrypted, or
sk_validate_xmit_skb.  For MACSEC_OFFLOAD_MAC devices, skb->protocol stays
ETH_P_IP or ETH_P_IPV6, so an egress act_psp encap rule on real_dev
replaces the METADATA_MACSEC dst with METADATA_PSP and transmits without
MACsec encryption.  Rejecting skbs with skb_metadata_dst(skb) set before
skb_dst_drop() would avoid this.

> +		/* Must be encrypted: the transmit path drops it unless it
> +		 * still carries the association when its PSP device
> +		 * transmits it
> +		 */
> +		skb->decrypted =3D 1;
> +		skb->psp_md =3D 1;
> +		break;

[Severity: Low]
When act_psp encap runs on a netdevsim device, does nsim_do_psp() leak
skb->psp_md onto the peer RX skb?

nsim_do_psp() in drivers/net/netdevsim/psp.c reuses the encapsulated TX
skb for peer reception without clearing skb->psp_md (and leaves
skb->decrypted set on the non-decapsulating branch).  nsim_forward_skb()
-> skb_scrub_packet() drops the METADATA_PSP dst while skb->psp_md stays
1, so even after act_psp decap, forwarding the packet out another
interface fails psp_xmit_md() in __dev_queue_xmit() with
SKB_DROP_REASON_PSP_OUTPUT.

> +	case TCA_PSP_ACT_DECAP:
> +		/* Only a packet the device decrypted: on transmit,
> +		 * skb->decrypted means "device, please encrypt", which decap
> +		 * must not undo.
> +		 */
> +		if (!skb_ext_find(skb, SKB_EXT_PSP))
> +			break;
> +		skb_ext_del(skb, SKB_EXT_PSP);
> +		skb->decrypted =3D 0;
> +		break;

[Severity: Medium]
Are two checks missing between encap and decap here?

First, TCA_PSP_ACT_ENCAP does not reject packets with
tc_skb_cb(skb)->mru set.  An act_ct-reassembled packet redirected via
act_mirred is refragmented by sch_fragment() -> ip_do_fragment(), whose
ip_copy_metadata() does not copy skb->decrypted or skb->psp_md;
sch_frag_xmit() restores the METADATA_PSP dst, but __dev_queue_xmit() sees
skb->psp_md =3D=3D 0, drops the dst on IFF_XMIT_DST_RELEASE devices, and
transmits the fragments in cleartext.

Second, an skb can carry SKB_EXT_PSP with skb->decrypted =3D=3D 0 (for
example from iptfs_alloc_skb() in net/xfrm/xfrm_iptfs.c, which copies
extensions without copying decrypted).  Such a packet passes
TCA_PSP_ACT_ENCAP, and a subsequent TCA_PSP_ACT_DECAP clears
skb->decrypted while leaving skb->psp_md set, bypassing dequeue-time
revalidation in sk_validate_xmit_skb().  Checking SKB_EXT_PSP in encap and
!psp_skb_md_marked(skb) in decap would close this gap.

[ ... ]

> +static void tcf_psp_md_free(struct metadata_dst * __percpu *md)
> +{
> +	int cpu;
> +
> +	if (!md)
> +		return;
> +	for_each_possible_cpu(cpu) {
> +		struct metadata_dst *md_cpu =3D *per_cpu_ptr(md, cpu);
> +
> +		if (md_cpu)
> +			dst_release(&md_cpu->dst);
> +	}
> +	free_percpu(md);
> +}

[Severity: Medium]
Can this use dst_release_immediate() instead of dst_release()?

tcf_psp_md_free() only runs after a full RCU grace period in
tcf_psp_release_params_rcu() or on unpublished error paths, and
tcf_psp_act() always takes a reference with dst_clone().  Calling
dst_release() here queues num_possible_cpus() redundant call_rcu_hurry()
callbacks per action on teardown or key rotation, whereas
dst_release_immediate() (as in rt_fibinfo_free_cpus()) frees them
directly.

[ ... ]

> +		md =3D tcf_psp_md_create(net, tb[TCA_PSP_ASSOC_ID], extack);
> +		if (IS_ERR(md)) {
> +			ret =3D PTR_ERR(md);
> +			md =3D NULL;
> +			goto err_out;
> +		}
> +		break;

[ ... ]

> +	} else if (!(flags & TCA_ACT_FLAGS_REPLACE)) {
> +		NL_SET_ERR_MSG(extack, "PSP action already exists");
> +		ret =3D -EEXIST;
> +		goto release_md;
> +	}
> +
> +	err =3D tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);

[Severity: Low]
Could the existence/REPLACE check and tcf_action_check_ctrlact() run
before tcf_psp_md_create()?

tcf_psp_md_create() allocates a metadata_dst and calls
static_branch_inc(&psp_md_needed.key) for every possible CPU, which takes
cpus_read_lock() on each iteration and may issue global text-patching IPIs
only to immediately tear everything down when an init request is rejected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D6
