Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728167;
	b=UJaXojwM3+0Jxm9/VY2BlVsprVWp7opHN8pcQkqW8DYcw4ikYi1p77s6v5hqxPX/wZpG
	 FiSSZ14H7sp9pDCRKQnJ2uxK36hpjA+kR2QZ2YpYiWYrrRsAHAEZ2H/U2l4ne3ZflmBOj
	 RS8AjwhopH6z5XDxwdXe8cuWJTjQuB746SNFFBXlXPTKtKAWaMdI2A0DkT8h3J/E1Kl3W
	 1uALeom+g4Fn85E9K02yEtZGpddyf9dEIqnlhH2/zS2Da8ThpYxdRB0F/T9XR8tuXJuwn
	 QxF21yWSwu5N66+iWnUuvv0H7EsM2qvkIP1QAWGjvi5OmTfWwDoacPgt5F3CCREwBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728167;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=AE1QITrjaPw92gwUkTEh8YMm9/nD5C3YCZkOAI+Z56U=;
	b=5fs2Zuav90YHhg+r2TOPkwVC9/v4WlgB2URH4rSYdESbVPvqixBxybDU92K+FYvZ81Vo
	 u6Z/ApY7XQrKu7Q9yinxtOrZjkYOmK0PshdSquKz8Pux6QcRCjEXHlAgIrVA9bIIen723
	 xQuUS4j/BMjx922GURUN2fJKdmBCJAEfNCt5+8qoXmNkBy++qsQXtgxCITh4HA++sLi0m
	 6w3/L2SbB+h+Hzj7+7ivY//uhHekxrZ4jxc4eFMuJ/ytkateTMMIQS7W8KNVeRB2DYRrM
	 1aCjad2maWeg9BeEIpVg/NxXJEYgbjLIUqnEUXjX/vuNsZV3qSBK5XZTXijpdyslOSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc673xNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73282606A332;
	Sun, 20 Dec 2026 00:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lc673xNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EFC1F000D9;
	Sun, 20 Dec 2026 00:56:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728167;
	bh=AE1QITrjaPw92gwUkTEh8YMm9/nD5C3YCZkOAI+Z56U=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lc673xNnnXA2s2HCGc4GrE0nPJWAE1ueZrnURYqcCIspwFeewRgrBPhtpVqEwva22
	 qNrHzZzJi0IMe1V/KTkjzlPZQrSi6UYy4KD9ZYSojjY4ChveiXotETQyOR1qemXbV/
	 AshKDKXbWJhtKOgrEMFJ/yIFOZACg5wTRH3A3sR9WPM7R2hqQ9qxKMb6IX48juleLb
	 hhSw6T2K0Y8P9Xzru+HlgWNqY16cS+RgACNr9Ku10mrtx6HXdFd1NeE3yyKza9smSk
	 e3eiI52CVaYfT9ZvI6HueI/OzawmZ/6Hvwz2688i2QT0RFSJNermhShJuhdM7rNK11
	 8Tv0Vuphc+ntA==
Subject: Re: [PATCH net-next v8 1/3] xfrm: make the head private before the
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
 mboone@akamai.com, ameryhung@gmail.com, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:03 +0000
Message-ID: <179772816387.3147.8955812501654306965@kernel.org>
In-Reply-To: <20261218102241.3268842-2-julius@bairaktaris.de>
References: <20261218102241.3268842-2-julius@bairaktaris.de>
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

- [Medium] The new xfrm_skb_check_space() call in xfrm_output() is meant
  to make room once, so that xfrm_output_one() does not expand the head…
- [Medium] The subject promises to make the head private before the
  output path writes to it, and the commit message says…
- [Low] The patch fixes a long-standing, user-visible bug, but has no
  Fixes: tag and no Cc: stable.

--

xfrm: make the head private before the output path writes to it

This patch changes xfrm_skb_check_space() so that it also expands the head
when the skb is header-cloned. Before, it expanded the head only when
headroom or tailroom was short. It also adds a call to
xfrm_skb_check_space() on the crypto offload GSO path in xfrm_output()
before SKB_GSO_ESP is ORed into the shared info. The goal is that a clone
held by a packet socket on an xfrm interface no longer sees headers
rewritten under it.

>     Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>

