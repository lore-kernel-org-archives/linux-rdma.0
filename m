Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032278;
	b=GGaP6JpdPqan1n8HGyt9068pBN3hbJGKiMpWMjGnAD4/GlqShvKaeY4PBJeVxrutfuwR
	 eZOoGxODTMZF/m0LozxQgNJ5LBGpPv3fj1fSHh1evtdKnss4kqXVhb4ufxhDeBlo0s8mL
	 /4t8ddOUkiRbcdfBdgLpDgaktTZSj1t7lhxkuQxPhH5dbKD5FrbAseD6WGPv0vSoYT6v8
	 f3QB6fbhcEn98cfTvpnKUDgjOt7hJDn0yZL+5jFQ6OEDYV/fgQswstDzMuHhdKdt/w66Z
	 G1fR54YtkQxZW0a1j7hfwPKP+Af1z9fagTx1EDIi3ZT9z+yc0/Hrywj/H1TFbFu+LWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032278;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ORgSu3Z3ltMYBic63eHD1j/B1DfB9tKdqlcyQn7Cis0=;
	b=V7BWTNwQgat3feh97MU0pcdmRU70F436+oCI7o2M/qC5J0obwrTAQywopVL2neRl4waa
	 dPJkalgQHnDL7spGQzDcfN91Ol72GMbA7z36iYevFD8MJc2/zuC+McQ0ttly+pCwO6GaW
	 5Oy1T+XKRH3S6MVy3tPd/2KY9Jveb9YsPegN54SwqywYWW9Jg6TdtMvVIKU7z/BsXv3/K
	 yfVF+mJUrLu99I+9fFtLkpDSLa55WHFI0aBtk/9AJUzwA5qenYjoRY0AlYw0eAXroFOIF
	 DHOcyF2Q9vsGewVGXEp1yh+Gw8xLeDc7oVjrvx44YgkyC6jquxM0m4TO7bQ9o0YyIog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mKY/z3/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75193606A693
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 09:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKY/z3/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B511F00899;
	Mon, 30 Nov 2026 09:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796032278;
	bh=ORgSu3Z3ltMYBic63eHD1j/B1DfB9tKdqlcyQn7Cis0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKY/z3/3h6xf1UjeKTM4ZdNnW6CE79p2M6iZ8Ez+2toz1A296YO2i5IT6/AASosZW
	 axvFR8DDr0A2r+Yd+qE8EkbrkmqJ379jHs70g0rBlupJBQsl54teB6WOc4dnrQl5yd
	 SmyUms3rUPdZwy+2p2A3uu6QNtWs2EIMQQldkOKcBecjTaCTLMy+0mX3yt9YBtE3k8
	 2O/uUb4erZNGY1HRBpZJMYGSTBCyWFRjVl1tjzwjrj5ufg952AWXml7lSAY5CqVXU2
	 N3///vtA+vpGCq5Uqs+ASHm2tabbIbaW2eE4NL6AiH7UV0jJeWaWj3yjJyOWToB7jF
	 jHYGWR+EELFXQ==
Message-ID: <sashiko-outbox-240813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH for-next v2 4/4] RDMA/bnxt_re: Allow user library to
 request STATIC WQE mode per-QP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Selvin Xavier" <selvin.xavier@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261130145344.322857-5-selvin.xavier@broadcom.com>
References: <20261130145344.322857-1-selvin.xavier@broadcom.com>
 <20261130145344.322857-5-selvin.xavier@broadcom.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 09:51:16 +0000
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
- [Medium] RDMA/bnxt_re: wrong sq->max_wqe upper bound in
  bnxt_re_init_sq_attr()
--

commit f833eaacd18642dcd75e27a7ef54dc8560c17fce
Author: Abhishek Mohapatra <abhishek.mohapatra@broadcom.com>

RDMA/bnxt_re: Allow user library to request STATIC WQE mode per-QP

This commit adds a wqe_mode field and BNXT_RE_QP_REQ_MASK_WQE_MODE flag to
struct bnxt_re_qp_req so userspace can explicitly request static WQE mode
per QP and size the SQ from sq_slots.

