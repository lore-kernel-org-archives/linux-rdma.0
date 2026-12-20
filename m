Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728170;
	b=OVT9/oXcKiSnY/GbSvi7WzyFl1vUL488JgEWFWMX4mFsHFmqWFwn4Ke/ZAl2Zlq6Kynb
	 oeTyjBbgveRYEJMMs9KFEbtcRsQS7b8frYfJkjb0MwgaoRZwuljwp2nX2QSNqcF3r9SMH
	 OpCPC599+BDLD7mWIW5MLfwDJpdU049FIqPbSlfjVtBSCsLF+H94MMQr+ek91WdfXMQHA
	 idt+h3nLvjR2T4rmk6/o73zczJVS2DzUqPOuGMHEZ9cPM2me/F+8cbJu05YlDnbiByci8
	 D0XPuMhJUJvfZo8Nh6IHyMuRjx+7ukD8BBeHwuY9Vmjeyb2sTMgODGymQZLPWAAHXhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728170;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lo7ccCdXKr8HZJ+vgdeDDFucJVJtchvjkaMxoRgbat0=;
	b=dbdbsNSycZA63ilhKrXDCvgjqHnofMG7aW/E2qk0eHqAEaRyw7QyBkwzRYDtQIqpDB11
	 79kmGslKr2+oXCip4+io+tE7vMakNiZGagrOQ0ymOVys32dlfZa9TlymGWEOrGwvZXGHy
	 Vx99UHTfJ3+wv26nQ3n7puLpmmE0Oed2E3UKLZN2i4987ERLZDelK/cuokSBgUGY5qqVh
	 dJ9w2j7KqEtgXaEDU/ofdvXAh8jiIcaAhxJyTYDYye7fJ3y6gUFOED5C7ZxijRwzwHdsA
	 t20r4R8W1gIPb3z4LJ79B8SW9krEpU4761QAsaWyPeSWlZKEN4Bmbc4txW9DJP5qByA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iQnCUap/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E84606A336;
	Sun, 20 Dec 2026 00:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQnCUap/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACA8A1F000D9;
	Sun, 20 Dec 2026 00:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728170;
	bh=lo7ccCdXKr8HZJ+vgdeDDFucJVJtchvjkaMxoRgbat0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iQnCUap/P6Ybb5GRG2MhKoBB+aNiet5hL7nw3ClC5MJQTBViWkYnHC4JjUe9WqUDz
	 +pkgmHToiRboKy9TDD3XGC6eCEOyhiJ2KO6Um2Qj+sHllv3jhSQJ+mw/bG34GOWr1g
	 cs/iJXRrtSpnpN2iFBkRXnXe2RbbxF86L+PoR6ig4P/X16C02pr+MB0sZWUgOtokks
	 HK5YlZJ3Vs2vSfEmHwVPRs7CJnv1FL8VkF8z78mzMI5mC7pcJ40I0W55wk2FrcAJjP
	 m7UqRSD307NOVZiyh0qbqGDfLEqzWXIBJpEuZ6VSHT6VqURg0S1Pazz2hRhCLaKzDa
	 LIPH0rmHRqWyw==
Subject: Re: [PATCH net-next v8 2/3] net: keep the TCP fixed-ID flags on the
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
 mboone@akamai.com, ameryhung@gmail.com, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:07 +0000
Message-ID: <179772816724.3147.15878472216629876565@kernel.org>
In-Reply-To: <20261218102241.3268842-3-julius@bairaktaris.de>
References: <20261218102241.3268842-3-julius@bairaktaris.de>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] bpf_skb_net_grow() moves the TCP fixed-ID flags onto the wrong
  header when it encapsulates with BPF_ADJ_ROOM_NET.
