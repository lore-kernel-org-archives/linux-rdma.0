Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798819240;
	b=Gzq6piiaKKKBzulXcQe90c1b59VymChrmZgb0GmMGY38fxhtA80fBfy2+F1OIiF9eB7A
	 x4k+A+xZMjPZA5+ElipfTkuptVXv4FSOe7qORw4VLIbc/vmkVRXz820hnLgv77wabvMi4
	 0KlB2PzaDZsieYz03Ds4JEQSlcVMMupyzkgPfq6S44lSgU42t4fOysmV5MiGYETbCRSQw
	 mytrxlee84hMawtTxrgt89hBQ30JScOprZVp4j8DS6tqIbLbY9KCdShHNQkz2iGK4b8rY
	 Yi3zAgDvA/BdZQ05lbQSSvQFmOpf+ro09FP/sSHl9ZDnTi8PuxafYxbeMssmlPhy/Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798819240;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qwx2p7BCEDFCRZWgmTlqLnnRdDbTpA83u5Z0aDAp02k=;
	b=P4Ztn520yrbvjwjhnjxCFcRN9q/mTA/zLVQNaecUS//S0WBgVTMETYOhki4vEC/t8m3/
	 cSEmxbdh6G8zzLPFQYvIu+K63pJc0e9PncnDE0YbpZryDsS7mzgHYK0HXm0Az67HgTYTW
	 jvU9XKnhjWZuVP5djhuAedMxGc3DgH2i5gxElk1tpTj8ISrCamo+S+AH9Hu54J6I1WnCR
	 yp4ObIVeAY4CPNOJKY3PqCZJTO+wzSv5blKhAuDZf/f0t5JnuULFwmm7xOp5yOUNmwW7y
	 /bTRUMqNmu2PyJytIlKgTUta0tR1pkiYuHRfzPZi/QdWR8qyF3mnLas/tGaChkoO57g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alOE76r6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E82606A31F
	for <linux-rdma@vger.kernel.org>; Fri,  1 Jan 2027 16:00:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=alOE76r6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51BB31F000C4;
	Fri,  1 Jan 2027 16:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798819239;
	bh=qwx2p7BCEDFCRZWgmTlqLnnRdDbTpA83u5Z0aDAp02k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=alOE76r6sW/9FhVgbVRqxYTZ9RT4PAi8RtpB5gHhFhuEqWudLYbGBuMCamKPBS3iz
	 tUJrwvfeF52iFMradFJTvVOk0oVaql/8gont1V/AKIyR+Us/n4YY3UZCAOtx63JOCI
	 QVzhMNnZ0Pb9CxvsR0hR3UMzYRiC8ath0ko5Rwzh40NcE4kqgK6cUn8E9F7wLv89MP
	 U8xprlo5OYBmJxT9pHxswjy2Sb24qMdA+7yVQ32xmNT9AOKlFslq0E1/kIonHrwvSk
	 8IQoPypcLNcWdpRwj1XZbPUlXgVeuu2bJ6Ip29vjYieLU6egmqetGWiA01PN/s4luz
	 eQY7xPkEvCN8A==
Message-ID: <sashiko-outbox-294838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/siw: use smp_store_release() when freeing RQE in
 siw_rqe_get()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
References: <179881814711.715276.487582801297542677@otcaix.iscas.ac.cn>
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
Date: Fri, 01 Jan 2027 16:00:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/siw: missing smp_load_acquire() in siw_post_receive()
- [Low] RDMA/siw: stale smp_wmb() pairing comment in siw_rqe_get()
--

commit 7338d4e52756dc3c6dd0be917178136814d5f90c
Author: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

RDMA/siw: use smp_store_release() when freeing RQE in siw_rqe_get()

This commit replaces smp_store_mb(rqe->flags, 0) with smp_store_release()
in siw_rqe_get(), and updates siw_post_receive() to check rqe->flags with
READ_ONCE() and mark RQEs valid with smp_store_release().

> diff --git a/drivers/infiniband/sw/siw/siw_verbs.c b/drivers/infiniband/s=
w/siw/siw_verbs.c
> index b1776dca50786..2b50fde604643 100644
> --- a/drivers/infiniband/sw/siw/siw_verbs.c
> +++ b/drivers/infiniband/sw/siw/siw_verbs.c
> @@ -1078,7 +1078,8 @@ int siw_post_receive(struct ib_qp *base_qp, const s=
truct ib_recv_wr *wr,
>  		u32 idx =3D qp->rq_put % qp->attrs.rq_size;
>  		struct siw_rqe *rqe =3D &qp->recvq[idx];
> =20
> -		if (rqe->flags) {
> +		/* Pairs with smp_store_release() in siw_rqe_get(). */
> +		if (READ_ONCE(rqe->flags)) {
>  			siw_dbg_qp(qp, "RQ full\n");
>  			rv =3D -ENOMEM;
>  			break;

[Severity: Medium]
Should this use smp_load_acquire(&rqe->flags) instead of READ_ONCE()?

Under the Linux kernel memory model, a control dependency from READ_ONCE()
only orders WRITE_ONCE() stores, not the plain stores to rqe->id,
rqe->num_sge, and rqe->sge[] that follow.  This leaves a data race with the
plain loads in siw_rqe_get() that can yield torn SGEs or a wrong wr_id.

Using smp_load_acquire(&rqe->flags) here (and updating the pairing comment
in siw_rqe_get()) properly pairs with smp_store_release(&rqe->flags, 0).

> @@ -1092,10 +1093,8 @@ int siw_post_receive(struct ib_qp *base_qp, const =
struct ib_recv_wr *wr,
>  		rqe->num_sge =3D wr->num_sge;
>  		siw_copy_sgl(wr->sg_list, rqe->sge, wr->num_sge);
> =20
> -		/* make sure RQE is completely written before valid */
> -		smp_wmb();
> -
> -		rqe->flags =3D SIW_WQE_VALID;
> +		/* Order RQE writes before valid; pairs with siw_rqe_get(). */
> +		smp_store_release(&rqe->flags, SIW_WQE_VALID);
> =20
>  		qp->rq_put++;
>  		wr =3D wr->next;

[Severity: Low]
This replaces smp_wmb() with smp_store_release(), leaving the pairing
comment in siw_rqe_get() out of date:

drivers/infiniband/sw/siw/siw_qp_rx.c:siw_rqe_get() {
    ...
	/* Pairs with smp_wmb() in siw_post_receive(). */
	if (likely(smp_load_acquire(&rqe->flags) =3D=3D SIW_WQE_VALID)) {
    ...
}

Updating that comment to reference smp_store_release() keeps the barrier
pairing accurate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179881814711.715276=
.487582801297542677@otcaix.iscas.ac.cn?part=3D1
