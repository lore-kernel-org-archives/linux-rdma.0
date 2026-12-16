Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391532;
	b=O/+k14o58Ho3eSJev2QZxQ19kxIOJXCC/ZeouQdI3MfV8dxT6E61R/zS/XUQ0Z6JRs51
	 1E/afYFxRv1AkU6XIY8Q+299aY6xjhgfC7wJ2nqgAGAAvWABy0TvX9OybSq4oxM4UJMCT
	 01Ejts+XVa6ufcTIYgIPS9CnRFccI85wbFnQCadh3sGJ0bnYbbmy/Bze5GU/jmq5PtTPZ
	 Ck5bDJ8V4SBSLpLMQl6EdTbP00SZt9z/avbObpRuOBr35hRinvmnGpJlSJK6nJAAe4aED
	 ROLlpPePPSZzOY7aCC+8Fm+VNa8Io3eFPHxrbDSBenrt/RqFQXce+osys/S48IohTYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391532;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=cmnTcV+tz5ObASqTleW3y3haWEEVJ4nJC85Eip8NrHg=;
	b=xgOQl5mKUhInIApV5H7Ja/l84bqhpmarJQdBhBygBPTmNFMKnnOcjpiHz2lRum6KS81u
	 8YVUz2eMdCfONdy9j1TGanhCuI53v77tIpugBat43bq4kFUZTvLAF/dy+XUMBZAOWUmV8
	 L3UBG4K0qEVVQ6iIEJRBh7w2YB0lMwxMmVL5EAMUElMbOjXdHTebZFF1fd2eBeylpxQMQ
	 DdiCPPMDlaWuxlAZ/yyv58WEBMRUpHHgRFyzii+LwWPHIHgAF3QZm/mGtKNc1psV5aQYR
	 loAHq233nFPuCiRYjIHWkPTmK/kfO1qLwsKv45DrrVLrgpeIsgDUXPIG/rM+Ao5nkYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKmgO2Tt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CE2606A329;
	Wed, 16 Dec 2026 03:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UKmgO2Tt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8227B1F00936;
	Wed, 16 Dec 2026 03:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391532;
	bh=cmnTcV+tz5ObASqTleW3y3haWEEVJ4nJC85Eip8NrHg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UKmgO2Tt1lzqr87/AOtf0B9RfNIsIj0kRM69JB2c+dCGjmckJrFQmCeAgN5Tsb5bC
	 Qjp6ORwpHJ9aLg0SKaWP0XrqJsmhSIoi6a9hQKYO4bZmH1Mu/BHP1in+IICbx2mhwk
	 hB5IA/svNHaCXQsqAO+epJIG6HmS3nCfbYSggiFTe1Mv50EkNxya3FdaPAESETml13
	 Umpx6MJcdN4bUEx7/crxwqwQATiRXUjEr75mjEG3+PxZWbCtTY0YbPec4XLXTZ0juc
	 pnNULVpWzroHWVbsusl/RMmfeqmp5N0rRFUHSv9sEB6PeTLpGMwfoxWmEyOMrUNNhD
	 3YDEmyPwv0crw==
Subject: Re: [PATCH net-next v7 2/3] net: keep the TCP fixed-ID flags on the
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
 john.fastabend@gmail.com, sdf@fomichev.me, nhudson@akamai.com,
 mboone@akamai.com, izaiahsun@gmail.com, zirajs7@gmail.com, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, shuah@kernel.org,
 bpf@vger.kernel.org, ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 16 Dec 2026 03:25:29 +0000
Message-ID: <179739152911.3136.6735889943982619117@kernel.org>
In-Reply-To: <20261212162501.3576906-3-julius@bairaktaris.de>
References: <20261212162501.3576906-3-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] ESP BEET mode loses fixed IP IDs.
- [Medium] geneve: wrong SKB_GSO_TCP_FIXEDID_OUTER logic in
  geneve_post_decap_hint()
