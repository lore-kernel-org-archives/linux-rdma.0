Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795976517;
	b=34CnYlRNAnQUc2HQiMR0DEbMbAbQRLGn9Ci2adBjN1nLvmleCycZPtU5GZN4njjWmw5f
	 MmtA3GdJrYeN26zG5OxvePG421NicKK19Myup6o2zWqIXHM+eaAlGPQ/pFvZB5SjChWOn
	 yFiHQSm7mOzM1mz/9pEuOarMvz8IMqmbUAAOTmpeSRCV9ueaAz/ubF/TAZwLOEjUbg/Ya
	 nWAEAn8g3khi2YkdjfeTdyHp2kFS+aMZ7rn9IVoargEimJECoBxOyEdKvQdAD4nqrKomW
	 AHo+bBpHPiDGWsSuyvbAtbbBfLwawuyrNZm+gFIK7tHtNKTmk62e3s+nj5PCofwOX0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795976517;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=7D8KXQUV6sC1CiZtvXQUEfWzqIc0jdpOUEEerY9GxM0=;
	b=CRqs1kxMQVAfvTK4IM8AzlcvqOHaveSxp2wv896g4LnxHsFHicIVz6Z4uOHpwd/tuKVk
	 BVgosVyR5rlCAPfgcanf+n6Q0Vt+ol+jfuMdBKn/FAg0FzxN/KlTx7jFCJPpDR/pDxCAK
	 Oi6jJDMocZSFWP8Keid7o59wpYayFbJ/dDhqsVYVgpvgQOUm22I87utXnBjmnzQlopkZI
	 nq+aK9xrMh0ATP44r+xDJAahwL56sv9iMoSg7+igeFjAcDEqcyCjIFV10dGPRoD+U8J0S
	 HwAPDEvP96xPNWkTySM2qA2QZvz6k8WgfWrX9JnrAS2Sc/GgEGAAwSgiEHPar8E+F/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At94IS3b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B3A606A31C
	for <linux-rdma@vger.kernel.org>; Sun, 29 Nov 2026 18:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=At94IS3b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DAD71F00897;
	Sun, 29 Nov 2026 18:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795976516;
	bh=7D8KXQUV6sC1CiZtvXQUEfWzqIc0jdpOUEEerY9GxM0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=At94IS3bpBBjE1hWeDgVwTqqzLiIWfA2fx3v0tMfWSCNnUESjBf1leLTvl6K20/Rd
	 Dz6tKQdjOOcutFdDMGg1wIPABkk2I2OPlwSJCVEje3dVKsIrVYVtxhhRCMXxby0sAw
	 bz4KRuKljuYReY6ahDuQ+08QSpId0FM3gCpPPAjCqEcHDUa5NSh3MPePATdVIAi4uS
	 vKvRiig5Qjk0+NuagXzRR9r/N0Ci947nAX0rcKbolL0ryg/DoAp8TH57q4Bms9+rpr
	 KP/1sEPw9vDGmslPuxBAECabFRymDaz0/6Mh0Xuhn3amK4KKaQxhNACH087Oj3DpDE
	 Q6gxLsN/skBWA==
Message-ID: <sashiko-outbox-239898@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next 4/4] RDMA/bnxt_re: Allow user library to
 request STATIC WQE mode per-QP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvin Xavier" <selvin.xavier@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129232105.358484-5-selvin.xavier@broadcom.com>
References: <20261129232105.358484-1-selvin.xavier@broadcom.com>
 <20261129232105.358484-5-selvin.xavier@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 18:21:56 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/bnxt_re: wrong RQ WQE size in bnxt_re_init_rq_attr() for
  static mode
- [Medium] RDMA/bnxt_re: invalid max_qp_wqes check in
  bnxt_re_init_sq_attr()
--

commit bbcf0cf8e78f812d2c2f6e6894a2f9c446265041
Author: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>

RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP

This commit adds a BNXT_RE_QP_REQ_MASK_WQE_MODE flag and wqe_mode field to
struct bnxt_re_qp_req so userspace can explicitly request static WQE mode
per QP and size the SQ and PSN/MSN table accordingly.

> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniban=
d/hw/bnxt_re/ib_verbs.c
> index 92d8995b58952..6905da9c8f1d6 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c

[ ... ]

> @@ -1598,16 +1602,23 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp=
 *qp,
