Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891650;
	b=4T0yNFOEM70tsThyoeX4I1/N0naZOxzloD2lqzfNrtOr/gkMIiWfQKBidlIl67BCbjGr
	 QCYv25B/9chhAE/G/DKhNGPw89ltZonXxaUfS8F5Z8uCR3pRaDW1LgksK7cOmU50T+x9j
	 2Y3pief/ZKTUb2o/u5MogrrCguqejjPn11d/861LceoQlqMsB0lDMYUg2+OjwMXEmPoic
	 p7gf5CLwkJWkSuhoukdyJ135Fhzd90CVRdttHbPTXcWVcECcALSabDiujo4RQpTMhPqKU
	 G5f2tQXQ9jm4tzPdXvnjEkU0v7WLb/RPBv6zx1RT1HotTwZ93y7V5DA9prjkcayVZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zp/BKBdeu2lZJroIgVCo0PrvcQetIQtqYwV4bCqQFEI=;
	b=ytlVNQC0mKZ+AL+eFTIK0VnmVpK92ehVP0fnD5QHfXQzuFkgFh4QC6VZcjEsLNfHw9Ze
	 3tm9bztCMkBlkH/wD/YlEUsJV+DdlKDWpyzof6aY0z6PAer0QDsgrz0aP22VCrk9CtpEJ
	 5ztrzAYVryna9Ek91stLi/7xy9t9W/9Y2m8HZLACwGIwZHscfEuosSBHpZGE21utrBJvY
	 71GyaGMPG4QIaygdfLNDgx0kMa98NFXyzBASQ5Mv6ZCHjUbPEun7B93xzuKu5LUK9nky+
	 kwJ9Ms7rFJs45dEKCJC/DVRHmq7SoQ2bRJvYiDx+2DbVi5RiyHz5rRRiGpmyKiP42mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq6j4rZW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0442F606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 22:20:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bq6j4rZW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29AF1F000D9;
	Mon, 21 Dec 2026 22:20:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797891649;
	bh=zp/BKBdeu2lZJroIgVCo0PrvcQetIQtqYwV4bCqQFEI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bq6j4rZWGgO8eqhHNwd6NNPIe8BrTA6lR8EvKMrk4g2yVGsH65hNKDxPq2eaimT7g
	 hP3A51W4TuOLFRprbLyuS/gTYPSrbpijoijdz8D1HRA3W3Q7HCl95ulhg8i5vjo5/v
	 zPj/r8xZMmmclM/It8NaYPiXYPy2weCmWIwXjeWanOmN/Z8bgAFzzgtbkJupdcUo+5
	 Qt6I+3UNSO2jUUVXGG+oayxMV+WbYVjqPmCneMzLxAx5eeNvqCv/xXKitDhrCqMDWF
	 uNfo9V+qwYTjIpls9/7N04DordynKlBE7ozXeks7BVbkE7P/bPfaf5l8YLyywYHikw
	 gn7ue3fZZgm7Q==
Message-ID: <sashiko-outbox-283395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/3] RDMA/rxe: Restart a read response whose
 first packet was not sent
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221220231.48411-1-evanfengff@gmail.com>
References: <20261220234734.16951-1-evanfengff@gmail.com>
 <20261221220231.48411-1-evanfengff@gmail.com>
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
Date: Mon, 21 Dec 2026 22:20:49 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/rxe: duplicated rxe_recheck_mr() lookup in read_reply()
--

commit c03937e6535350eb21f9599a218ba986cec14c48
Author: Yifan Feng <evanfengff@gmail.com>

RDMA/rxe: Restart a read response whose first packet was not sent

This commit decouples read response opcode selection from res->state in
read_reply() so that a failed initial packet is retried as a first or
only response rather than a middle response, and skips rxe_recheck_mr()
on zero-length reads.

> diff --git a/drivers/infiniband/sw/rxe/rxe_resp.c b/drivers/infiniband/sw=
/rxe/rxe_resp.c
> index 1e6622ce21586..b8abbe4e297d5 100644
> --- a/drivers/infiniband/sw/rxe/rxe_resp.c
> +++ b/drivers/infiniband/sw/rxe/rxe_resp.c
> @@ -971,20 +971,26 @@ static enum resp_states read_reply(struct rxe_qp *q=
p,
>  			if (!mr)
>  				return RESPST_ERR_RKEY_VIOLATION;
>  		}
> +	} else {
> +		/* re-lookup mr from rkey on later packets of a non-zero read.
> +		 * This can fail if someone modifies or destroys the mr
> +		 * since the first packet.
> +		 */
> +		if (res->read.length) {
> +			mr =3D rxe_recheck_mr(qp, res->read.rkey);
> +			if (!mr)
> +				return RESPST_ERR_RKEY_VIOLATION;
> +		} else {
> +			mr =3D NULL;
> +		}
> +	}
> =20
> +	if (res->read.resid =3D=3D res->read.length) {

[Severity: Low]
Now that opcode selection has moved out of the if/else block, can the
MR lookup in read_reply() be collapsed to avoid duplicating
rxe_recheck_mr()?

Both the rdatm_res_state_new replay path and the new else branch call
rxe_recheck_mr(qp, res->read.rkey) and return RESPST_ERR_RKEY_VIOLATION
on failure, while checking different length fields (qp->resp.length =3D=3D 0
vs res->read.length).

Collapsing this into a three-way conditional -- transferring qp->resp.mr
when res->state =3D=3D rdatm_res_state_new && !res->replay, rechecking when
res->read.length is non-zero, and setting mr to NULL otherwise -- would
remove the duplication and check res->read.length consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220234734.1695=
1-1-evanfengff@gmail.com?part=3D1
