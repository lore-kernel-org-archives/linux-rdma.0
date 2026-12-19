Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707534;
	b=EZi4Yo9ogseICkIUBOOqTkA36hNrf0H93Nd2hjB5MjNCKN87wmymgYr+mRBviOnPEkkB
	 7/AWspePsDonwz+8pQTqd+XBG/AYQYiseupwXF+FwfbbDn3VxgpJrowqWw+NZn+B6Tc4k
	 98wLfMBRVpEd2hzKMBw11UuJmgMyyYGVNkWQpJpBsjZM4FqY95Op45ESs7+y1O1NJeakf
	 eAiWYKKrSUE7k3rqZA8m0awFVu2dOyLxUHyEwV+bwq1IHfShaqJwH3JUOk+bXnBwo4FWn
	 cJdKrYGjJJZHz+74ZJkaqc+lEX5XE2kTs4uaDYaW+i0HiYIzVsVgbV1u1YSL2syCNFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707534;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FIbXcZ82sE1+unx+5CdUHrkqTbS9dqnDOw861hTiBbc=;
	b=f/DdtBsTt3LDLv/zqcczU3ghNirtlv6MhPxDAqTtTu/4Stuxw87gc2sGBeSeYZwPUMhj
	 x5N7r6ABtOzdu8T6xPGvZoickUjelun2v2OVHm0LYZIAs80y0a+hhsZ84ZeMiGTLiRKdf
	 GMg5UP3BphcT3uduYT9P+Sp0lx9clarmb6jbyKdbOP3XuApwclWDxdcmC5m28fLjcBplg
	 +CmqYpqdosAsNknnDuCjrOokD5/e8Rkz30qggF6fSOWWVTeQ96zhMhMGgcti0HHEshHH0
	 oPhYIyR4wzK+nPSq/QzY5gvglQzyV8urxcuP0ga+XJSaoK9uuLSwnUVVGjlptdQvt8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4GLmnbS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02233606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:12:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G4GLmnbS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB46F1F000D9;
	Sat, 19 Dec 2026 19:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707533;
	bh=FIbXcZ82sE1+unx+5CdUHrkqTbS9dqnDOw861hTiBbc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=G4GLmnbSH4jqHYe5OA5oY8Bto9n8nS+t69Oe+/vhrx8t+6GJ+cmduG0loufsMTNI8
	 8p34wy02sj+jhyyCa7o8jp9IlhnTjhLsC6nDP13+UoO8FvRuRoD1A2MqR5LLs+YD+a
	 p8i2XAB+xz7Pc4E50I7xi9yuW+L5w1w2YiyPwY2pIYc4riz87siXjbryBhfvEV9y6P
	 JICLXZMOpjthsVGaT7FJhYmv3r6+4mCzpKOGPp4xkbjgkYrF2D2zkaCMUem0JyuU+V
	 GvVl3FXEC38PiJc85yl/N5UO+zfTYsQRtnjLIQIi6n3LWITJFPLEbnVs8xh4QQVIpO
	 2YedIGToY6TQA==
Message-ID: <sashiko-outbox-279779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] RDMA/rxe: Respect WC statuses when flushing SEND
 WQEs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>, linux-rdma@vger.kernel.org
In-Reply-To: <20261219190033.1659786-2-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-2-vangelis@tasoulas.net>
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
Date: Sat, 19 Dec 2026 19:12:13 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] RDMA/rxe: out-of-order error after WR_FLUSH_ERR in
  flush_send_queue()
- [Low] RDMA/rxe: plain double-fetch reads of user SQ ring in
  flush_send_queue()
- [Low] RDMA/rxe: commit message and comment contradict
  flush_send_queue()
- [Low] RDMA/rxe: missing Fixes trailer for commit 98e891b5e4d9
--

commit ed64e4a6264daabb3ed36c6c8fb20e8c286e0e7e
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

> RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>
> flush_send_wqe() completes every SEND WQE it drains with
> IB_WC_WR_FLUSH_ERR, including the WQE the error actually occurred
> in. By the time the flush runs, rxe_requester() has already
> given that WQE its own status but the flush overwrites it.
>
> The IBTA spec requires the work request in which a send-queue error
> occurred to be completed with that error, and only the requests
> behind it to flush with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2,
> Table 83, C10-142). Keep the status of the first WQE in flush order
> that carries one, and flush the rest.
>
> Tested in this patch series: a verbs test that posts
> a failing SEND WQE (bad LKEY) followed by a second good SEND WQE, now
> sees the failing WQE complete with the status (IB_WC_LOC_PROT_ERR) the
> request path gave it rather than IB_WC_WR_FLUSH_ERR, and the QP moves
> to the error state. The second SEND WQE is flushed with the expected
> IB_WC_WR_FLUSH_ERR status.
>
> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>

[Severity: Low]
This fixes a regression introduced by commit 98e891b5e4d9 ("RDMA/rxe: Remove
qp->req.state"), which changed rxe_requester() to transition qp->attr.qp_st=
ate
to IB_QPS_ERR directly on error so rxe_completer() began entering
flush_send_queue() before get_wqe() could report the error status.  Should
this include:

  Fixes: 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state")

> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw=
/rxe/rxe_comp.c
> index 2021e7301c8a9..744baa3154393 100644
> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c

[ ... ]

> @@ -664,7 +665,21 @@ static void flush_send_queue(struct rxe_qp *qp, bool=
 notify)
> =20
>  	while ((wqe =3D queue_head(q, q->type))) {
>  		if (notify) {
> -			err =3D flush_send_wqe(qp, wqe);
> +			enum ib_wc_status status =3D IB_WC_WR_FLUSH_ERR;
> +
> +			/* The wqe the error occurred in keeps the status
> +			 * the requester wrote it; the wqes behind it flush
> +			 * with IB_WC_WR_FLUSH_ERR (IBTA spec 11.6.2, Table 83).
> +			 * Only the requester sets wqe_state_error, and only
> +			 * after writing the status, so status is trusted
> +			 * only when state is wqe_state_error.
> +			 */
> +			if (wqe->state =3D=3D wqe_state_error &&
> +			    wqe->status !=3D IB_WC_SUCCESS) {
> +				status =3D wqe->status;
> +			}
> +
> +			err =3D flush_send_wqe(qp, wqe, status);

[Severity: Medium]
Can flush_send_queue() emit a non-flush error completion after an earlier
IB_WC_WR_FLUSH_ERR on a pipelined RC QP?

When WQE 0 is still in flight in wqe_state_pending and rxe_requester() hits=
 a
local error on WQE 1 (such as a bad LKEY), rxe_requester() marks WQE 1
wqe_state_error and calls rxe_qp_error(qp) immediately.  In the same
rxe_sender() call, rxe_completer() sees IB_QPS_ERR and enters
flush_send_queue(), bypassing get_wqe() and COMPST_ERROR.

Because flush_send_queue() checks each slot independently from the consumer
head, WQE 0 completes with IB_WC_WR_FLUSH_ERR followed by WQE 1 completing
with IB_WC_LOC_PROT_ERR.  That violates the IBTA 11.6.2 completion ordering
for consumers that treat IB_WC_WR_FLUSH_ERR as terminal.

[Severity: Low]
Is there a data race and double-fetch on wqe->state and wqe->status for user
QPs?

For user QPs, rxe_init_sq() maps qp->sq.queue->buf read-write into userspac=
e,
so qp->state_lock does not serialize against userspace writes.  The plain l=
oad
of wqe->state lacks smp_load_acquire(), and reading wqe->status twice lets
userspace change it to IB_WC_SUCCESS between the check and the assignment.

Reading wqe->state with smp_load_acquire() and wqe->status once with
READ_ONCE() into a local variable (or storing the failing status in
kernel-private QP state) would avoid the double-fetch.

[Severity: Low]
Do the commit message and this comment match the implementation?

The commit message says to keep the status of the first WQE in flush order
that carries one and flush the rest, but the loop does not track whether an
error WQE has already been seen.

The comment also says only the requester sets wqe_state_error so wqe->status
is trusted, which does not hold when qp->sq.queue->buf is mmap'd writable
into userspace.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219190033.1659=
786-1-vangelis@tasoulas.net?part=3D1
