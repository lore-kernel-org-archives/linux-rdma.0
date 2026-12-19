Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675780;
	b=iA6D7iza/uNeNAAkeVr+VsS97Z0M5C6MgICMGDzZkXeGkgagJu+kXNij8NeTcXyfzqMV
	 4IC8yFWS/zuL2SnTEfB/7MZdOisLSSsTqiTL0sZB2C4EiDANtHHfHUsKDa5+k4+1+Eonf
	 iqUPFRjiKm8fNFw7Iqs1lC79LzY1WhTj6yr36UGBsuaj3M8cMM5AlJab9CUVI7RcW6qo+
	 BcSmbXaeZ+HdeYChEIzenezoeBEzHeo9Y0ntrRHNQ4I5oJVyPq32PQhxWbtNrpB+6Ruk6
	 s4y56wM7JQUFjsffZYFL2DUF8dXWwdnq3x5RcUrfhm7HYetFohyMPqbB1afTnHGYFkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675780;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vIdBQMud6GwALNKLlhHE/iN32w+BjKP+Z6fsOQxTGY8=;
	b=cWKVlADkh4zPSthok/4VOi6VyB9irfT/6rH9UXqwijGZtVzSbMHLVyOLVFKYkn3C6FWo
	 +b0mRuxf93kayp3nlj60qOmurH+FhWlcFPX2p6xmmSMAH+6TtgU6hGBKOwa54TQiJIw8N
	 JCey7lw9K/T/XEGEY3/blI59u2ZJiJfD7mCuGx3jBYsrSdjqamXsRpSOgbRgSijSV6Qp9
	 I8D7bTP+gErh7luxAtMbDvHsDb+gOMMQFp1dWc7RceYO9CHJr/t6hO+X3KlMdszNh0Xvo
	 3GgMF9vbfuywLWF52iRo/s7y6itA5APv8gi1ERlvsSvVsnNUYTc5j2IzN4VhPAbErZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MehKTJQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A094B606A336;
	Sat, 19 Dec 2026 10:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MehKTJQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BF4D1F000DA;
	Sat, 19 Dec 2026 10:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797675780;
	bh=vIdBQMud6GwALNKLlhHE/iN32w+BjKP+Z6fsOQxTGY8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MehKTJQvmcTUJMvPhp9/oiUGrVbznUqP/qGCYxghHcVHy8WJONyl6EPqi3WtfoTXj
	 JfTW/ALuCrNLZ4+osiOAyl+M/tI/pTz01vJ0Sq/JAeoDOWjHvFsA9CeFgALgTDBOYe
	 RGp8ZAdt52qvrKVnD0xZS7nr/6rvMYTU7Jq57PDDyJyRzVJorPymNs6MoYB3J3hfty
	 i1Gixe7bkkUamijrnyxf/Rc+bNP/B8BsdTmSl32cazlimIEBRlTQ0zWku9xOn5RU9w
	 a8nSY2z5UNfrjPSQ1qv/EDpnqrKHF7uICl3XWSrdZAcya9Rl2dakb8Zkq5eK1IuBZh
	 kFGqN4grm5YHw==
Message-ID: <sashiko-outbox-279329@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v8 2/3] net: keep the TCP fixed-ID flags on the
 header they describe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261218102241.3268842-3-julius@bairaktaris.de>
References: <20261218102241.3268842-1-julius@bairaktaris.de>
 <20261218102241.3268842-3-julius@bairaktaris.de>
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
Date: Sat, 19 Dec 2026 10:22:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] geneve: unconditional SKB_GSO_TCP_FIXEDID_OUTER demotes
  nested IPv4 GSO
- [Medium] net: netdev_fix_features() blocks NETIF_F_TSO_MANGLEID on
  TSO6-only devices
- [Low] bpf: bpf_skb_net_shrink() sets SKB_GSO_TCP_FIXEDID on
  decapsulated IPv6 skbs
--

commit 8911f78f7f16b4a521515e69095f767def4d997f
Author: Julius Bairaktaris <julius@bairaktaris.de>

net: keep the TCP fixed-ID flags on the header they describe

This commit reassigns SKB_GSO_TCP_FIXEDID to the innermost IPv4 header
and replaces SKB_GSO_TCP_FIXEDID_INNER with SKB_GSO_TCP_FIXEDID_OUTER
for the outermost header of an encapsulated packet. It also updates
tunnel, BPF, XFRM, GRO, and driver paths to maintain the outer flag
across encapsulation, decapsulation, and IPv6-in-IPv4 GRO.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 59e22c528b0ed..a9c6a2a00367f 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -644,6 +644,15 @@ static int geneve_post_decap_hint(const struct sock =
*sk, struct sk_buff *skb,
>  		/* For IPv4 additionally adjust the nested csum. */
>  		csum_replace2(&iph->check, old_len, iph->tot_len);
>  		ip_send_check(iph);
> +
> +		/*
> +		 * GRO merges only packets whose nested headers are equal, and
> +		 * segmentation before this decapsulation copies the nested
> +		 * header into every segment: its ID stays fixed now that it
> +		 * is outermost.
> +		 */
> +		if (skb_shinfo(skb)->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))
> +			skb_shinfo(skb)->gso_type |=3D SKB_GSO_TCP_FIXEDID_OUTER;
>  	}
> =20
>  	/* Adjust the nested UDP header len and checksum. */

[Severity: Medium]
Does unconditionally setting SKB_GSO_TCP_FIXEDID_OUTER here demote all
nested-IPv4 Geneve GRO-hint packets to software GSO on default setups?

net_gso_ok() maps SKB_GSO_TCP_FIXEDID_OUTER to NETIF_F_TSO_MANGLEID.
register_netdevice() leaves NETIF_F_TSO_MANGLEID disabled by default in
dev->features on physical NICs and virtio_net, and TUNSETOFFLOAD has no
flag to negotiate it for tap devices.