- [Low] In bpf_skb_net_shrink() (net/core/filter.c), the BPF_ADJ_ROOM_NET
  flag move (`gso_type &= ~(SKB_GSO_TCP_FIXEDID |…

--

net: keep the TCP fixed-ID flags on the header they describe

This changes SKB_GSO_TCP_FIXEDID back to describing the innermost IPv4
header and replaces SKB_GSO_TCP_FIXEDID_INNER with
SKB_GSO_TCP_FIXEDID_OUTER for the outermost header. The paths that add or
remove a header (ip tunnels, BPF LWT, bpf_skb_adjust_room(), xfrm crypto
offload, geneve GRO hints) are updated to move or clear the outer flag. The
mlx5 and sfc drivers are converted to the new flag.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..1d9b271cc3a01 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -3866,14 +3866,34 @@ static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
>  		/* Clear encapsulation flag only when no tunnel GSO flags remain */
>  		if (flags & (BPF_F_ADJ_ROOM_DECAP_L4_MASK |
>  			     BPF_F_ADJ_ROOM_DECAP_IPXIP_MASK)) {
> +			bool outer_fixedid = shinfo->gso_type &
> +					     SKB_GSO_TCP_FIXEDID_OUTER;
> +
> +			/*
> +			 * The outer flag describes the outer header, which
> +			 * only BPF_ADJ_ROOM_MAC removes. BPF_ADJ_ROOM_NET keeps
> +			 * it, and it is the header SKB_GSO_TCP_FIXEDID
> +			 * describes once the packet is no longer encapsulated.
> +			 */
> +			if (mode == BPF_ADJ_ROOM_MAC)
> +				shinfo->gso_type &= ~SKB_GSO_TCP_FIXEDID_OUTER;
>  			if (!(shinfo->gso_type & (SKB_GSO_UDP_TUNNEL |
>  						  SKB_GSO_UDP_TUNNEL_CSUM |
>  						  SKB_GSO_GRE |
>  						  SKB_GSO_GRE_CSUM |
>  						  SKB_GSO_IPXIP4 |
>  						  SKB_GSO_IPXIP6 |
> -						  SKB_GSO_ESP)))
> +						  SKB_GSO_ESP))) {
>  				bpf_skb_clear_encap(skb, off);
> +				if (mode == BPF_ADJ_ROOM_NET) {
> +					shinfo->gso_type &=
> +						~(SKB_GSO_TCP_FIXEDID |
> +						  SKB_GSO_TCP_FIXEDID_OUTER);
> +					if (outer_fixedid)
> +						shinfo->gso_type |=
> +							SKB_GSO_TCP_FIXEDID;
> +				}

[Severity: Low]
Should this flag move depend on skb->encapsulation having been set before
bpf_skb_clear_encap() was called?

bpf_skb_clear_encap() returns early for a packet that is not encapsulated:

net/core/filter.c:bpf_skb_clear_encap() {
	if (!skb->encapsulation)
		return;
	...
}

Take a TCP GSO skb that was never encapsulated, with SKB_GSO_TCP_FIXEDID
set. A tc program calls bpf_skb_adjust_room() on it with BPF_ADJ_ROOM_NET
and a BPF_F_ADJ_ROOM_DECAP_L4_* or BPF_F_ADJ_ROOM_DECAP_IPXIP* flag, for
example after an earlier opaque NET mode grow. No tunnel GSO bits are set,
so this block runs. outer_fixedid is false, and SKB_GSO_TCP_FIXEDID is
cleared from the only IPv4 header, which the helper keeps.

inet_gso_segment() later reads SKB_GSO_TCP_FIXEDID in its
!skb->encapsulation branch, so that header now gets incrementing IDs.
Before this patch, this path did not touch SKB_GSO_TCP_FIXEDID.

The new uAPI text says the move only happens "once skb->encapsulation is
cleared", and the skbuff.h comment says "once the packet is no longer
encapsulated". Would it work to save skb->encapsulation before calling
bpf_skb_clear_encap() and only move the flag if it was set?

> +			}
>  		}
>  
>  		/* Header must be checked, and gso_segs recomputed. */

[ ... ]

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 318a4873bbe65..2f5618112624b 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c

[ ... ]

> @@ -819,6 +829,15 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  			err = skb_header_unclone(skb, GFP_ATOMIC);
>  			if (err)
>  				goto error;
> +			/*
> +			 * Transport mode keeps the IPv4 header and its ID, so
> +			 * the header that SKB_GSO_TCP_FIXEDID describes is the
> +			 * outer one as well.
> +			 */
> +			if (!encap && x->props.mode == XFRM_MODE_TRANSPORT &&
> +			    (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID))
> +				skb_shinfo(skb)->gso_type |=
> +					SKB_GSO_TCP_FIXEDID_OUTER;

[Severity: Medium]
Does BEET mode need the same treatment here? BEET keeps the original IPv4
ID in its outer header too:

net/xfrm/xfrm_inout.h:xfrm4_beet_make_header() {
	...
	iph->id = XFRM_MODE_SKB_CB(skb)->id;
	...
}

Consider a forwarded IPv4 TCP GSO packet that tcp4_gro_complete() marked
SKB_GSO_TCP_FIXEDID, going out through an ESP BEET SA on the
xfrm_dev_offload_ok() path. xfrm_output() sets skb->encapsulation = 1 and
adds SKB_GSO_ESP, but does not set SKB_GSO_TCP_FIXEDID_OUTER.

Segmentation then goes through inet_gso_segment() at encap_level 0 with
skb->encapsulation set. That case now reads only the outer flag:

	} else {
		fixedid = !!(skb_shinfo(skb)->gso_type &
			     SKB_GSO_TCP_FIXEDID_OUTER);
	}

esp4_gso_segment()->xfrm4_beet_gso_segment() then goes straight to the TCP
offload for an IPv4 selector, so no IPv4 header reads SKB_GSO_TCP_FIXEDID.
The BEET outer header gets incrementing IDs, where before this patch it
read SKB_GSO_TCP_FIXEDID << 0 and kept them fixed.

The v7 notes say BEET was left out because "BEET mode records no inner
headers". Isn't the relevant question here whether the outer header keeps
the original ID, which BEET does?

>  			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
>  			goto out;
>  		}

[ ... ]

> diff --git a/drivers/net/ethernet/sfc/ef100_tx.c b/drivers/net/ethernet/sfc/ef100_tx.c
> --- a/drivers/net/ethernet/sfc/ef100_tx.c
> +++ b/drivers/net/ethernet/sfc/ef100_tx.c
> @@ -201,16 +201,10 @@ static void ef100_make_tso_desc(struct efx_nic *efx,
>  	bool outer_csum;
>  	u32 paylen;
>  
> -	if (encap) {
> -		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_INNER)
> -			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
> -		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
> -			mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
> -	} else {
> -		if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
> -			mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
> +	if (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID)
> +		mangleid = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
> +	if (!encap || (skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID_OUTER))
>  		mangleid_outer = ESE_GZ_TX_DESC_IP4_ID_NO_OP;
> -	}
>  
>  	if (efx->net_dev->features & NETIF_F_HW_VLAN_CTAG_TX)
>  		vlan_enable = skb_vlan_tag_present(skb);

[Severity: Medium]
Does the premise in this comment hold for packets that geneve GRO with
hints merged?

On that path, geneve_gro_complete() adds nested_hdr_len to gh_len. The
inner headers then point past the nested IPv4, nested UDP and nested
tunnel headers to the innermost frame. If such a packet is segmented in
software before decapsulation, __skb_udp_tunnel_segment() computes
tnl_hlen from skb_inner_mac_header() and pulls all of the nested headers
as part of the tunnel header. inet_gso_segment() never runs on the
nested IPv4 header. It is copied verbatim into every segment with the
same ID, and it does not get the IDs of SKB_GSO_TCP_FIXEDID.

geneve_hdr_match() also only coalesces packets whose whole nested
header, nested iph->id included, is byte-identical (the memcmp over
nested_hdr_len). Otherwise it flushes. So every packet that geneve GRO
merged carried a fixed nested IPv4 ID on the wire, whatever the
innermost header did.

SKB_GSO_TCP_FIXEDID only describes the innermost header here. Take an
IPv6 TCP stream, or an IPv4 TCP stream with incrementing IDs, behind a
nested IPv4 UDP tunnel. tcp6_gro_complete() never sets
SKB_GSO_TCP_FIXEDID, and tcp4_gro_complete() does not set it for
incrementing IDs. iptunnel_pull_offloads() has already cleared
SKB_GSO_TCP_FIXEDID_OUTER, so this check is false.

When the decapsulated packet is segmented again, inet_gso_segment()
reads the cleared outer flag for the now outermost nested header, at
encap_level 0 with skb->encapsulation set. It gives that header
incrementing IDs, while the wire carried a fixed one.

The opposite also happens. Take a double encapsulated GSO packet that
reaches geneve_udp_encap_recv() without going through geneve GRO, for
example over a veth pair or as an SKB_GSO_DODGY packet. It gets the
innermost header's flag copied onto a nested header that may have been
built with incrementing IDs, possibly with DF clear.

The v7 notes say setting the outer flag for every TCP GSO packet was
dropped because it reached packets that geneve GRO never merged. Is
there a way to record at GRO time that the nested header had a fixed
ID, and to set SKB_GSO_TCP_FIXEDID_OUTER here from that instead of from
the innermost header? The text about middle headers in this comment, in
skbuff.h and in the commit message also seems to describe segmentation
behaviour that does not apply to this path.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212162501.3576906-1-julius%40bairaktaris.de
