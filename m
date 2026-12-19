Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797707816;
	b=InfebgUaML9xUXz+z2Rokpba6e4BEDrcfx8OacAY5s6f5+xtwy312rHNE8hHiYXN3EQa
	 nalVr0EdJXhjSgr5ctr4qh3HPFsrHwtdVawEGRMhjIArwPKyFZSnX3oj2h+SsmLUYs6KM
	 nLshiTxQchlnDikpjjxlv/ickWEmsb8nx3DHQeeVeoeivYgBF0ULC3te0VnlDlVRoCQz1
	 td8hoQ1g01G1I00OrirPM5AhQoWKyDA4zLcQchIxvfpjQWxLf6HlA6zkCDw25/wSyZM1a
	 2mKxn6G0YhWhatzSxh2lQB1KfY8D1vd/UBPzbCDz/CuerKYKOfViwa4v65iMzilQxCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797707816;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XvPZQf+Zy+fA5JsKQX43iR8JN3YrqdDHKfGYCs03giM=;
	b=tOHsHs6xAgGs2M1nSJJJqNNPldgnzXuSUCHGvYSjsgn0VmHfLWgeqUraXgrylleE0E66
	 4bqANuEEkpiJjFgzMyr4rG5ijyfTsSVXlFtw7qgxoNJ8fEm838q3yjqt4nHwQcX+N71t3
	 hNzUJdMIcd6+fjik5f+0ufH5wfDoMN80smI48jOvNiy8UxT6PHh+dAZyByE1+iu7RL26m
	 h3PyYS5o2r2UuVZvybzE6Qr+fjzC8BPIdBvE2Avtas3ny84CwuDuipi/UlWmG9HuHEhOw
	 tfZtqkkhy/qiIE5TfIcw0ILxkdByOixka/ZPZWf34aLtNT/7prPnDcGq4NLZBuQtRVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuveDsQY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021FC606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 19:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QuveDsQY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A53D1F000D9;
	Sat, 19 Dec 2026 19:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797707815;
	bh=XvPZQf+Zy+fA5JsKQX43iR8JN3YrqdDHKfGYCs03giM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=QuveDsQYjHPaw1fMjsTAngktl8sX+gewAU160kywUZQWtub+5UcCFaQ2epdbEWD2Y
	 3bl60Jypv9v+WfwzVWT00p76bne1vgm1z6JcdUDylzHOhaOVPcJrMhOgNZOpXNryC1
	 QvKGtfUmPAI9AjiidKUSJz/RZCdSlPdK3+PVTHxOWoa//e5QzrybjFyYsm8yhR/ONm
	 QMx+KYZqwCz2YIsUI+qMCAmtg8ZQV0bapsKVgmnqGn2lQSeyTWoEdEtlgLHnGobWiE
	 64EpB8G3mmwWSrm7vS3oB/lRfnpPo6Xd1OVj82fT4ObdNi6+Qog4ZbOTnPKycZPiAc
	 hrVlDQqxOSOVg==
Message-ID: <sashiko-outbox-279780@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] RDMA/rxe: Complete over-length SENDs with
 IB_WC_LOC_LEN_ERR
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vangelis Tasoulas" <vangelis@tasoulas.net>, linux-rdma@vger.kernel.org
In-Reply-To: <20261219190033.1659786-4-vangelis@tasoulas.net>
References: <20261219190033.1659786-1-vangelis@tasoulas.net>
 <20261219190033.1659786-4-vangelis@tasoulas.net>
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
Date: Sat, 19 Dec 2026 19:16:55 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] RDMA/rxe: max msg size check in rxe_requester() breaks UD
  C10-93.1.1 handling
- [Medium] RDMA/rxe: rxe_requester() max msg check misses u32 wrap and
  dma.resid bypass
- [Medium] RDMA/rxe: length check before rxe_wqe_is_fenced() breaks
  fence ordering
--

commit 2b71a0d2463199d9374261d44ac6014bb3bcdeca
Author: Vangelis Tasoulas <vangelis@tasoulas.net>

RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR

This commit adds a check in rxe_requester() to fail send WQEs whose
dma.length exceeds RXE_PORT_MAX_MSG_SZ with IB_WC_LOC_LEN_ERR and
transition the QP to the error state.

> diff --git a/drivers/infiniband/sw/rxe/rxe_req.c b/drivers/infiniband/sw/=
rxe/rxe_req.c
> index add15708dc29e..5a79c1dd3a496 100644
> --- a/drivers/infiniband/sw/rxe/rxe_req.c
> +++ b/drivers/infiniband/sw/rxe/rxe_req.c
> @@ -782,6 +782,18 @@ int rxe_requester(struct rxe_qp *qp)
>  		goto err;
>  	}
> =20
> +	/* A length sum past the port's maximum message size is a Local
> +	 * Length Error (IBTA spec 11.6.2): complete the wqe with
> +	 * IB_WC_LOC_LEN_ERR and let the error path place the QP in the
> +	 * error state, so the wqes behind it flush (Table 83).
> +	 */
> +	if (unlikely(wqe->dma.length > RXE_PORT_MAX_MSG_SZ)) {
> +		rxe_dbg_qp(qp,
> +			   "message length exceeds the port maximum (local length error)\n");
> +		wqe->status =3D IB_WC_LOC_LEN_ERR;
> +		goto err;
> +	}

[Severity: Medium]
Does this break IBTA C10-93.1.1 handling for user-space UD QPs?

Later in rxe_requester(), when payload exceeds the port MTU on an
IB_QPT_UD QP, the driver intentionally emits no packets and completes
the WQE with IB_WC_SUCCESS without transitioning the QP to error.
Because user QPs bypass validate_send_wr() in rxe_post_send(), a UD
SEND larger than RXE_PORT_MAX_MSG_SZ now hits this check first, fails
with IB_WC_LOC_LEN_ERR, and moves the QP to IB_QPS_ERR, flushing
subsequent WQEs.  Should IB_QPT_UD be excluded here?

[Severity: Medium]
Is checking only wqe->dma.length sufficient when the WQE comes from a
user-mapped SQ ring?

In struct rxe_dma_info, length and resid are independent 32-bit fields,
and downstream code (init_req_packet(), update_wqe_psn(), and
finish_packet()) consumes wqe->dma.resid rather than wqe->dma.length.
A user WQE with wqe->dma.length <=3D RXE_PORT_MAX_MSG_SZ and a forged
wqe->dma.resid near U32_MAX bypasses this check, emits an oversized
RETH length on RDMA READ, and overflows 32-bit arithmetic in
update_wqe_psn(), corrupting wqe->last_psn and qp->req.psn.

Multiple SGEs summing to 4 GiB or more can also wrap 32-bit
wqe->dma.length and evade IB_WC_LOC_LEN_ERR unless the SGE lengths are
summed in 64-bit arithmetic.  In addition, wqe->dma.resid >
wqe->dma.length underflows unsigned arithmetic in req_retry() on RC
RDMA READ retry, corrupting wqe->iova.

> =20
>  	if (rxe_wqe_is_fenced(qp, wqe)) {
>  		qp->req.wait_fence =3D 1;
>  		goto exit;

[Severity: Medium]
Can placing the length check before rxe_wqe_is_fenced() break fence
ordering on RC QPs?

If a valid RDMA READ or ATOMIC WQE is still in flight when a fenced
over-length SEND is fetched, jumping to err: calls rxe_qp_error()
before the fence clears.  rxe_completer() then discards the pending
responses and flush_send_queue() completes the earlier valid WQE with
IB_WC_WR_FLUSH_ERR ahead of the fenced WQE's IB_WC_LOC_LEN_ERR,
violating IBA 10.8.3.3.  Moving the length check after
rxe_wqe_is_fenced() would preserve fence ordering.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219190033.1659=
786-1-vangelis@tasoulas.net?part=3D3
