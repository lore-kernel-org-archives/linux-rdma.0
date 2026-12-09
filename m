Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778040;
	b=wGOa1QxmyvTsNdDS8BwuGvlhA8w2Mmoyj1TJufuZ6Eit1DnML4gbEDMqU4yPw6HVOVJ+
	 srB2qqKjNxve/jwP/I3zV1zDX1GkxVnAUQeelTxiQNWxDpZ6Og02pT6lV4a7H2UZ5z9Iu
	 4rD534mFbPHmz3BwFVFqzRci8PC9TgmvNCME/MFJfMsaXVTzso/y6aTwc8hoYuB/wpanq
	 ReFzgILAefU3yO1qRv2zWGbGpDaljmzW5SS04gQxFs9NixPEAgiYKSb5wjQB2bGEd/USv
	 8XXOP/N5GPFRCOG4gHlhrtUZhFofn1whoL5PgdOxJiDlZLsAMC+erAbZxXw9rn05FfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778040;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=K2Mlb7YN4W+tg6QHhQJlywMbRM21o7PVeXHWGjtbIew=;
	b=Nyj8jCbefINq/fvDb7D3z7Kj/7+iFo+78wtBjBstwSbWYoRobd/nnC8TaTgvwZdD8Mw3
	 LdznWsA9Sp/BhzUaXkqgSLr8W4tF5XPbapLkT7o4LiPnwr1821fU1PPIvpHiK/umPXo5x
	 HXJPFvxyoE7/F8QfgffuZRDYJfgU1C/hHdT+tlth8F5cOHI2UNnhKa7XFpCqXOEfYsBV1
	 /kmQTuGtm2XD8fcnTHDJzKTafPkw8kKhCX49HNkxPTnEUtlBf2UBiioZ4BVmNSRnUgFyZ
	 HRND0IRRH0iXBU5E8tLZVJrNe/qYSk0afSu9/5JM4s5/9Njj8afwpY5vUcUtTWbSO5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Is3Js4mh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75186606BA03;
	Wed,  9 Dec 2026 01:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Is3Js4mh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D3671F00A10;
	Wed,  9 Dec 2026 01:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796778040;
	bh=K2Mlb7YN4W+tg6QHhQJlywMbRM21o7PVeXHWGjtbIew=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Is3Js4mhwO1CQS5mE2ZYExdKtOe6JpgQOTcmmOwGHLs9e2Ek3BoagP8/cEQoODOLL
	 MsKXi8OndRwh3u0yfV3ftImVxKjnJY9IKw4CaqU0TT9eY3Is9hudG/pWIBt9kVJzvM
	 Y5O0ue8NisiZ1UzDx86IqfubKFcGaSOtB5JYeyjkAJGUhQJSK0InstmP4xjVHU6J8Z
	 q1BPGMjXEhZIzikncgDljoKcUZGOAtAsSUWFQik9xVE1RNIcv6PiERlDmpstWhKwW5
	 cjpbelSH/s3jVvJ+QWoAf8BULU21lOyy+NmjFVPsul0UdPw4j8S4qx4Wlm7DWVC46y
	 NW/ERdZuwhPJg==
Subject: Re: [PATCH net-next v6 2/3] net: keep the TCP fixed-ID flags on the
 header they describe
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 01:00:37 +0000
Message-ID: <179677803722.3148.10477348176937212711@kernel.org>
In-Reply-To: <20261206165742.2696132-3-julius@bairaktaris.de>
References: <20261206165742.2696132-3-julius@bairaktaris.de>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says "Every path that adds or removes a
  header then has to move the flags, and none does".
- [Medium] geneve_post_decap_hint() (drivers/net/geneve.c) now sets
  SKB_GSO_TCP_FIXEDID_OUTER on the nested IPv4 header of every GSO skb…
- [Medium] bpf_skb_net_shrink() (net/core/filter.c) now clears
  SKB_GSO_TCP_FIXEDID_OUTER whenever a BPF_F_ADJ_ROOM_DECAP_L4_* or…
- [Low] The commit fixes behaviour introduced by commit 3271f19bf7b9
  ("net: gso: restore ids of outer ip headers correctly", Sep 2025) and…
- [Low] In xfrm_output(), the new comment above `if (!encap)
  skb->inner_protocol = 0;` says the clear is done "so that the mode…

--

net: keep the TCP fixed-ID flags on the header they describe

This patch makes SKB_GSO_TCP_FIXEDID describe the innermost IPv4 header
again and replaces SKB_GSO_TCP_FIXEDID_INNER with SKB_GSO_TCP_FIXEDID_OUTER
for the outermost header. The outer flag is cleared where headers are added
or removed, and is set in xfrm_output(), geneve and tcp6_gro_complete().
It also clears a stale skb->inner_protocol in the xfrm crypto offload path.

