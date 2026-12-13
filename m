Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179121;
	b=sYofSe2RMjQ81n/ZhUQjMqpfXWKrnnG6fsfSvLqa2ig90F/o6CP/B4aIUyFFcFwzjR4v
	 o8849l1XCp3PqgnYCTMjAFYozoNrFZbQ2UaWIFtA2ynYGyufQdVEidqG5PTtlnp2ZxiXZ
	 1XujUq/oOdFRZhbGomZFtvw4Kek4WMbZUQRM59r/Pins/nhsmypgigKHdlpQbLYNbLlMb
	 kT0qMEk9Z3efRDhGZLdMCSQHcZzCIl77KUELWcXQ3yBajfjaGghH2jtJgTV5lVIcZcDPf
	 3zk19GDX4IegmxTBSvdVDgpEmlxlZFvbGiruye1kKsKbhi+ZMW6UWmDdy4Qe9mFlRXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179121;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IGgm2vCdN2GHsH4sIF4iLBfAPmNLcFZpQQq4YEL60rU=;
	b=H8WU574MVYUm4R57C0g1eT5+xG5qXbuVqX7kp/WOEwWU9az7Yr/ypebX5MPN1j4u/nwd
	 JZEj2SLxmlJS7WJHX0Ui2L68eHqFbPjJAOqzY9YHS9qqVVMHLlXu01PmjEvJd83AT4FhT
	 OEkNXidm65bKwx2gOZ/oaEuGMBXfsoaI5twnb5EpeYSnXGIbGuFqz5lHY3vX0YqoLxZY3
	 ULaa0R4j9DxH6r6GG6q2qgFm1ERZ/fqunSroca4xWeiV9+DKGchRgO0Rn4Tkypg9Wxm8K
	 1vtnCGEUF9jeozQeZxuhxzsPnuT1G1qm0LSeELbFrxk8SYuhXpyzWee4CWIhX0IRkvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVGyiEf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7922D606A32C;
	Sun, 13 Dec 2026 16:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oVVGyiEf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE9B1F00936;
	Sun, 13 Dec 2026 16:25:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797179121;
	bh=IGgm2vCdN2GHsH4sIF4iLBfAPmNLcFZpQQq4YEL60rU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oVVGyiEfN3m5SHtyxh2eW/s4jbe8Lw3h5XZN57w1O9DUhKojlKNXMYcC1pHDPdOyZ
	 jdX4zPduPpO6MLs93xIFSrIPLHKhn45xBWtOl1SQTQXsAdhMnolUofwsTvjisA4kFF
	 F00sROn5zmz+JY5SK0tiL3kBQod7qpMIvuW50l3+eQh/qh6pH7P5nN7XtCNzrG/38A
	 +879JkfIa6n5anNYaBYs/M3m1x7hkT9o7GQDN52fUUnZzkULbqk76l4mqITerZ11k2
	 xS/PD3Olaz0NQ+PngjAKAZV+V5rKYybVETfD9+YHPDT/AEDRhIcsy3i4SCa0dp1P1l
	 UiyH5jQkepf6w==
Message-ID: <sashiko-outbox-266955@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 2/3] net: keep the TCP fixed-ID flags on the
 header they describe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261212162501.3576906-3-julius@bairaktaris.de>
References: <20261212162501.3576906-1-julius@bairaktaris.de>
 <20261212162501.3576906-3-julius@bairaktaris.de>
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
Date: Sun, 13 Dec 2026 16:25:20 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] geneve: wrong SKB_GSO_TCP_FIXEDID_OUTER logic in
  geneve_post_decap_hint()
- [Medium] xfrm: xfrm_output() drops fixed IPv4 IDs for ESP BEET mode
  GSO packets
- [Medium] bpf: bpf_skb_net_shrink() clears SKB_GSO_TCP_FIXEDID when not
  encapsulated
- [Low] bpf: bpf_skb_net_shrink() sets SKB_GSO_TCP_FIXEDID on
  decapsulated IPv6 skbs
--

commit c9fb9decf78298e199f59874710485e7147c1455
Author: Julius Bairaktaris <julius@bairaktaris.de>

net: keep the TCP fixed-ID flags on the header they describe

This commit changes SKB_GSO_TCP_FIXEDID to describe the innermost IPv4
header and replaces SKB_GSO_TCP_FIXEDID_INNER with
SKB_GSO_TCP_FIXEDID_OUTER for the outermost header of an encapsulated
packet.  It updates tunnel encapsulation and decapsulation, GRO, BPF
adjust-room, XFRM output, and drivers to maintain the outer flag.

[ ... ]

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 59e22c528b0ed..4000f1ad0821d 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -644,6 +644,14 @@ static int geneve_post_decap_hint(const struct sock =
*sk, struct sk_buff *skb,
>  		/* For IPv4 additionally adjust the nested csum. */
>  		csum_replace2(&iph->check, old_len, iph->tot_len);
>  		ip_send_check(iph);
> +
> +		/*
> +		 * Segmentation gives a header between the outermost and the
> +		 * innermost one the IDs of SKB_GSO_TCP_FIXEDID: keep that for
> +		 * the nested header now that it is outermost.
> +		 */
> +		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
> +			skb_shinfo(skb)->gso_type |=3D SKB_GSO_TCP_FIXEDID_OUTER;
>  	}

[Severity: Medium]
Should geneve_post_decap_hint() derive SKB_GSO_TCP_FIXEDID_OUTER for the
nested IPv4 header from the innermost header's SKB_GSO_TCP_FIXEDID?

