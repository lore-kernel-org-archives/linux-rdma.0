Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770163;
	b=qQJdKHnF6ufG86yd9BXRHPar2kR08hsGVaVqEAouSQPcr3OBIVWBgAeE+VsVqDg1f+gC
	 hl/gdbvteciZSbA0mtkwOe97pafeT72JZ/es1KwXCMe4nktaMcZFFtn50ZQUIesxO9rCv
	 TbLjtQbc48BjoK3JPWyExLzFiOqrEF/0wMS+7tDZfc5BouHim9KcQKC0X5/Ytbsuf3j0h
	 LxnPUVEBHvTVTO6XYyKHzwkdC04t46v9oXZKD8uVHSHz7yqvRbv1W6o8EY8h6KUTy1BDa
	 ipVDCHHIHDt2SkMLXeACaeoomAgmNzL5I9oPLkTMnFE/Lh9VO6dvpjzU/nlTk5rJA6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bm7iB699EkyOW2D4y/yNFNWOcq3rpgkZ8uH3bYs2CFo=;
	b=SzcbjefScmDP16efqQurbIs9fao0dYw00vT4K7tNIZI/ZQ8Q6YtQLhE3K5AvBqjLJeqm
	 sgszA0ILUdXEio8bzBgcLqhBP/OKeWZp9WVAGvV8cjsBG2l7FA9Fed78AjLkeH4PC0aXB
	 M2Hltt4sQ/VNDojbt6fSZ+fUoQ6UPH5Fya2a+Ek/gHcXuyWeupxB3ep85Aeav5z7dIV8M
	 bLrqV16tECvewcXdpiyRHIytdzcezfIk6nkQq2l6YvufUOLyp85SWUehoRa9pS9fq1QUy
	 PXR5R4aLAKCQLjjQz59BvXdCR+B8K6XPbppW7UH6Mz2qRiy4h1gA0973fI0TwTRYUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtBiJUp6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448D4606A33F;
	Tue,  8 Dec 2026 22:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtBiJUp6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6166B1F0092B;
	Tue,  8 Dec 2026 22:49:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770162;
	bh=bm7iB699EkyOW2D4y/yNFNWOcq3rpgkZ8uH3bYs2CFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TtBiJUp6kWWbw2QsfPm2IQE42aX8VZD6e6msOItNZWFa0QBGO149bDyw5lmpy57LP
	 OhVRIsGvQO5f4ckewILIpkdp6dua9RLrv3Sgpjk2Lt09+SZgWSsBd8flkQtiSHgXcl
	 82K9zDmhRHk5ZmmNpJBwPR9d/BktxkLavo8IC1sFjZOaqSmBvCW1fYsVFpTawZCtEL
	 Jn0qSofQONpKqFPRGX2nsTUkPH5Y7iiDM2RjFzkD/17kNgRcuzRlHO+NDMQMZdCfbw
	 ludt7TQRrZfFRIwUdnDGa2Zj2GW9qf09oX2dPluGuxHlF/R1v/5dKY8AL0XsHiSub3
	 G7Gf5Dbk12P5g==
Message-ID: <sashiko-outbox-257636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 05/13] net: add METADATA_PSP dst to carry a
 psp association on an skb
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-6-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-6-toddfreed@meta.com>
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
Date: Tue, 08 Dec 2026 22:49:21 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] net: psp: out-of-bounds tcp_hdrlen() read in psp_xmit_md() on
  GSO skbs
- [High] net: psp: IP fragmentation strips skb->psp_md and
  skb->decrypted
- [Medium] netdevsim: nsim_do_psp() leaks skb->psp_md and skb->decrypted
  to peer RX
- [Medium] net: psp: kTLS TX upgrade races with sk_validate_xmit_skb()
- [Medium] net: psp: psp_xmit_md() reads unlinearized TCP header in GSO
  MTU check
- [Medium] net: psp: missing linear IP header check in
  psp_dev_encap_ok() and mlx5e
- [Medium] net: dequeue_skb() skips sk_validate_xmit_skb() on requeued
  METADATA_PSP skbs
--

commit 23be64bda2d24bcd236fe5c2f69d739e2e7df7f9
Author: Todd Freed <toddfreed@meta.com>

net: add METADATA_PSP dst to carry a psp association on an skb