> Commit 3271f19bf7b9 ("net: gso: restore ids of outer ip headers
> correctly") made SKB_GSO_TCP_FIXEDID describe the outermost IPv4 header
> and added SKB_GSO_TCP_FIXEDID_INNER for the inner header of an
> encapsulated packet. Every path that adds or removes a header then has to
> move the flags, and none does.

[ ... ]

> Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
The commit message names 3271f19bf7b9 as the cause of the misbehaviour, but
the trailer has no Fixes: tag. The v4 notes say the tag was dropped when the
patch was retargeted to net-next.

Documentation/process/maintainer-netdev.rst says:

  for fixes the Fixes: tag is required, regardless of the tree

Could a Fixes: 3271f19bf7b9 tag be added? Without it, stable kernels that
carry 3271f19bf7b9 have no link to this fix.

> diff --git a/drivers/net/geneve.c b/drivers/net/geneve.c
> index 59e22c528b0ed..a2c1c58482e97 100644
> --- a/drivers/net/geneve.c
> +++ b/drivers/net/geneve.c
> @@ -644,6 +644,13 @@ static int geneve_post_decap_hint(const struct sock *sk, struct sk_buff *skb,
>  		/* For IPv4 additionally adjust the nested csum. */
>  		csum_replace2(&iph->check, old_len, iph->tot_len);
>  		ip_send_check(iph);
> +
> +		/*
> +		 * GRO merged only segments with identical nested headers:
> +		 * the now outermost IPv4 header carries a fixed ID.
> +		 */
> +		if (skb_shinfo(skb)->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))
> +			skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID_OUTER;

[Severity: Medium]
Can a GSO skb reach this point without going through geneve GRO? The only
guard earlier in geneve_post_decap_hint() is:

	if (!skb_is_gso(skb))
		return 0;

The function already validates the hint for SKB_GSO_DODGY input, and the
geneve socket uses udp_allow_gso(). So it looks like GSO skbs that were not
built by geneve_gro_receive() are expected here.

The identical-nested-header guarantee only comes from geneve_hdr_match() on
the GRO path:

	if (!memcmp(nested, nested2, gro_hint->nested_hdr_len))
		return true;

Take a locally built GSO skb sent through geneve-in-geneve with gro_hint
enabled, which crosses a veth without GRO. On the sender,
iptunnel_handle_offloads() cleared SKB_GSO_TCP_FIXEDID_OUTER, so the nested
header was supposed to get incrementing IDs.

Suppose the receiver forwards that packet after only the outer decap.
inet_gso_segment() then reads SKB_GSO_TCP_FIXEDID_OUTER at encap_level 0,
so every segment gets the same nested IP ID.

net_gso_ok() also now requires NETIF_F_TSO_MANGLEID, which forces software
GSO. Before this patch these IDs incremented.

Should this flag only be set when the skb was actually merged by geneve
GRO?

>  	}
>  
>  	/* Adjust the nested UDP header len and checksum. */

[ ... ]

> diff --git a/include/net/ip_tunnels.h b/include/net/ip_tunnels.h
> index 87046ba50d45b..9881fcf57b6c1 100644
> --- a/include/net/ip_tunnels.h
> +++ b/include/net/ip_tunnels.h
> @@ -667,6 +667,7 @@ static inline int iptunnel_pull_offloads(struct sk_buff *skb)
>  			return err;
>  		skb_shinfo(skb)->gso_type &= ~(NETIF_F_GSO_ENCAP_ALL >>
>  					       NETIF_F_GSO_SHIFT);
> +		skb_shinfo(skb)->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;

[Severity: Medium]
This covers iptunnel_pull_offloads(), but what about decap paths that skip
this helper? The netfilter flowtable IPIP/IP6IP6 fast path,
nf_flow_ip_tunnel_pop() in net/netfilter/nf_flow_table_ip.c, removes the
outer header like this:

	skb_pull(skb, ctx->tun.hdr_size);
	skb_reset_network_header(skb);

	if (ctx->tun.inner_proto == IPPROTO_IPIP)
		skb->protocol = htons(ETH_P_IP);

That leaves SKB_GSO_TCP_FIXEDID_OUTER, SKB_GSO_IPXIP4/6 and
skb->encapsulation on the skb.

Consider a GRO'd IPIP stream with fixed outer IDs and incrementing inner
IDs. tcp4_gro_complete() sets SKB_GSO_TCP_FIXEDID_OUTER. The flowtable then
pops the outer header and the packet falls back to software GSO.

inet_gso_segment() now sees the former inner header at encap_level 0 with
skb->encapsulation still set. It reads SKB_GSO_TCP_FIXEDID_OUTER, which
described the removed header, and puts the same ID on every segment.