> diff --git a/drivers/infiniband/hw/bnxt_re/ib_verbs.c b/drivers/infiniban=
d/hw/bnxt_re/ib_verbs.c
> index 92d8995b58952..ac7db219bfc1f 100644
> --- a/drivers/infiniband/hw/bnxt_re/ib_verbs.c
> +++ b/drivers/infiniband/hw/bnxt_re/ib_verbs.c
[ ... ]
> @@ -1598,17 +1611,24 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp=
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
> +			/* Bound the depth by the device limit */
> +			if (!sq->max_wqe || sq->max_wqe > dev_attr->max_qp_wqes + 1)
> +				return -EINVAL;
>  			sq->max_sw_wqe =3D sq->max_wqe;
> -
> +		} else {
> +			/* Allocate 128 + 1 more than what's provided */
> +			if (qplqp->wqe_mode !=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> +				diff =3D BNXT_QPLIB_RESERVED_QP_WRS;
> +			sq->max_wqe =3D bnxt_re_init_depth(init_attr->cap.max_send_wr + diff =
+ 1,
> +							 dev_attr->max_qp_wqes + diff + 1, uctx);
> +			if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
> +				sq->max_sw_wqe =3D bnxt_qplib_get_depth(sq, qplqp->wqe_mode, true);
> +			else
> +				sq->max_sw_wqe =3D sq->max_wqe;
> +		}
>  	}
>  	if (!fixed_que_attr) {
>  		sq->q_full_delta =3D diff + 1;
> @@ -1618,6 +1638,12 @@ static int bnxt_re_init_sq_attr(struct bnxt_re_qp =
*qp,
>  		 * unexpected Queue full condition
>  		 */
>  		qplqp->sq.q_full_delta -=3D 1;
> +	} else if (qplqp->wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_STATIC &&
> +		   !bnxt_qplib_is_chip_gen_p5_p7(rdev->chip_ctx)) {
> +		/* Legacy chips need 128 WQEs reserved for HW (8916) */
> +		if (sq->max_wqe <=3D BNXT_QPLIB_RESERVED_QP_WRS)
> +			return -EINVAL;
> +		sq->q_full_delta =3D BNXT_QPLIB_RESERVED_QP_WRS;
>  	} else {
>  		sq->q_full_delta =3D 0;
>  	}

[Severity: Medium]
Does capping sq->max_wqe at dev_attr->max_qp_wqes + 1 reject valid static
WQE SQ sizes when fixed_que_attr is set?

In bnxt_qplib_get_dev_attr(), dev_attr->max_qp_wqes has already been
reduced for legacy chips or overwritten for variable-WQE chips:

drivers/infiniband/hw/bnxt_re/qplib_sp.c:bnxt_qplib_get_dev_attr() {
	...
	attr->max_qp_wqes =3D le16_to_cpu(sb->max_qp_wr) - 1;
	if (!bnxt_qplib_is_chip_gen_p5_p7(rcfw->res->cctx)) {
		/*
		 * 128 WQEs needs to be reserved for the HW (8916). Prevent
		 * reporting the max number on legacy devices
		 */
		attr->max_qp_wqes -=3D BNXT_QPLIB_RESERVED_QP_WRS + 1;
	}

	/* Adjust for max_qp_wqes for variable wqe */
	if (cctx->modes.wqe_mode =3D=3D BNXT_QPLIB_WQE_MODE_VARIABLE)
		attr->max_qp_wqes =3D BNXT_VAR_MAX_WQE - 1;
	...
}

On non-P5/P7 chips, fixed_que_attr static QPs still reserve
BNXT_QPLIB_RESERVED_QP_WRS (128) WQEs out of sq->max_wqe via
sq->q_full_delta, so checking sq->max_wqe against dev_attr->max_qp_wqes + 1
without adding BNXT_QPLIB_RESERVED_QP_WRS (unlike the else branch) rejects
QPs sized near the reported max_qp_wr limit with -EINVAL.  On chips where
cctx->modes.wqe_mode is BNXT_QPLIB_WQE_MODE_VARIABLE, dev_attr->max_qp_wqes
is 4351, so the check caps static WQE SQs at 4352 WQEs (34816 slots) even
though bnxt_re_init_qp_attr() allows ureq->sq_slots up to
BNXT_RE_MAX_SQ_SLOTS (65536 slots, or 8192 static WQEs).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130145344.3228=
57-1-selvin.xavier@broadcom.com?part=3D4