[Severity: Low]
This fixes a user-visible problem that has been around for a while: a
packet socket clone reads corrupted IPv4/IPv6 headers with a BEET mode SA.
Should it carry a Fixes: tag, and possibly Cc: stable?

The v8 changelog says the patch was rebased onto net-next. Would the net
or ipsec tree be a better target, so that stable kernels pick up the fix?

> diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
> index 60ffe9549c094..fc3825b5500a4 100644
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
The commit message says xfrm_skb_check_space() runs "before every mode
output, type output and offload encapsulation, for every mode, family and
transform of a bundle". Does that hold for IPTFS?

IPTFS does its encapsulation in dst->output: iptfs_output_collect() queues
the skb, and iptfs_output_queued() later runs from a timer. Both run before
xfrm_output(), so before any xfrm_skb_check_space() call. Nothing in the
xfrm_iptfs.c output path unclones the skb before it writes to it.

The head buffer gets written in iptfs_output_prepare_skb():

net/xfrm/xfrm_iptfs.c:iptfs_output_prepare_skb() {
    ...
	h = skb_push(skb, hsz);
	memset(h, 0, hsz);
    ...
}

The shared info gets written in iptfs_output_queued(). There a cloned skb
only disables frag sharing, and skb2 is then linked into the frag_list of
the skb_shared_info that the clone also uses:

net/xfrm/xfrm_iptfs.c:iptfs_output_queued() {
    ...
		if (shi->frag_list || skb_cloned(skb) || skb_shared(skb))
			share_ok = false;
    ...
				/* Append to the frag_list */
				*nextp = skb2;
				nextp = &skb2->next;
    ...
		xfrm_output(NULL, skb);
}

With an IPTFS SA behind an xfrm interface, the skb can be cloned by
dev_queue_xmit_nit() for a packet socket. Wouldn't the clone then end up
with a frag_list that its own len and data_len do not account for?

The IPTFS header lands in the clone's headroom, and the appended frag_list
lies beyond the clone's len. So it is not clear the packet socket reads
corrupted data. Still, this is the same kind of shared-info write the patch
closes for the SKB_GSO_ESP gso_type update. Should IPTFS also make the skb
private before iptfs_output_queued() modifies it?

>  
>  	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
>  }
> @@ -814,6 +815,14 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
>  			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
>  				return xfrm_output_gso(net, sk, skb);
>  
> +			/*
> +			 * The GSO type is in the shared info. Make the room
> +			 * of the first transform as well, so that
> +			 * xfrm_output_one() need not expand the head again.
> +			 */
> +			err = xfrm_skb_check_space(skb);
> +			if (err)
> +				goto error;

[Severity: Medium]
Can xfrm_output_one() still expand the head a second time here when the
output device has needed_tailroom > 0?

In xfrm_skb_check_space(), ntail is computed from skb_tailroom(), which
always returns 0 for a nonlinear skb:

include/linux/skbuff.h:skb_tailroom() {
	return skb_is_nonlinear(skb) ? 0 : skb->end - skb->tail;
}

GSO skbs are normally nonlinear. This new call does pskb_expand_head(skb,
nhead, ntail, GFP_ATOMIC), and the skb is still nonlinear afterwards, so
its tailroom still reads 0. The path then continues:

xfrm_output()
  xfrm_output2()
    xfrm_output_resume(sk, skb, 1)
      xfrm_output_one()
        xfrm_skb_check_space()
          pskb_expand_head(skb, 0, ntail, GFP_ATOMIC)

Here ntail is positive again, so the head is reallocated and copied a
second time. Truesize also grows twice for skbs without a socket.

Before this patch, each such GSO packet was expanded once. This seems to
contradict the comment above and the commit message, which says
"xfrm_output_one() then finds the room made and does not expand the head
a second time".

xfrm_dev_offload_ok() returns true for an ESP state with type_offload even
when x->xso.dev is NULL. So this looks like the normal software ESP GSO
path, not only real hardware offload. The double expansion happens in
transport or BEET mode, or tunnel mode without inner_protocol, when the
output device has needed_tailroom set, such as DSA user ports with tail
tags or VLANs on top of them.

>  			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
>  			goto out;
>  		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102241.3268842-1-julius%40bairaktaris.de