>  		if (rc)
>  			return rc;
> =20
> -		/* Allocate 128 + 1 more than what's provided */
> -		if (qplqp->wqe_mode !=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> -			diff =3D BNXT_QPLIB_RESERVED_QP_WRS;
> -		sq->max_wqe =3D bnxt_re_init_depth(
> -			init_attr->cap.max_send_wr + diff + 1,
> -			dev_attr->max_qp_wqes + diff + 1, uctx);
> -		if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> -			sq->max_sw_wqe =3D bnxt_qplib_get_depth(sq, qplqp->wqe_mode, true);
> -		else
> +		if (uctx && fixed_que_attr) {
> +			sq->max_wqe =3D ((u64)ureq->sq_slots * bnxt_qplib_get_stride()) /
> +				       sq->wqe_size;
> +			if (!sq->max_wqe || sq->max_wqe > dev_attr->max_qp_wqes)
> +				return -EINVAL;
>  			sq->max_sw_wqe =3D sq->max_wqe;

[Severity: Medium]
Does checking sq->max_wqe > dev_attr->max_qp_wqes reject valid power-of-two
static SQ depths?

In bnxt_re_init_qp_attr(), static fixed_que_attr QPs require sq->max_wqe
(ureq->sq_slots / slots_per_wqe) to be a power of two and allow
ureq->sq_slots up to BNXT_RE_MAX_SQ_SLOTS (65536 slots, or 8192 static
WQEs).  However, bnxt_qplib_get_dev_attr() sets dev_attr->max_qp_wqes to
BNXT_VAR_MAX_WQE - 1 (4351) on variable-WQE devices (Gen P7) and to
sb->max_qp_wr - 1 (one less than a power of two) on static-WQE devices:

drivers/infiniband/hw/bnxt_re/qplib_sp.c:bnxt_qplib_get_dev_attr() {
    ...
	attr->max_qp_wqes =3D le16_to_cpu(sb->max_qp_wr) - 1;
	if (!bnxt_qplib_is_chip_gen_p5_p7(cctx))
		attr->max_qp_wqes -=3D BNXT_QPLIB_RESERVED_QP_WRS;
	/* Adjust for max_qp_wqes for variable wqe */
	if (cctx->modes.wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
		attr->max_qp_wqes =3D BNXT_VAR_MAX_WQE - 1;
    ...
}

As a result, creating a static-WQE QP with sq->max_wqe =3D=3D 8192 on Gen P7
(or sq->max_wqe =3D=3D sb->max_qp_wr on Gen P5) fails with -EINVAL here even
though it passes the BNXT_RE_MAX_SQ_SLOTS check in bnxt_re_init_qp_attr().

[ ... ]

> @@ -1743,15 +1755,52 @@ static int bnxt_re_init_qp_attr(struct bnxt_re_qp=
 *qp, struct bnxt_re_pd *pd,
>  		return qptype;
>  	qplqp->type =3D (u8)qptype;
>  	qplqp->wqe_mode =3D bnxt_re_is_var_size_supported(rdev, uctx);
> +
> +	if (uctx && (ureq->comp_mask & BNXT_RE_QP_REQ_MASK_WQE_MODE)) {
> +		if (ureq->rsvd0)
> +			return -EINVAL;
> +		switch (ureq->wqe_mode) {
> +		case BNXT_RE_QP_REQ_WQE_MODE_DEFAULT:
> +			break;
> +		case BNXT_RE_QP_REQ_WQE_MODE_VARIABLE:
> +			if (!bnxt_re_is_var_size_supported(rdev, uctx))
> +				return -EOPNOTSUPP;
> +			qplqp->wqe_mode =3D BNXT_QPLIB_WQE_MODE_VARIABLE;
> +			break;
> +		case BNXT_RE_QP_REQ_WQE_MODE_STATIC:
> +			if (!fixed_que_attr)
> +				return -EINVAL;
> +			qplqp->wqe_mode =3D BNXT_QPLIB_WQE_MODE_STATIC;
> +			static_req =3D true;
> +			break;

[Severity: High]
When BNXT_RE_QP_REQ_WQE_MODE_STATIC is requested on a variable-WQE device
(Gen P7), does bnxt_re_init_rq_attr() compute a 240-byte rq->wqe_size
instead of the 128-byte static RQ WQE size expected by hardware and
userspace?

On Gen P7, dev_attr->max_qp_sges is up to BNXT_VAR_MAX_SGE (13).  While
bnxt_re_setup_swqe_size() explicitly uses BNXT_STATIC_MAX_SGE (6) for the
SQ when qplqp->wqe_mode is BNXT_QPLIB_WQE_MODE_STATIC,
bnxt_re_init_rq_attr() passes dev_attr->max_qp_sges as max to
bnxt_re_setup_rwqe_size(), which forces rsge =3D max in static mode:

drivers/infiniband/hw/bnxt_re/ib_verbs.c:bnxt_re_setup_rwqe_size() {
	if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_STATIC)
		rsge =3D max;
	return bnxt_re_get_rwqe_size(rsge);
}

This sets rq->wqe_size to 240 bytes (15 slots) instead of 128 bytes (8
slots), whereas bnxt_qplib_create_qp() programs firmware with nsge =3D 6
whenever qp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_STATIC.  bnxt_re_init_user=
_qp()
then calls ib_umem_get_attr_or_va() for PAGE_ALIGN(rq.max_wqe * 240) bytes,
failing QP creation with -EFAULT when userspace allocated 128-byte RQ WQEs
or sizing rq->hwq.depth at 15 slots per WQE while hardware uses 8.  In
addition, cap.max_send_sge, cap.max_recv_sge, and cap.max_inline_data are
still validated only against the variable-WQE device limits rather than
BNXT_STATIC_MAX_SGE (6 SGEs / 96 bytes).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129232105.3584=
84-1-selvin.xavier@broadcom.com?part=3D4
