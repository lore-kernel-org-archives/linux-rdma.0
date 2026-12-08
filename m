Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796770168;
	b=AnYk8SyJVh+Mjw5Kmz78N9bCjR1baKJHwXL9ER6VpTQ7a+PYEw75vmGVYGwSAJDVUeJB
	 4kWXS/ujC9PTXzG7Fw95qqkL6wzSTrZpsCQj7tUC5GEuSo9QTSk+Qb5Agit9xJi1MdxRR
	 JIOarDX6apduLVBsWNf60R72T8jD4KppVOK7O6u3zC3UUbUhdS6tc7OeeUTGd6e5uHE0j
	 xQ16mNRIVCkRKSH79LxovuLBPQYM5DMVsgkNi7hXXoaXFPiFR5hVI88qo6uZVmStsfrzG
	 sdJ0PcH5V1LGH2LX/FTv7QxyQ/SgMc+vtRBHxKQI/FYfBhlMZHhHpDn2F9ZQHenxHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796770168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=j3TCLLQc3KxbfHV4HPb7l/R8xPHoZBWrWmN6/kTV7Os=;
	b=c84FGoGclQ3KXm2p13V91+BnDEUqTzesrikHzDN/58makhEATRZoOKZ7yYsGOXZODrN9
	 bZApMTvWHWELniRjHEIqkdZ8GVMdUVH+m3z9DLaIxFWknyiC4KsR98zPR1PY9wtSlNZHi
	 0+J9+2WeqZ85az64ygzEsTBZJTQyNWaUcOKOo1zyUW1Js70dPLpXcon/T8Ec/2Fp0jdCW
	 IhjM//MB4hn6Z0LCKN9spFRIbt2ijCxG+zaTrC667hCCByYZb64pD3jetSbCOBQe7jeWm
	 vMgRD8Q18Zc0SR0rB3pfJ8OWB22fxgd2Zp4mkGMFkJGuakZFdmkqYWkSGeswOG7qTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HylAZNaL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F2E606A334;
	Tue,  8 Dec 2026 22:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HylAZNaL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D141F00936;
	Tue,  8 Dec 2026 22:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796770168;
	bh=j3TCLLQc3KxbfHV4HPb7l/R8xPHoZBWrWmN6/kTV7Os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HylAZNaLvNwSB06nrp4/9aKqqbKwKR3Ax9NE0sKLXqxhUGPBNXsY6qgFf9VJsL/MQ
	 H36OWjuFmXRkklA5lD1uwOMOibHZoZFDq650bmxsPvgOVwLElGF42ynwax6WJ+6BR9
	 rVzaaWocTOU3CRPZKggD4g0s9mYym65OZIpS6ngjcnjYGQwhiXLyfzFi5tmSW8GrjF
	 KbsG4R0JIDKch0WOlUCvwyQnnRAcKmuhvt/QGtS6u1XPN6VetnxmOY+fvwLW2AjQdK
	 +arRiEhXqumpoYkpwjrRTCMU7QCvE9LDx62KdU5Fkdu1HQCZy8F09XkmSjMakoKCTy
	 mmkF8VYd+hI6A==
Message-ID: <sashiko-outbox-257638@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 07/13] net: drop PSP packets redirected from
 egress to ingress
Reply-To: sashiko-reviews@lists.linux.dev
To: "Todd Freed" <toddfreed@meta.com>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261207224731.1740952-8-toddfreed@meta.com>
References: <20261207224731.1740952-1-toddfreed@meta.com>
 <20261207224731.1740952-8-toddfreed@meta.com>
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
Date: Tue, 08 Dec 2026 22:49:27 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] netdevsim: nsim_do_psp() fails to clear skb->psp_md across
  loopback
- [Low] bpf: non-standard multi-line comment style in __bpf_redirect()
- [Low] bpf: move PSP redirect check out of __bpf_redirect() into shared
  helper
--

commit 941202cec24f3c1006a774dc635b3152a05befee
Author: Todd Freed <toddfreed@meta.com>

net: drop PSP packets redirected from egress to ingress

This commit drops egress packets marked with skb->psp_md when redirected
to ingress via __bpf_redirect() or tcf_mirred_to_dev(), using
SKB_DROP_REASON_PSP_OUTPUT.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index 88b8604133da1..dec1829412522 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c

[ ... ]

> @@ -2229,6 +2230,16 @@ static int __bpf_redirect_common(struct sk_buff *s=
kb, struct net_device *dev,
>  static int __bpf_redirect(struct sk_buff *skb, struct net_device *dev,
>  			  u32 flags)
>  {
> +	/* A packet given a PSP association by act_psp encap is to be
> +	 * encrypted by the PSP device's netdev on transmit: don't send it
> +	 * to ingress
> +	 */

[Severity: Low]
This isn't a bug, but BPF code (including net/core/filter.c) uses the
modern multi-line comment style with the opening /* on its own line.

> +	if (unlikely((flags & BPF_F_INGRESS) && !skb_at_tc_ingress(skb) &&
> +		     psp_skb_md_marked(skb))) {
> +		kfree_skb_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
> +		return -EINVAL;
> +	}

[Severity: Low]
As reported by Daniel Borkmann on v1 [1], should this check move out of
__bpf_redirect() into bpf_clone_redirect() (after the flags validation)
and skb_do_redirect(), using a small shared inline helper also called by
tcf_mirred_to_dev()?

Leaving it here means rejected bpf_clone_redirect() calls on PSP-marked
egress skbs still run dev_get_by_index_rcu(), skb_clone(), and
bpf_try_make_head_writable() before dropping the clone, and keeps the
condition open-coded in two places.

> diff --git a/net/sched/act_mirred.c b/net/sched/act_mirred.c
> index 657dbc86c31e2..72a436e2a86be 100644
> --- a/net/sched/act_mirred.c
> +++ b/net/sched/act_mirred.c

[ ... ]

> @@ -285,6 +286,16 @@ static int tcf_mirred_to_dev(struct sk_buff *skb, st=
ruct tcf_mirred *m,
>  		goto err_cant_do;
>  	}
> =20
> +	/* A packet given a PSP association by act_psp encap is to be
> +	 * encrypted by the PSP device's netdev on transmit: don't send it
> +	 * to ingress
> +	 */
> +	if (unlikely(want_ingress && !at_ingress && psp_skb_md_marked(skb))) {
> +		if (is_redirect)
> +			tcf_set_drop_reason(skb, SKB_DROP_REASON_PSP_OUTPUT);
> +		goto err_cant_do;
> +	}

[Severity: Medium]
Can packets looped through netdevsim still carry a stale skb->psp_md bit
and get spuriously dropped here and in __bpf_redirect()?

Unlike a physical NIC, netdevsim reuses the transmitted skb on peer RX
(nsim_do_psp() -> nsim_forward_skb() -> __dev_forward_skb()).  Neither
nsim_do_psp() nor skb_scrub_packet() clears skb->psp_md, so forwarding or
redirecting it on the peer drops it with SKB_DROP_REASON_PSP_OUTPUT.

The non-decapsulating else branch in nsim_do_psp() also leaves
skb->decrypted set on the looped skb.  Clearing skb->psp_md (and
skb->decrypted in that else branch) in nsim_do_psp() would prevent this TX
state from leaking onto peer RX.

[1] https://lore.kernel.org/r/ea8a18e0-12cc-48e0-903e-325a8ece5a0f@iogearbo=
x.net

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207224731.1740=
952-1-toddfreed@meta.com?part=3D7