This commit adds a METADATA_PSP metadata_dst type and an skb->psp_md
flag so that socket-less packets can carry a PSP association on transmit,
and validates the association and MTU in __dev_queue_xmit() and
sk_validate_xmit_skb().

[ ... ]

> diff --git a/include/net/psp/functions.h b/include/net/psp/functions.h
> index 9de7ecabd59e9..5de607b0e4dcf 100644
> --- a/include/net/psp/functions.h
> +++ b/include/net/psp/functions.h

[ ... ]

> @@ -137,14 +163,94 @@ static inline struct psp_assoc *psp_sk_get_assoc_rc=
u(const struct sock *sk)

[ ... ]

>  static inline struct psp_assoc *psp_skb_get_assoc_rcu(struct sk_buff *sk=
b)
>  {
> +	struct psp_assoc *pas;
> +
> +	pas =3D psp_skb_md_assoc(skb);
> +	if (pas)
> +		return pas;
> +
>  	if (!skb->decrypted || !skb->sk)
>  		return NULL;
> =20
>  	return psp_sk_get_assoc_rcu(skb->sk);
>  }

[Severity: Medium]
Does netdevsim leak skb->psp_md (and skb->decrypted) onto peer RX when
reusing the TX skb?

Unlike hardware drivers that allocate a fresh RX skb, nsim_start_xmit()
passes the same skb through nsim_do_psp() and nsim_forward_skb() ->
__dev_forward_skb() -> skb_scrub_packet() into peer_dev.  nsim_do_psp()
does not clear skb->psp_md after psp_dev_encapsulate() (nor skb->decrypted
in the non-decapsulating branch), while skb_scrub_packet() drops the
METADATA_PSP dst and keeps both bits.

When the peer forwards that packet (after act_psp decap or as an
undecapsulated UDP+PSP frame), psp_xmit_md() sees skb->psp_md set with no
METADATA_PSP dst and drops it with -EINVAL and SKB_DROP_REASON_PSP_OUTPUT.
Clearing skb->psp_md in nsim_do_psp() after encapsulation (and
skb->decrypted in the non-decapsulating branch) would avoid this.

[Severity: Medium]
Can socket-less METADATA_PSP skbs reach mlx5e_psp_l4_csum_ok() and
psp_dev_encap_ok() without a linearized IP header?

If a TC egress BPF action runs after act_psp and calls
bpf_skb_adjust_room(skb, -len, BPF_ADJ_ROOM_MAC, 0) on a non-linear skb,
bpf_skb_generic_pop() pulls only up to off + len and advances
network_header close to skb->tail without pulling the remaining IP header
bytes from paged frags.  psp_xmit_md() does not check linear IP header
bounds.

mlx5e_psp_l4_csum_ok() and psp_dev_encap_ok() then dereference
ip_hdr(skb)->protocol or ipv6_hdr(skb)->nexthdr directly, reading out of
bounds past skb->tail into struct skb_shared_info.

[ ... ]

