Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391529;
	b=VrSv779lJDLiQ0apJQj/OloFNJPKKy1R4EJ1oGzPrjSa4fuXefGGys2/JcZCod2F9C+A
	 hLixRSwIbemWvObrlW+lz4wzQaCduqH/u/fInbsVyXCbMGh/NjzVIV6nttIApvUrLjhDi
	 a3kwG0g6S/rWwzsExy21DMgfYRqx/Ai9hn9zNBIK9OxmyfYus6E3dUoR5fPjbWr7Saekl
	 ZA1hx0w3uYsvPeo00OxX6Pnyx2DI72YcgAGkAoWpEm901U59AsN0ZbLPrNwb83ts2f0YI
	 Nwzx4LKeSCkcwq9ioICTQYvKeOVUqzkCrQXRGgK8Qmjr3rWfHwuz2JouutNVyL6i+HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391529;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=mLuLIOtckuyGYc4TOWYWbpTplR051KwWH1XiEZ65VwY=;
	b=fUFE9rbF9FESkxoTZS6dYGx48vf8zZa1uHzxD6dazRYwlFtD2q4GvhX/4KC9Ff8mmjLn
	 zq4VnI3b0LwFJhwS9w98zGJv78d0ESY1nQhdAtzx1Ix/ADOrK78KTIf6JJoucUmPd4TyT
	 oJENM2Es6SbumoWzLIYpMxtqejmBVgA5PdYLrkHaF0d2e0014tZeoE80pR7bG5UVdq4rH
	 eUNPRva3C1Ms0aLKRJIU0fzexGuLL3Ojntrg8o+5wh8guxL7o9iZrHQ9dH4vPYsYXvmnl
	 B2le1Zrg3oZM1tLjEiukC7q5juk7gALLilGGp5KaO+JPwqxfGmnKOYyvZrauVLL37Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z41CIzx1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EC28606A31D;
	Wed, 16 Dec 2026 03:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z41CIzx1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447701F00936;
	Wed, 16 Dec 2026 03:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391528;
	bh=mLuLIOtckuyGYc4TOWYWbpTplR051KwWH1XiEZ65VwY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z41CIzx1Wf1hwrJw2W5Vvgi7VZkk4zHEYqQeb/yZ5YIpFCoPFBQcJ6VRJLY/sLmit
	 m6AuUY8cJvFTpFsa4aBeAEu98m+WNpm4tJh3/cFzG5nTQ9QgwZ+dDQXwmpsH9iXJ49
	 M85VxNabMZKTQlUycPHBoGb6xIwHal5IFSHna0Kw4smcjhffXy+QHdTdxMKdWeg/iA
	 Kvb5RHbk+JnpuJBDfxFgKSi9Kydbr436iA+XPydD/I3tkhzdDaeeCJo+JKHtBCZRMA
	 Fi27+BOXcb5uFI0X8aNb4ZvPdLbTfj0IfqaV7Wl/TXH5NsnzrB8Z+B/tSjjfwJOLVf
	 VnXfWcW9ur+yg==
Subject: Re: [PATCH net-next v7 1/3] xfrm: make the head private before the
 output path writes to it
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
Date: Wed, 16 Dec 2026 03:25:25 +0000
Message-ID: <179739152580.3136.13434947020976961017@kernel.org>
In-Reply-To: <20261212162501.3576906-2-julius@bairaktaris.de>
References: <20261212162501.3576906-2-julius@bairaktaris.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The patch adds the comment "The mode and type outputs write
  into the head: make it our own." to xfrm_skb_check_space().
- [Low] The patch fixes a user-visible bug but has no Fixes: tag.

--

xfrm: make the head private before the output path writes to it

With this patch, xfrm_skb_check_space() calls pskb_expand_head() when
the skb head is header-cloned, even if headroom and tailroom are already
sufficient. The goal is to keep the mode and type outputs from writing
into a head that a clone still shares. The patch also unclones GSO
packets on the crypto offload path before SKB_GSO_ESP is ORed into
gso_type.

> Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
Should this have a Fixes: tag? The commit message ends with only a
Signed-off-by, and the problem it describes can be reached in the
baseline.

In the baseline, xfrm_skb_check_space() returns 0 whenever headroom and
tailroom are sufficient. It never checks skb_header_cloned(). Then
xfrm_output_one() calls xfrm_outer_mode_output(), and the BEET and
transport mode outputs write into the shared head. This happens before
ESP's own unclone in skb_cow_data().

This fixes a problem users can see (a packet socket on an xfrm interface
reads corrupted IPv4/IPv6 headers). A Fixes: tag would help stable
maintainers tell which kernels need the backport. Possible targets are
"xfrm: Add virtual xfrm interfaces" or the commit that introduced the
current xfrm_skb_check_space() logic.

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..318a4873bbe65 100644
> --- a/net/xfrm/xfrm_output.c
> +++ b/net/xfrm/xfrm_output.c
> @@ -34,12 +34,13 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
>  		- skb_headroom(skb);
>  	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
>  
> -	if (nhead <= 0) {
> -		if (ntail <= 0)
> -			return 0;
> +	if (nhead < 0)
>  		nhead = 0;
> -	} else if (ntail < 0)
> +	if (ntail < 0)
>  		ntail = 0;
> +	/* The mode and type outputs write into the head: make it our own. */
> +	if (!nhead && !ntail && !skb_header_cloned(skb))
> +		return 0;

[Severity: Medium]
The commit message says this check "runs before every mode output, type
output and offload encapsulation, for every mode, family and transform
of a bundle". Is that true for the IPTFS mode?

For an IPTFS SA, dst->output is iptfs_output_collect(), which queues
the skb. The timer then changes both the head and the shared info
before xfrm_output() is called:

net/xfrm/xfrm_iptfs.c:
iptfs_output_queued()
    iptfs_first_skb()
        iptfs_output_prepare_skb()
            h = skb_push(skb, hsz);
            memset(h, 0, hsz);
    ...
    shi = skb_shinfo(skb);
    nextp = &shi->frag_list;
    ...
    if (shi->frag_list || skb_cloned(skb) || skb_shared(skb))
        share_ok = false;
    ...
        /* Append to the frag_list */
        *nextp = skb2;
    ...
    xfrm_output(NULL, skb);

The new check only runs later, through
xfrm_output()->...->xfrm_output_one()->xfrm_skb_check_space().

iptfs_output_queued() does notice a cloned skb, but it only switches it
to the frag_list append path. That path writes into the skb_shared_info
the clone still shares.

Can a header-cloned skb get here? One example is a tc mirred egress
mirror from an Ethernet device to an xfrm interface.
tcf_mirred_to_dev() clones the skb and pulls mac_len. The 4 bytes
pushed by iptfs_output_prepare_skb() would then overwrite the end of the
source MAC and the ethertype of the original skb. That skb may still be
queued for transmit.

The frag_list chain being built would also show up in the original's
shinfo. Code walking it at the same time, such as skb_clone_fraglist()
in pskb_expand_head(), could see it while the timer is still appending.

Would IPTFS also need an skb_header_unclone() or skb_unclone() in
iptfs_output_collect() or iptfs_first_skb(), before it changes the skb?

>  
>  	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261212162501.3576906-1-julius%40bairaktaris.de
