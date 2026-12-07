Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668138;
	b=E754X7o3Uf+vGayB8/CJmqk2iuIhd2PhTmG2CzjCYsApezPB6ZpJ3bOZOBwFNqlPa4rP
	 l1vRDtD0/tBKaGAXS6aQoMtburmTMpkhEghKPBT28G9lRp5hXVjFxS/Tv1qfmX36O3eTk
	 HxoT/CzyCnfoeUpQ/ob9oR/ymIRhgZBOkyenCuI0gE0To//p5o92TFQVuLaiaa4p+SLZU
	 CgQPBl1SICTLHPXZUQ6mgRGsNWStgAGqaXMwkGOB7Jrmg1IcU42XU4s7G8hUKcSDXFlBE
	 LgEQgmj6T7OMMfOI+iYoLPiUBdpUO4YYW2V/R/d9zfyVLilFHDRNVnqXjIG1Cob9RiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668138;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7P+6GyCWz0u7pUft4wZjwMUALyA0s9UqPBKDf/uJfPw=;
	b=cNJrPGIYtPMINWoQtvt2hIKKUEHie0aNjyEVKrVndZYzkkHVOYdj1SoR5vb/0k+Cprrw
	 8JBVO3L2P9lXxA0EEKk+w+pHl6UkE6QqV0dBCwMKF0sGT01XVmR/F0LpDEveOS/MYxAVo
	 rodvx3aTc0KhC35UMZShEuudFUcMnZxpVC7UdVIfzws00nNtjo5o3TlZDdnhSG7l08reE
	 HKfZnOZfGBzlVLpHSohm0tWUUYeJxtg1RabSJh0f2Qoo4ok44NP+RUxXh2hS2TkTy0fUy
	 DaEjvePulu0P8l7WTWGbeTOo059S5AjljpU0C1JyUM4vv0o+WeYWYxg18goke3Wj5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRylskbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAED606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 18:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BRylskbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1618C1F0093B;
	Mon,  7 Dec 2026 18:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668138;
	bh=7P+6GyCWz0u7pUft4wZjwMUALyA0s9UqPBKDf/uJfPw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BRylskbdgBXrC1PjrDAisriJq6dVlF0tyxtG2mnfkogI9LHL1+Fner2jQc26kB7Ay
	 leV64E7ERp8NjJs0rFWbFpbkLDw0dD4VzRzZrbdS6tdke08lgyfcTBU9YyXVTTmXwD
	 KYdDqypjHTFjL9HswmTE4y5nTx1EumrY+7hrbwaX2NdpfPvS4GxgKIeROCfwV6JyB+
	 Dy3CiOFADO5wHfemTwLbcrUzikQKs4FJvzvGwDRY/KDBElRKcZ/H4GKeUCIIkj4x1s
	 ivMgW6lKZZelP82WRmW8GgrvLfpiZlUmeCWknfs11eprZB52SlvauKDVYLCe+Q+uAq
	 REQiiSh+/9Xmw==
Message-ID: <sashiko-outbox-254732@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/rxe: Hold the req_pkts lock when peeking at the
 next request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207171753.1232580-1-zhangjiayi1014@gmail.com>
References: <20261207171753.1232580-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:28:57 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: redundant req_pkts.lock spin_lock_irqsave() in
  get_req()
--

commit 1f9507da1d2c5e7c6d54c7ff2fb2d28d27a5aac7
Author: Jiayi Zhang <zhangjiayi1014@gmail.com>

RDMA/rxe: Hold the req_pkts lock when peeking at the next request

This commit wraps skb_peek(&qp->req_pkts) in get_req() with
spin_lock_irqsave() and spin_unlock_irqrestore() on qp->req_pkts.lock to
fix a KCSAN data race with skb_queue_tail().

> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw=
/rxe/rxe_resp.c
> index b456bfbd53e75..775f852be840e 100644
> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> @@ -58,8 +58,11 @@ static inline enum resp_states get_req(struct rxe_qp *=
qp,
>  				       struct rxe_pkt_info **pkt_p)
>  {
>  	struct sk_buff *skb;
> +	unsigned long flags;
> =20
> +	spin_lock_irqsave(&qp->req_pkts.lock, flags);
>  	skb =3D skb_peek(&qp->req_pkts);
> +	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
>  	if (!skb)
>  		return RESPST_EXIT;

[Severity: Medium]
Does taking qp->req_pkts.lock in get_req() add redundant lock contention on
the responder hot path?

Every request packet now acquires qp->req_pkts.lock twice on the consumer
side, once in get_req() and again via skb_dequeue() in cleanup(), plus once
on every empty-queue exit, contending cross-CPU with rxe_resp_queue_pkt().

For a multi-packet RDMA read, read_reply() returns RESPST_DONE after each
MTU chunk while leaving the request skb queued, so get_req() re-acquires
qp->req_pkts.lock on every chunk instead of once per request.

Could get_req() instead dequeue once with skb_dequeue(&qp->req_pkts) (as
rxe_completer() does for resp_pkts), stash the active skb in qp->resp across
read_reply() chunks, and release it in cleanup() and drain_req_pkts()?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207171753.1232=
580-1-zhangjiayi1014@gmail.com?part=3D1