> +static inline int psp_xmit_md(const struct sk_buff *skb,
> +			      const struct net_device *dev)
> +{
> +	unsigned int psp_encap =3D sizeof(struct udphdr) + PSP_HDR_SIZE +
> +				 PSP_TRL_SIZE;
> +	struct psp_assoc *pas;
> +	unsigned int mtu;
> +
> +	if (likely(!psp_md_needed_on() || !psp_skb_md_marked(skb)))
> +		return 0;

[Severity: High]
Can IP refragmentation in sch_fragment() strip skb->psp_md and
skb->decrypted and send METADATA_PSP packets in cleartext?

When a TC egress pipeline chains act_ct (which reassembles fragmented
IPv4/IPv6 datagrams and sets tc_skb_cb(skb)->mru), act_psp encap, and
act_mirred egress redirect, tcf_mirred_to_dev() clones the skb and calls
sch_fragment().  In this tree, ip_do_fragment() and ip6_fragment() do not
reject decrypted skbs, and ip_copy_metadata() / ip6_copy_metadata() do not
copy skb->psp_md or skb->decrypted onto the fresh fragment skbs.

sch_frag_xmit() then re-attaches the saved METADATA_PSP dst and calls
dev_queue_xmit().  Because skb->psp_md and skb->decrypted are 0 on the
fragments, psp_xmit_md() returns 0, __dev_queue_xmit() drops the dst,
sk_validate_xmit_skb() lets them pass, and the fragments go out on the
wire unencrypted.

The patch notes mention a separate net-tree fix ("net: don't fragment
decrypted skbs"), but that prerequisite is not present in this tree, so
merging this series before it lands leaves the cleartext leak live.

[ ... ]

> +	if (skb_is_gso(skb)) {
> +		if (!skb_gso_validate_network_len(skb, mtu))
> +			return -EMSGSIZE;
> +	} else if (skb->len - skb_network_offset(skb) > mtu) {
> +		return -EMSGSIZE;
> +	}

[Severity: Medium]
Can skb_gso_validate_network_len() read past skb_end_pointer(skb) here
when a TCP GSO skb does not have a linear TCP header at
skb_transport_header(skb)?

skb_gso_validate_network_len() -> skb_gso_transport_seglen() ->
tcp_hdrlen(skb) unconditionally reads tcp_hdr(skb)->doff at offset 12 past
skb_transport_header(skb).  If a VM guest sends a 64-byte IPv4 GSO frame
with a 48-byte IP header and csum_start =3D 20 over TAP (IFF_TAP |
IFF_VNET_HDR), tun_build_skb() leaves skb->tail =3D=3D skb->end, and
tcf_psp_set_transport_header() in commit "net/sched: add act_psp for psp
transport mode" advances skb->transport_header to offset 62 without
ensuring sizeof(struct tcphdr) bytes exist in linear data.

psp_xmit_md() then reads 10 bytes past skb_end_pointer(skb) into struct
skb_shared_info, corrupting the GSO MTU check and triggering KMSAN
uninitialized-memory reports.

[ ... ]

> diff --git a/net/core/dev.c b/net/core/dev.c
> index b7757f91fdf92..7046dca438d11 100644
> --- a/net/core/dev.c
> +++ b/net/core/dev.c

[ ... ]

> @@ -4158,17 +4164,36 @@ static struct sk_buff *sk_validate_xmit_skb(struc=
t sk_buff *skb,
>  	sk_validate =3D NULL;
>  	if (sk) {
>  		if (sk_fullsock(sk))
> -			sk_validate =3D sk->sk_validate_xmit_skb;
> +			sk_validate =3D READ_ONCE(sk->sk_validate_xmit_skb);
>  		else if (sk_is_inet(sk) && sk->sk_state =3D=3D TCP_TIME_WAIT)
>  			sk_validate =3D inet_twsk(sk)->tw_validate_xmit_skb;
>  	}
> =20
>  	if (sk_validate) {
> -		skb =3D sk_validate(sk, dev, skb);
> +		/* the socket's validator would apply instead of checking the
> +		 * association. A METADATA_PSP dst isn't given to the packets
> +		 * of a socket with its own offload, but the socket can gain
> +		 * one while such a packet is queued.
> +		 */
> +		if (psp_skb_md_marked(skb)) {
> +			kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
> +			skb =3D NULL;
> +		} else {
> +			skb =3D sk_validate(sk, dev, skb);
> +		}

[Severity: Medium]
Can a concurrent kTLS TX offload upgrade race with sk_validate_xmit_skb()
and trigger WARN_ON_ONCE(1) in mlx5e_ktls_handle_tx_skb()?

CPU0                              CPU1
sk_validate_xmit_skb()
  READ_ONCE(sk->sk_validate_xmit_skb) -> NULL
                                  tls_set_device_offload()
                                    smp_store_release(
                                      &sk->sk_validate_xmit_skb,
                                      tls_validate_xmit_skb)
mlx5e_xmit()
  mlx5e_accel_tx_begin()
    tls_is_skb_tx_device_offloaded(skb) -> true
    mlx5e_ktls_handle_tx_skb()
      WARN_ON_ONCE(1)             <-- skb->decrypted is 1

mlx5e_accel_tx_begin() checks tls_is_skb_tx_device_offloaded(skb) before
mlx5e_psp_is_offload(), and tls_is_skb_tx_device_offloaded() does not
exclude psp_skb_md_marked(skb).  The race window is widened when
dev_hard_start_xmit() requeues a validated skb onto q->gso_skb, because
dequeue_skb() skips sk_validate_xmit_skb() on retry.

An unprivileged local user can trigger this on a host with socket-less
METADATA_PSP egress by sending TCP data and concurrently enabling kTLS TX
offload, causing a kernel warning (or panic under panic_on_warn=3D1).

>  	} else if (unlikely(skb_is_decrypted(skb))) {
> -		pr_warn_ratelimited("unencrypted skb with no associated socket - dropp=
ing\n");
> -		kfree_skb(skb);
> -		skb =3D NULL;
> +		int psp =3D psp_xmit_md(skb, dev);
> +
> +		if (!psp) {
> +			pr_warn_ratelimited("unencrypted skb with no associated socket - drop=
ping\n");
> +			kfree_skb(skb);
> +			skb =3D NULL;
> +		} else if (psp < 0) {
> +			kfree_skb_reason(skb, psp =3D=3D -EMSGSIZE ?
> +					 SKB_DROP_REASON_PKT_TOO_BIG :
> +					 SKB_DROP_REASON_PSP_OUTPUT);
> +			skb =3D NULL;
> +		}
>  	}

[Severity: Medium]
Can requeued METADATA_PSP skbs in q->gso_skb bypass sk_validate_xmit_skb()
and reach the driver with an unregistered PSP association?

When sch_direct_xmit() validates an skb outside HARD_TX_LOCK and then sees
a stopped TX queue or NETDEV_TX_BUSY, dev_requeue_skb() parks it on
q->gso_skb.  When dequeue_skb() later pops it from q->gso_skb, it sets
*validate =3D false (only setting *validate =3D true for xfrm_offload(skb)),
so sk_validate_xmit_skb() is skipped on re-transmission.

On mlx5, mlx5e_nic_disable() holds rtnl_lock() across mlx5e_close() and
netif_device_detach() without calling dev_deactivate(), so linkwatch skips
dev_deactivate() while mlx5e_psp_unregister() destroys the hardware
encryption key.  Once mlx5e_nic_enable() wakes the TX queues, the parked
skb enters mlx5e_psp_set_state() and uses the destroyed key ID from
pas->drv_data.

The same bypass lets requeued METADATA_PSP skbs miss dev->mtu reductions
or nsim_psp_rereg_write() re-registrations.  Re-enabling validation in
dequeue_skb() when psp_skb_md_marked(skb) is true would close this gap.

[ ... ]

> @@ -5053,10 +5078,19 @@ int __dev_queue_xmit(struct sk_buff *skb, struct =
net_device *sb_dev)
>  			txq =3D netdev_tx_queue_mapping(dev, skb);
>  	}
>  #endif
> +	psp =3D psp_xmit_md(skb, dev);
> +	if (unlikely(psp < 0)) {
> +		reason =3D psp =3D=3D -EMSGSIZE ? SKB_DROP_REASON_PKT_TOO_BIG :
> +					    SKB_DROP_REASON_PSP_OUTPUT;
> +		rc =3D psp;
> +		goto drop;
> +	}

[Severity: High]
Can a non-linear TCP GSO skb from a VM guest cause an out-of-bounds read
in psp_xmit_md() here after act_psp advances skb->transport_header?

If a guest sends a 5000-byte TCP GSO frame over TAP (IFF_TAP |
IFF_VNET_HDR) with hdr_len =3D 40 and csum_start =3D 20, tun_alloc_skb()
leaves skb_headlen(skb) at 40 with the rest in paged frags.
qdisc_pkt_len_segs_init() validates against the initial transport_header
offset 20 (pulling only 40 bytes), and sch_handle_egress() then runs
tcf_psp_set_transport_header() from commit "net/sched: add act_psp for psp
transport mode", which pulls only MAC + IP headers and moves
skb->transport_header to offset 34 (or 74 for ihl =3D 15) without pulling
sizeof(struct tcphdr).

psp_xmit_md() immediately calls skb_gso_validate_network_len() ->
tcp_hdrlen(skb), dereferencing tcp_hdr(skb)->doff 6 to 12 bytes past
skb->tail into uninitialized kernel heap memory (or struct
skb_shared_info), triggering KMSAN splats and using garbage header length
in the MTU check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D5