Every nested-IPv4 TCP GSO superpacket decapsulated here will then fail
net_gso_ok() and fall back to software segmentation on egress unless
tx-tcp-mangleid-segmentation is manually enabled via ethtool -K,
defeating the throughput benefit of Geneve GRO hints for nested IPv4.

[ ... ]

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..fed64b92c2a0e 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -3866,14 +3866,35 @@ static int bpf_skb_net_shrink(struct sk_buff *skb=
, u32 off, u32 len_diff,
>  		/* Clear encapsulation flag only when no tunnel GSO flags remain */
>  		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
>  			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) {
> +			bool outer_fixedid =3D shinfo->gso_type &
> +					     SKB_GSO_TCP_FIXEDID_OUTER;
> +
> +			/*
> +			 * The outer flag describes the outer header, which
> +			 * only BPF_ADJ_ROOM_MAC removes. BPF_ADJ_ROOM_NET keeps
> +			 * it, and it is the header SKB_GSO_TCP_FIXEDID
> +			 * describes once the packet is no longer encapsulated.
> +			 */
> +			if (mode =3D=3D BPF_ADJ_ROOM_MAC)
> +				shinfo->gso_type &=3D ~SKB_GSO_TCP_FIXEDID_OUTER;
>  			if (!(shinfo->gso_type & (SKB_GSO_UDP_TUNNEL |
>  						  SKB_GSO_UDP_TUNNEL_CSUM |
>  						  SKB_GSO_GRE |
>  						  SKB_GSO_GRE_CSUM |
>  						  SKB_GSO_IPXIP4 |
>  						  SKB_GSO_IPXIP6 |
> -						  SKB_GSO_ESP)))
> +						  SKB_GSO_ESP))) {
> +				if (mode =3D=3D BPF_ADJ_ROOM_NET &&
> +				    skb->encapsulation) {
> +					shinfo->gso_type &=3D
> +						~(SKB_GSO_TCP_FIXEDID |
> +						  SKB_GSO_TCP_FIXEDID_OUTER);
> +					if (outer_fixedid)
> +						shinfo->gso_type |=3D
> +							SKB_GSO_TCP_FIXEDID;
> +				}
>  				bpf_skb_clear_encap(skb, off);
> +			}
>  		}
> =20
>  		/* Header must be checked, and gso_segs recomputed. */

[Severity: Low]
Can this set SKB_GSO_TCP_FIXEDID on a decapsulated IPv6 packet when
BPF_ADJ_ROOM_NET is combined with BPF_F_ADJ_ROOM_DECAP_L3_IPV6?

When tcp6_gro_complete() sets SKB_GSO_TCP_FIXEDID_OUTER on an
IPv6-in-IPv4 tunnel packet and bpf_skb_net_shrink() switches
skb->protocol to ETH_P_IPV6, outer_fixedid is copied unconditionally
into SKB_GSO_TCP_FIXEDID without checking for IPv4.

The plain IPv6 packet then carries SKB_GSO_TCPV6 | SKB_GSO_TCP_FIXEDID,
forcing software segmentation on TSO6 devices without
NETIF_F_TSO_MANGLEID and leaving a stale flag on re-encapsulation.

Checking skb->protocol =3D=3D htons(ETH_P_IP) here (and qualifying the
bpf.h uAPI comment for IPv4) would avoid this.

[ ... ]

> diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
> index d1c0b1889d8bc..99810bfc0daf4 100644
> --- a/net/ipv6/tcpv6_offload.c
> +++ b/net/ipv6/tcpv6_offload.c
> @@ -99,7 +99,10 @@ static __always_inline int tcp6_gro_complete(struct sk=
_buff *skb, int thoff)
> =20
>  	th->check =3D ~tcp_v6_check(skb->len - thoff, &iph->saddr,
>  				  &iph->daddr, 0);
> -	skb_shinfo(skb)->gso_type |=3D SKB_GSO_TCPV6;
> +	/* Only an IPv4 outer header sets bit 0 of ip_fixedid. */
> +	skb_shinfo(skb)->gso_type |=3D SKB_GSO_TCPV6 |
> +		((NAPI_GRO_CB(skb)->ip_fixedid & skb->encapsulation) *
> +		 SKB_GSO_TCP_FIXEDID_OUTER);
> =20
>  	tcp_gro_complete(skb);
>  	return 0;

[Severity: Medium]
Can a TSO6-only device still offload SKB_GSO_TCPV6 packets once
SKB_GSO_TCP_FIXEDID_OUTER is set here (or in geneve_post_decap_hint())?

net_gso_ok() requires NETIF_F_TSO_MANGLEID for SKB_GSO_TCP_FIXEDID_OUTER,
but register_netdevice() only exposes NETIF_F_TSO_MANGLEID when
NETIF_F_TSO is set, and netdev_fix_features() strips it otherwise:

net/core/dev.c:netdev_fix_features() {
	...
	/* TSO with IPv4 ID mangling requires IPv4 TSO be enabled */
	if ((features & NETIF_F_TSO_MANGLEID) && !(features & NETIF_F_TSO))
		features &=3D ~NETIF_F_TSO_MANGLEID;
	...
}

On a device with NETIF_F_TSO6 and tunnel GSO enabled but NETIF_F_TSO
disabled (such as an IPv6-only virtio_net device without
VIRTIO_NET_F_HOST_TSO4), users cannot enable NETIF_F_TSO_MANGLEID via
ethtool, permanently demoting IPv6-in-IPv4 TCP streams to software GSO.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102241.3268=
842-1-julius@bairaktaris.de?part=3D2