The behaviour is the same before and after this patch. Still, it is the
decap case the commit message describes ("Every path that adds or removes a
header then has to move the flags").

The v5 notes defer this to a separate netfilter fix, but they are below the
cut and won't be in git history. Could the commit message mention this
path, or could nf_flow_ip_tunnel_pop() be fixed in the same series?

>  	}
>  
>  	skb->encapsulation = 0;

[ ... ]

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 88b8604133da1..4cd2e15cf4396 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -3863,6 +3863,7 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
>  		/* Clear encapsulation flag only when no tunnel GSO flags remain */
>  		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
>  			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) {
> +			shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;

[Severity: Medium]
Is this the right flag to clear when bpf_skb_adjust_room() runs in
BPF_ADJ_ROOM_NET mode? The decap flags are accepted in that mode, and the
offset skips the outer L3 header:

	off = skb_mac_header_len(skb);
	switch (mode) {
	case BPF_ADJ_ROOM_NET:
		off += bpf_skb_net_base_len(skb);
		break;

So bpf_skb_net_hdr_pop() removes the header after the outer L3 header (for
IPIP, the inner IPv4 header). The original outer header stays outermost.

tcp4_gro_complete() stored the fixed-ID state of that kept header in
SKB_GSO_TCP_FIXEDID_OUTER, and it is cleared here. Then
bpf_skb_clear_encap() clears skb->encapsulation, and inet_gso_segment()
takes the first branch:

	if (!skb->encapsulation || encap) {
		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
		fixedid = !!(skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID);

This applies SKB_GSO_TCP_FIXEDID, which described the removed inner header,
to the kept outer header.

Before this patch SKB_GSO_TCP_FIXEDID described the outermost header, so
NET mode decap kept the right state. Now, if the removed inner header had
fixed IDs and the kept outer header had incrementing ones, every segment
gets the same outer ID.

Would NET mode need to move SKB_GSO_TCP_FIXEDID_OUTER into
SKB_GSO_TCP_FIXEDID instead of clearing it?

>  			if (!(shinfo->gso_type & (SKB_GSO_UDP_TUNNEL |
>  						  SKB_GSO_UDP_TUNNEL_CSUM |
>  						  SKB_GSO_GRE |

[ ... ]

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index f4419ff8dda03..783c0a74cfbf1 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c

[ ... ]

> @@ -814,7 +815,26 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  		sp->xvec[sp->len++] = x;
>  		xfrm_state_hold(x);
>  
> +		/*
> +		 * inner_protocol is only valid on an encapsulated skb: a tunnel
> +		 * that decapsulated the packet leaves it set, and so does
> +		 * iptunnel_handle_offloads() on a packet without offloads.
> +		 * Clear it, so that the mode output records this packet's
> +		 * inner headers.
> +		 */
> +		if (!encap)
> +			skb->inner_protocol = 0;
>  		xfrm_get_inner_ipproto(skb, x);
> +		/*
> +		 * Transport and BEET mode keep the IPv4 header and its ID, so
> +		 * the header that SKB_GSO_TCP_FIXEDID describes is the outer
> +		 * one as well.
> +		 */
> +		if (!encap &&
> +		    (x->props.mode == XFRM_MODE_TRANSPORT ||
> +		     x->props.mode == XFRM_MODE_BEET) &&
> +		    (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID))
> +			skb_shinfo(skb)->gso_type |= SKB_GSO_TCP_FIXEDID_OUTER;

[Severity: Low]
Does the "so that the mode output records this packet's inner headers"
comment hold for BEET? Four functions call skb_set_inner_*_header() under
!skb->inner_protocol:

  xfrm4_transport_output()
  xfrm6_transport_output()
  xfrm4_tunnel_encap_add()
  xfrm6_tunnel_encap_add()

xfrm4_beet_encap_add() and xfrm6_beet_encap_add() never record inner
headers.

For BEET crypto offload, the code below still sets skb->encapsulation = 1
and SKB_GSO_ESP, with whatever inner_transport_header the skb already has.
qdisc_pkt_len_segs_init() then drops the packet:

	if ((int)hdr_len < 0 ||
	    !pskb_may_pull(skb, hdr_len + sizeof(struct tcphdr)))
		return SKB_DROP_REASON_SKB_BAD_GSO;

That drop already happens without this patch. It does mean the new BEET
case that sets SKB_GSO_TCP_FIXEDID_OUTER only applies to packets that are
dropped before transmission.

Could the comment be limited to tunnel and transport mode? Alternatively,
the BEET case could be left out until its mode output records inner
headers.

>  		skb->encapsulation = 1;
>  
>  		if (skb_is_gso(skb)) {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206165742.2696132-1-julius%40bairaktaris.de
