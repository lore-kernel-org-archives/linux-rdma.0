Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290559;
	b=3L8kXnTXAkI95UjDzM4yfxl9ZPouL0PEcwJHi2icMRysQBXDLwVt2Ob8fgxOEcC28C52
	 kZPWvYV4Pkkiin5sb3PycA3gnGsM64fiA6j9nbij3OBQlpxRV4yswpwBaG+koYJqG6/3Q
	 q76ltLOdOzljpDlfI1B3x3oYxDTCvHgJp7RVy4hGa/n3UTQ9jETAWPFbq3eDOdylOqu6L
	 SaBliKYVZ5pSuF0GV1a6cfTepFoO5uH4gfiBl8q1Jswy8yH9aYBniEKkXY0B98hsB2Gj6
	 LQ+U9FTxfU67Ss88+VVMAA0f/QE0QPp5DScIqIGObPi5dpvnfEFoAsHYwFEinIwm3bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290559;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VrqEtSrEmzk2oDNqDv68m5GCp0VISxzF00mE+//2Kmw=;
	b=c4LQTDb0b1laOWIoz0mUmZE1hB3Q2ggmGB1nAsoZDGEPSh3Dchp8+uodi6//Khl3XLbl
	 GnlyqJcssmBukwxHLUMmi/lsuZyYs+haZbAQHEifJisoZV9YXq6uZh4SX3dgjELGesmg9
	 2aD9xBNGzIb+3eUQY/uqFupFoB4EThEUMJtfEO5IAT1Ofq3xzp0tDsWX880JeMGMpUamI
	 xuJghQIf8BCmbMme2/9CC9peBaGdNrLzQBy0P4q0Ukw9yj18nIyMa9/9T2DcOq72O6rb1
	 fY+FHej+WiMvtrZ8hzR/IIrJ70PAjoxyAXPq3NnflW0x2a5m4uwll7AEpJkmwHAgfpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcCZNnOu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCC5606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 26 Dec 2026 13:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mcCZNnOu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D6CB1F000D9;
	Sat, 26 Dec 2026 13:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798290558;
	bh=VrqEtSrEmzk2oDNqDv68m5GCp0VISxzF00mE+//2Kmw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mcCZNnOutJnTCeT7/s6ZQ015OW3O8gWviDfAvORFZ+fR6Y6UD4ahp06oHPDuVSh9q
	 yErSDLwUtC0/ZOUwmW+20nDAQGzVHjEhxclyFsqVmYqmt1KSFVJcd8klx3EBafbJBY
	 1xydREkgN7jAwMFFgIBG390SEpXV5qfmvsVc7uAAhxUaabeibL3tO664Fudk6v1Asv
	 ACIsKnh7HRHwBz//uKqCIJXDQfXlDbMuznigHj4Kglx1PdKmnSevAhw/yYJN7lnEIY
	 ecfx3S+oGgH7ebD/jOASIh2rQ9TMgkknTeQTVO9YDff96Hyt0qFqarhQECb9TRt7tc
	 5Vfchll2XxDpQ==
Message-ID: <sashiko-outbox-288953@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] RDMA/rxe: Respect WC statuses when flushing SEND
 WQEs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261226-b4-rxe-send-queue-errors-v3-1-9ea40b0f9b97@tasoulas.net>
References: <20261226-b4-rxe-send-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net>
 <20261226-b4-rxe-send-queue-errors-v3-1-9ea40b0f9b97@tasoulas.net>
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
Date: Sat, 26 Dec 2026 13:09:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/rxe: flush_send_queue() emits non-flush error after
  WR_FLUSH_ERR
--

commit 0d339e97941821a85d1d673913992261fbd3212e
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

RDMA/rxe: Respect WC statuses when flushing SEND WQEs

This commit updates flush_send_queue() and flush_send_wqe() to preserve
the status of the first SEND WQE in wqe_state_error during a QP error
flush instead of overwriting it with IB_WC_WR_FLUSH_ERR.

> diff --git a/drivers/infiniband/sw/rxe/rxe_comp.c b/drivers/infiniband/sw=
/rxe/rxe_comp.c
> index 2021e7301c8a9..6213c500a6cf7 100644
> --- a/drivers/infiniband/sw/rxe/rxe_comp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_comp.c

[ ... ]

> @@ -664,7 +667,35 @@ static void flush_send_queue(struct rxe_qp *qp, bool=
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
> +			/* The first WQE in flush order in the error
> +			 * state keeps the status the requester
> +			 * assigned it; all other uncompleted WQEs
> +			 * flush with IB_WC_WR_FLUSH_ERR (IBTA spec
> +			 * C10-142, Table 95). This includes earlier
> +			 * WQEs waiting for an ACK: they only have
> +			 * to complete in-order and before the
> +			 * errored WQE (C9-209).
> +			 */
> +			if (!seen_error && state =3D=3D wqe_state_error) {
> +				enum ib_wc_status wqe_status =3D
> +					READ_ONCE(wqe->status);
> +
> +				if (wqe_status !=3D IB_WC_SUCCESS) {
> +					status =3D wqe_status;
> +					seen_error =3D true;
> +				}
> +			}
> +
> +			err =3D flush_send_wqe(qp, wqe, status);

[Severity: Medium]
Can this emit a non-flush error status after IB_WC_WR_FLUSH_ERR and
misreport already-completed local operations?

When a pipelined RC QP has an earlier WQE waiting for an ACK and a later
WQE fails locally in rxe_requester() (e.g. bad LKEY), rxe_requester()
calls rxe_qp_error() immediately.  rxe_completer() then discards queued
ACKs in drain_resp_pkts() and flushes the SQ, bypassing COMPST_ERROR.

Because seen_error stays false until the loop reaches wqe_state_error,
the earlier WQE flushes with IB_WC_WR_FLUSH_ERR before the failing WQE
reports IB_WC_LOC_PROT_ERR.  ULPs that treat IB_WC_WR_FLUSH_ERR as
terminal or inspect the first error CQE see an illegal completion order.

Any unfenced IB_WR_REG_MR or IB_WR_BIND_MW posted between them has
already mutated MR/MW state in rxe_do_local_ops() (wqe_state_done), so
flushing it as IB_WC_WR_FLUSH_ERR leaves caller MR/MW tracking out of
sync.

Before 98e891b5e4d9 ("RDMA/rxe: Remove qp->req.state"), rxe_requester()
halted only the requester so rxe_completer() could finish prior WQEs in
order and move the QP to error at get_wqe() -> COMPST_ERROR.  Halting
only the requester on local errors would preserve C9-209/C9-214 ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-b4-rxe-sen=
d-queue-errors-v3-0-9ea40b0f9b97@tasoulas.net?part=3D1