- [Low] The commit message says commit 3271f19bf7b9 ("net: gso: restore
  ids of outer ip headers correctly", merged for v6.18) caused the…

--

net: keep the TCP fixed-ID flags on the header they describe

This commit makes SKB_GSO_TCP_FIXEDID describe the innermost IPv4 header
again. It replaces SKB_GSO_TCP_FIXEDID_INNER with SKB_GSO_TCP_FIXEDID_OUTER
for the outermost header, and updates the paths that add or remove headers
(iptunnel_handle_offloads(), iptunnel_pull_offloads(), BPF LWT,
bpf_skb_adjust_room(), xfrm_output(), geneve) to keep the flags on the
header they describe. It also converts mlx5, sfc and tcp6_gro_complete().

> Commit 3271f19bf7b9 ("net: gso: restore ids of outer ip headers
> correctly") made SKB_GSO_TCP_FIXEDID describe the outermost IPv4 header
> and added SKB_GSO_TCP_FIXEDID_INNER for the inner header of an
> encapsulated packet. Every path that adds or removes a header then has to
> move the flags, and none does.

[ ... ]

> Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
This isn't a code bug, but the commit message says 3271f19bf7b9 caused the
behaviour being fixed, and inet_gso_segment() replaces that commit's
SKB_GSO_TCP_FIXEDID << encap logic. The patch still has no Fixes: tag. The
v4 changelog says the tag was dropped when the patch moved to net-next.

Documentation/process/maintainer-netdev.rst says "for fixes the Fixes: tag
is required, regardless of the tree". Without the tag, stable trees that
contain 3271f19bf7b9 (v6.18 onwards) will not pick this up automatically.

Could the Fixes: tag be added back?

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 0b53d44f6f26d..fed64b92c2a0e 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -3793,7 +3793,7 @@ static void bpf_skb_clear_encap(struct sk_buff *skb, u32 off)
>  }
>  
>  static int bpf_skb_net_shrink(struct sk_buff *skb, u32 off, u32 len_diff,
> -			      u64 flags)
> +			      u32 mode, u64 flags)
>  {

[ ... ]

> @@ -4024,7 +4045,7 @@ BPF_CALL_4(bpf_skb_adjust_room, struct sk_buff *, skb, s32, len_diff,
>  			 !skb_is_gso(skb))))
>  		return -ENOTSUPP;
>  
> -	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, flags) :
> +	ret = shrink ? bpf_skb_net_shrink(skb, off, len_diff_abs, mode, flags) :
>  		       bpf_skb_net_grow(skb, off, len_diff_abs, flags);

[Severity: High]
bpf_skb_net_shrink() now receives mode so that it can handle
BPF_ADJ_ROOM_NET, but bpf_skb_net_grow() does not. With BPF_ADJ_ROOM_NET
encapsulation, can the fixed-ID flags end up on the wrong header?

bpf_skb_adjust_room() accepts BPF_F_ADJ_ROOM_ENCAP_L3_* (with or without
L4_GRE or L4_UDP) together with BPF_ADJ_ROOM_NET when it grows the packet.
In that mode off is mac_len + bpf_skb_net_base_len(). bpf_skb_net_hdr_push()
moves the MAC header and the original IPv4 header forward, and the new
header goes into the gap behind them:

net/core/filter.c:bpf_skb_net_grow() {
    ...
	skb->inner_network_header = inner_net;
    ...
	skb->encapsulation = 1;
	skb_set_network_header(skb, mac_len);
    ...
	shinfo->gso_type |= gso_type;
    ...
}

The original header is now the outer one, and the header the program writes
is the inner one. skb->encapsulation had to be 0 on entry, or the call
returns -EALREADY, so SKB_GSO_TCP_FIXEDID_OUTER is clear. The
SKB_GSO_TCP_FIXEDID that GRO set for the original header is still set.

inet_gso_segment() then does this:

	if (!skb->encapsulation || encap) {
		udpfrag = !!(skb_shinfo(skb)->gso_type & SKB_GSO_UDP);
		fixedid = !!(skb_shinfo(skb)->gso_type & SKB_GSO_TCP_FIXEDID);
	} else {
		fixedid = !!(skb_shinfo(skb)->gso_type &
			     SKB_GSO_TCP_FIXEDID_OUTER);
	}

As a result, the kept original header gets incrementing IDs. The inner
header added by BPF gets the same ID in every segment, even if the program
wrote it with DF clear.

Before this patch, SKB_GSO_TCP_FIXEDID described the outermost header. The
kept header kept its fixed IDs and the new header incremented. That is also
what the updated segmentation-offloads.rst text implies for a newly added
header.

The selftest patch later in the series doesn't touch net/, so this still
seems to apply at the end of the series.

Could mode be passed to bpf_skb_net_grow() as well? For BPF_ADJ_ROOM_NET
with an encap flag, it could then move SKB_GSO_TCP_FIXEDID to
SKB_GSO_TCP_FIXEDID_OUTER and clear SKB_GSO_TCP_FIXEDID for the new inner
header.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102241.3268842-1-julius%40bairaktaris.de