For Geneve GRO-hinted packets, __skb_udp_tunnel_segment() pulls directly to
skb_inner_mac_header(skb) without invoking inet_gso_segment() on the nested
IPv4 header, so the comment's assumption about software segmentation does
not hold here.  On RX, geneve_hdr_match() only coalesces packets when the
entire nested header is byte-for-byte identical, meaning GRO-merged packets
always have fixed nested IPv4 IDs regardless of the innermost stream;
checking SKB_GSO_TCP_FIXEDID drops fixed-ID status when the inner stream is
IPv6 TCP or IPv4 TCP with incrementing IDs, so later segmentation increments
the nested IPv4 IDs instead.

Conversely, for an unsegmented double-encapsulated GSO packet arriving
without GRO (for example over veth), copying SKB_GSO_TCP_FIXEDID forces
SKB_GSO_TCP_FIXEDID_OUTER onto an unrelated nested IPv4 header even if it
was built with incrementing IDs or has DF clear.

[ ... ]

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..1d9b271cc3a01 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -3866,14 +3866,34 @@ static int bpf_skb_net_shrink(struct sk_buff *skb=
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
>  				bpf_skb_clear_encap(skb, off);
> +				if (mode =3D=3D BPF_ADJ_ROOM_NET) {
> +					shinfo->gso_type &=3D
> +						~(SKB_GSO_TCP_FIXEDID |
> +						  SKB_GSO_TCP_FIXEDID_OUTER);
> +					if (outer_fixedid)
> +						shinfo->gso_type |=3D
> +							SKB_GSO_TCP_FIXEDID;
> +				}
> +			}
>  		}

[Severity: Medium]
Can bpf_skb_net_shrink() clear SKB_GSO_TCP_FIXEDID on a packet that was not
encapsulated?

bpf_skb_clear_encap() returns early when skb->encapsulation is already 0,
but the BPF_ADJ_ROOM_NET block still runs and wipes SKB_GSO_TCP_FIXEDID
because outer_fixedid is false.  If a BPF program calls
bpf_skb_adjust_room() with BPF_ADJ_ROOM_NET and a tunnel decap flag on a
non-encapsulated TCPv4 GSO packet, subsequent segmentation will emit
incrementing IPv4 IDs instead of preserving its fixed ID.  Gating the
BPF_ADJ_ROOM_NET flag rewrite on whether skb->encapsulation was set before
bpf_skb_clear_encap() would avoid this.

[Severity: Low]
Does the BPF_ADJ_ROOM_NET block also set SKB_GSO_TCP_FIXEDID on a
decapsulated IPv6 packet?

With tcp6_gro_complete() now setting SKB_GSO_TCP_FIXEDID_OUTER on
IPv6-in-IPv4 GRO packets, decapsulating with BPF_ADJ_ROOM_NET,
BPF_F_ADJ_ROOM_DECAP_L3_IPV6, and a tunnel decap flag moves outer_fixedid
into SKB_GSO_TCP_FIXEDID on a plain SKB_GSO_TCPV6 skb.  Because
net_gso_ok() maps SKB_GSO_TCP_FIXEDID to NETIF_F_TSO_MANGLEID, devices that
support NETIF_F_TSO6 without NETIF_F_TSO_MANGLEID will fall back to
software segmentation; checking that the remaining packet is IPv4 before
setting SKB_GSO_TCP_FIXEDID (and noting this in the uAPI doc) would prevent
the spurious flag.

[ ... ]

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 318a4873bbe65..2f5618112624b 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c

[ ... ]

> @@ -819,6 +829,15 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  			err =3D skb_header_unclone(skb, GFP_ATOMIC);
>  			if (err)
>  				goto error;
> +			/*
> +			 * Transport mode keeps the IPv4 header and its ID, so
> +			 * the header that SKB_GSO_TCP_FIXEDID describes is the
> +			 * outer one as well.
> +			 */
> +			if (!encap && x->props.mode =3D=3D XFRM_MODE_TRANSPORT &&
> +			    (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID))
> +				skb_shinfo(skb)->gso_type |=3D
> +					SKB_GSO_TCP_FIXEDID_OUTER;
>  			skb_shinfo(skb)->gso_type |=3D SKB_GSO_ESP;
>  			goto out;
>  		}

[Severity: Medium]
Is this a regression for IPv4 ESP BEET mode GSO packets?

For an IPv4 BEET SA, xfrm_dev_offload_ok() returns true, xfrm_output() sets
skb->encapsulation =3D 1, and xfrm4_beet_make_header() preserves the origin=
al
IPv4 ID on the single rewritten IPv4 header.  Because
xfrm4_beet_gso_segment() calls tcp4_gso_segment() directly without
re-entering inet_gso_segment(), inet_gso_segment() only runs at
encap_level =3D=3D 0, where it now reads SKB_GSO_TCP_FIXEDID_OUTER (0) inst=
ead
of SKB_GSO_TCP_FIXEDID and increments the IPv4 ID on every segment.

Copying SKB_GSO_TCP_FIXEDID to SKB_GSO_TCP_FIXEDID_OUTER when
x->props.mode =3D=3D XFRM_MODE_BEET and x->props.family =3D=3D AF_INET woul=
d keep
fixed IDs working for IPv4 BEET as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162501.3576=
906-1-julius@bairaktaris.de?part=3D2
