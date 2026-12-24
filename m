Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137805;
	b=rrG8SU4Pz2F/MlD6tTiCI35vPBqzzVZEBddxy4/V8syMrntBuJ+aVQTHXlO8LbChfhqs
	 UFpsJytqzP78Lil3qinbepyFsi/cs/FlsKLuDPXq/N7g+H9whhqoj3rAmfFfp5dTGOKe0
	 4PzLn8KfFFB1AT/5LlRL9Dsbj/FPr6lktBHFZG+s58rrTaLYE/KNuCd5Txnnr5cyBSMEJ
	 6OU5uAp3KlTA2sJ5tvEJeOP3lIUvw9pCYaT2IV+MgYuPn8Q8k6z8sIXZe5+JA/tBPxeB+
	 SYkpiURhbnFCOrtbHKjI3HcqGkkM7GSR245tP5LADRLZrt7HzOthnKykSz5zqb+2u6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137805;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MaZKHEFdJoKA0OAtACoEq32GI2yf91lvcWtVpEv3Lpk=;
	b=T2HIfqMOGujc1npEM0xBM0yQ3+pgzj+dUk5wIU2W124uEAlYgcbSIjY0BvTl2mCbzntZ
	 e1VGPaRyxlRO+4JU2IgvnmRi5NZ5moiY3bb9PTPXvi+I8U7/6f7erAmd9ke/IwFTODXAB
	 F/M64fiqGOERiBUanzn3SiY2CHlG31k4RxVZST3visdLgSR2yOGLHc4Xnm0WzbNKWpI1k
	 ugXtHdXC2FJ4O5tovqpuRe81NefSGXNle3OP+VOhP4+MxcoEg2B0xmXYB9eYOwTmULup5
	 PZytRqQtOWLuFK4Fao7xl+I1WyQv2W6LEcmmTyMca3ve5VdhLU4nfoM+FmLa9MrEDow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQFFIxfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86618606A683
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 18:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lQFFIxfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B601F000D9;
	Thu, 24 Dec 2026 18:43:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798137805;
	bh=MaZKHEFdJoKA0OAtACoEq32GI2yf91lvcWtVpEv3Lpk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lQFFIxfNLWHXWwQg9PcmgdcAnWfqPPTWjPnbKy/W6XYTa/2lQjWwVSAGvbmdnF8zC
	 C2Aewm56gWknkPlXUNCbmuNJwhGcvYTg+SlJhsoGn4KyP3jn/NmL+AUul1Jlr7xE30
	 jtYqT3DWguN17jch8biWzJ7yRsC6ntxAR/tyecVkg01HC5j5LLpdpwMigmPXrgiWka
	 4z3mhyr9pAkUmbIwi4RCKqjCtOvNDUXwBumko6Pd0sG1lUqxZwQKfrhZk3qNH6vHjV
	 66UKBZkbjEz/UG+0gLWWYbS8HxMmA17tE2xVFCVu97sjFTOYRv0cNW1AXHcxSuu8El
	 VRkWH/gUt8iAQ==
Message-ID: <sashiko-outbox-287601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] RDMA/rxe: Respect WC statuses when flushing SEND
 WQEs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
 <20261224-b4-rxe-send-queue-errors-v2-1-1f7e227d54ba@tasoulas.net>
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
Date: Thu, 24 Dec 2026 18:43:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/rxe: out-of-order error after WR_FLUSH_ERR in
  flush_send_queue()
- [Low] RDMA/rxe: missing READ_ONCE() on user-mapped wqe->status in
  flush_send_queue()
--

commit f7bb277fde373683da41e74a1c3ef61130d56c7a
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

RDMA/rxe: Respect WC statuses when flushing SEND WQEs

This commit updates flush_send_queue() and flush_send_wqe() to preserve
the work completion status assigned by rxe_requester() for the first
SEND WQE in wqe_state_error, while flushing all other uncompleted WQEs
with IB_WC_WR_FLUSH_ERR.

> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw=
/rxe/rxe_comp.c
> index 2021e7301c8a9..2477159179e85 100644
> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c

[ ... ]

> @@ -664,7 +667,31 @@ static void flush_send_queue(struct rxe_qp *qp, bool=
 notify)
> =20
>  	while ((wqe =3D queue_head(q, q->type))) {
>  		if (notify) {
> -			err =3D flush_send_wqe(qp, wqe);
> +			enum ib_wc_status status =3D IB_WC_WR_FLUSH_ERR;
> +
> +			/* The requester publishes the status before
> +			 * releasing the state in
> +			 * rxe_req_writeback_wqe(); acquiring on the
> +			 * state makes that status visible here.
> +			 */
> +			state =3D smp_load_acquire(&wqe->state);
> +
> +			/* The first wqe in flush order in the error
> +			 * state keeps the status the requester
> +			 * assigned it; all other uncompleted wqes
> +			 * flush with IB_WC_WR_FLUSH_ERR (IBTA spec
> +			 * 11.6.2, Table 83).
> +			 */
> +			if (!seen_error && state =3D=3D wqe_state_error) {
> +				enum ib_wc_status wqe_status =3D wqe->status;

[Severity: Low]
Should wqe->status be read with READ_ONCE() here?

For user QPs, rxe_init_sq() maps qp->sq.queue->buf read-write into
userspace, while rxe_req_writeback_wqe() writes shared->status with
WRITE_ONCE().  Without READ_ONCE(), this is a KCSAN data race and the
compiler can reload wqe->status after the IB_WC_SUCCESS check below.

If userspace modifies the slot concurrently (especially with
flush_send_wqe() inlined), the check can be bypassed and the flush can
emit IB_WC_SUCCESS.

> +
> +				if (wqe_status !=3D IB_WC_SUCCESS) {
> +					status =3D wqe_status;
> +					seen_error =3D true;
> +				}
> +			}

[Severity: Medium]
Can this emit a non-flush error completion after IB_WC_WR_FLUSH_ERR on
a pipelined RC QP?

When WQE 0 is in flight in wqe_state_pending, rxe_requester() can
advance to WQE 1, hit a local error (such as a bad LKEY in
finish_packet()), mark WQE 1 as wqe_state_error, and immediately call
rxe_qp_error(qp).

rxe_completer() then sees IB_QPS_ERR, drops queued response packets for
WQE 0 in drain_resp_pkts(), and enters flush_send_queue(), bypassing the
in-order get_wqe() -> COMPST_ERROR path.

In flush_send_queue(), WQE 0 is flushed with IB_WC_WR_FLUSH_ERR while
seen_error stays false, so the next iteration emits WQE 1's error status
after IB_WC_WR_FLUSH_ERR.

This breaks Send Queue FIFO completion ordering for ULPs and
applications that expect in-order completions before the QP error
transition or treat IB_WC_WR_FLUSH_ERR as terminal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-b4-rxe-sen=
d-queue-errors-v2-0-1f7e227d54ba@tasoulas.net?part=3D1
