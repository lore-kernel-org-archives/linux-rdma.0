Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822616;
	b=eiwqTQx091o3X/nnfLRGoGN0V7TP34kavLYI4/sEh74HL4biaspYilvBczZSBW632Upq
	 kPGgUd6Sq0Qn0ekQcL4jyXj0nSVV1n0q55HLeIq3DAaOJFw4TMExmR5ag4BXZWYFk7EVc
	 feFXvV/PYUwS5a+hfkmyf7woZIHyWnCkFTlDj2I91tvUZx0HBkAAvK3VFAy+ENoa9objJ
	 yHtk1pfEbDczqnEyXiPm9WZZNhbJmbEwu/xGVxv7Acnm3eBB/3EOztxgtbFzQS5whBJrL
	 mIcygBtzqZOBVaORybrhIeGwyQFrT368YG64VCdECIsZUtXPar5xBZnAihydej4YvLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822616;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8gGOBxB6f6ITArmlLkW+f+wGbqLq5rERF5CnhGRBeq4=;
	b=b4CNyCYW/w1MCcEPWcJ8Ai1FCI8AxrAZ2WDPu+Hv3tXsaJomNPxJjUEuAJ8jLhWWvryp
	 dYbq28Yf4WUhJ3203PbL7g8SolvMhzA7xSakgTvhCq25VqNZihvBsEtCxVCBRBBX1tkWK
	 MU2gYKqki0CFQTI/rvm8aqByxMxAQgL72RNgdxJBjgQyXePD8+/hu1EvcGY0bzlwbtvKK
	 n43co63eZXts84nLwW7WyXJWQl133Bxn02Ju/V6IUfQ8BkAQeV6/okEIUOiRH4DYsogmX
	 gLJm1s/FMtBYTKCiUQDKvn7bXsI8zMJ1mGbfI/OriUfRmJZkbPM3BSW+1oJiFsZstaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6AAu5tu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E38606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 13:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6AAu5tu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215641F00936;
	Wed,  9 Dec 2026 13:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796822616;
	bh=8gGOBxB6f6ITArmlLkW+f+wGbqLq5rERF5CnhGRBeq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a6AAu5tu0ubY6B/LyYmACopKTUKR+fUSXKOE4aa84al4vf61itEYr5rjdGxoNAV8n
	 sreZeI/zN1fplVCAsBSmk/NAYKv9tayTUlakxSQZF3V7fr3WjAjq7wt+1/qB++WTX1
	 L4IaCLr5GzQSmLig/j0JOaeZDVSTvwxjr67BxutQZquykmsOULYdcsFKBKuKtLQOXO
	 /slVA90W2tmF3uBWsjv0oMpCetRmGA6t6k8pGFxqrZrzNjKf4bsym4f8E/YaUVdKZg
	 U+0dO88/sjamEPQoYCnWWWfBTr+/fdyKjyBjb5KZNp6VMZjNaHX3DFUyF/H504M9rk
	 kMdMJkcfph3Ww==
Message-ID: <sashiko-outbox-258802@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/rxe: hold req_pkts lock in get_req() to fix
 data race
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?w5ZtZXIgTWV0ZSBLYXlh?= <omermetekaya0@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209131052.1265957-1-omermetekaya0@gmail.com>
References: <20261209131052.1265957-1-omermetekaya0@gmail.com>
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
Date: Wed, 09 Dec 2026 13:23:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: redundant req_pkts.lock spin_lock_irqsave in
  get_req()
--

commit b9cada906b79f4489ab2176152ad8736bdbaa274
Author: =C3=96mer Mete Kaya <omermetekaya0@gmail.com>

RDMA/rxe: hold req_pkts lock in get_req() to fix data race

This patch wraps the skb_peek() call on qp->req_pkts in get_req() with
spin_lock_irqsave(&qp->req_pkts.lock, flags) to fix a KCSAN data race
against rxe_resp_queue_pkt().

> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw=
/rxe/rxe_resp.c
> index b456bfbd53e75..1e6622ce21586 100644
> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> @@ -58,13 +58,17 @@ static inline enum resp_states get_req(struct rxe_qp =
*qp,
>  				       struct rxe_pkt_info **pkt_p)
>  {
>  	struct sk_buff *skb;
> +	unsigned long flags;
> =20
> +	spin_lock_irqsave(&qp->req_pkts.lock, flags);
>  	skb =3D skb_peek(&qp->req_pkts);
> +	if (skb)
> +		*pkt_p =3D SKB_TO_PKT(skb);
> +	spin_unlock_irqrestore(&qp->req_pkts.lock, flags);
> +
>  	if (!skb)
>  		return RESPST_EXIT;
> =20
> -	*pkt_p =3D SKB_TO_PKT(skb);
> -
>  	return (qp->resp.res) ? RESPST_READ_REPLY : RESPST_CHK_PSN;
>  }

[Severity: Medium]
Does taking qp->req_pkts.lock in get_req() add redundant lock contention on
the responder hot path?

get_req() now takes qp->req_pkts.lock on every rxe_receiver() iteration,
while cleanup() takes it again via skb_dequeue(&qp->req_pkts).  This doubles
consumer-side lock acquisitions per request (plus one on empty-queue exit)
and contends with rxe_resp_queue_pkt() in softirq context.

For multi-MTU RDMA reads, read_reply() leaves the request skb on qp->req_pk=
ts
and returns RESPST_DONE while res->read.resid > 0, so get_req() re-acquires
qp->req_pkts.lock on every reply fragment instead of once per read.

Could get_req() dequeue the skb once via skb_dequeue(&qp->req_pkts) and cac=
he
it in qp->resp (as rxe_completer() does for resp_pkts), releasing it in
cleanup() and drain_req_pkts(), to stay race-free without the extra locking?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209131052.1265=
957-1-omermetekaya0@gmail.com?part=3D1
