Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535346;
	b=xIvryV/O05vgdKN2TTyfbUEiU/jdcFnf0MJH08Jx7rcEFw+2KmuxC+uahMRR2bc0uKmL
	 O1OSXGfOC1J/BEJlFJCXa9zqqSPweKr5zEwdaqMUVmkSHhQAK7zR8+EVvbuXxZ/Qi9ilm
	 OApZWLM4CZV57zGnfQMzy5pTNOKxv2hIAMYZgwbFfmO817b7F6E93pSFCepGS9nL3Ex1s
	 yyXn8MOiPXyn9KJeUC8FbaNjlj4LPi47QvOKT7pK0zsTNCjF9QQzwOqy5k7DyoJEdohkk
	 w+c/pMHmUCtjDa6G+5A+gXf9z2AqEuUMyjIrgyyCsOlVpIvQ2u1qoKaVU1jhGqVHJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535346;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tdeCOPgMdrHpiusjssaVo3uAweFL/iDwhc29hlpvSks=;
	b=kcfMzliKvl27CHK36UMVdhXl6Q2m9CV58FkX6K6M6Nbk1zI6fhmhbeDcp98uAnCACbUe
	 S7ZrdUlhiOGdr7JN7xJV+FRBCdPwhGwhmy+3UyIkqaOEyliDXz6xL3PkX9bibK+uozkHo
	 3RUq/ZNB4pUyjb3usvIoQn/jbO0DFINHqhompwmM15R2Ef2JRLIAMvucHCkgSMrVmX/is
	 8x4iEW9msjW24Hdfz2U/lg0aqO5H6VjV0BLMVoSggmn/CgVQLbKT55OQ8l9/4F/soXawN
	 jhDESM7Rgmcm2BKJRSnoo9PUHMVtIKvgz41jC8g1oVxwnOBH1K71Y/fAhQbTGnkirEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8k1QPlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB14606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 19:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n8k1QPlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DE4A1F000D9;
	Thu, 17 Dec 2026 19:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535345;
	bh=tdeCOPgMdrHpiusjssaVo3uAweFL/iDwhc29hlpvSks=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n8k1QPlQNBM/SH8RlBfSlg4f6vJ8Titp/1j0K+1MIPwisPwmPn6JuwimZlXY+yMHp
	 7CqR4MDWatKzCrNOdJ14kfTqFIU29eSByQ53qC4SzC8SOt7CPN0LwCIUzLFbHDOrTY
	 9vbbCJx79DRXg5Mmx5sl81AJTVquHZjSqjbjQ77HrYLYpmua5u2Z4VCptBunw0ZbXL
	 wyj12no1Q2Rt8PkE3zEGPmPvANrglvUGUxosbMv/ir86nTHpewV5jqpGDmxHXuAEU9
	 a2fIAiAaCHz3m3tcN53cQGiyh+jTRm+X654Uhj9/L4oYCI51o4W7splqyKObN8VNoB
	 sjGzR9SPlsKYA==
Message-ID: <sashiko-outbox-276043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v4 12/14] RDMA/core: extended memory
 registration
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Davis" <eric.davis@broadcom.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217-uet-ib-core-v4-12-e4e3e9075b44@broadcom.com>
References: <20261217-uet-ib-core-v4-0-e4e3e9075b44@broadcom.com>
 <20261217-uet-ib-core-v4-12-e4e3e9075b44@broadcom.com>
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
Date: Thu, 17 Dec 2026 19:22:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/core: REG_MR requires ADDR or FD even when deriving from a
  parent MR
--

commit f59c9c5ad68a5828f7f4c6717068a4e549af7b36
Author: Eric Davis <eric.davis@broadcom.com>

RDMA/core: extended memory registration

This commit adds the reg_user_mr_ex device op and extends
UVERBS_METHOD_REG_MR with optional attributes for job-restricted MRs,
user-chosen keys, and MRs derived from a parent MR.  It also records
mr->iova and mr->length on the ioctl registration paths and prevents
reregistration or deregistration of MRs with active bindings.

> diff --git a/drivers/infiniband/core/uverbs_std_types_mr.c b/drivers/infi=
niband/core/uverbs_std_types_mr.c
> index ce6c9aaea95d2..265e74dc4d281 100644
> --- a/drivers/infiniband/core/uverbs_std_types_mr.c
> +++ b/drivers/infiniband/core/uverbs_std_types_mr.c

[ ... ]

> @@ -358,7 +488,27 @@ static int UVERBS_HANDLER(UVERBS_METHOD_REG_MR)(
>  	if (ret)
>  		return ret;
> =20
> -	if (has_fd)
> +	if (has_ext) {
> +		ex.addr =3D addr;
> +		ex.length =3D length;
> +		ex.iova =3D iova;
> +		ex.access_flags =3D access_flags;
> +		ex.dmah =3D dmah;
> +		if (has_fd) {
> +			/* -1 already names host memory to the driver */
> +			if (fd < 0)
> +				return -EBADF;
> +			ex.fd =3D fd;
> +			ex.fd_offset =3D fd_offset;
> +		}
> +
> +		ret =3D reg_mr_ex_attr(attrs, pd, &ex);
> +		if (ret)
> +			return ret;
> +
> +		mr =3D pd->device->ops.reg_user_mr_ex(pd, &ex,
> +						    &attrs->driver_udata);
> +	} else if (has_fd)
>  		mr =3D pd->device->ops.reg_user_mr_dmabuf(pd, fd_offset, length,
>  							iova, fd, access_flags,
>  							dmah, attrs);

[Severity: High]
Can userspace derive an MR via UVERBS_ATTR_REG_MR_PARENT_MR_HANDLE without
also passing UVERBS_ATTR_REG_MR_ADDR or UVERBS_ATTR_REG_MR_FD?

Earlier in UVERBS_METHOD_REG_MR, the !has_fd branch returns -EINVAL whenever
!has_addr, before reg_mr_ex_attr() runs.  Deriving from a dma-buf parent MR
(which has no host address and whose fd may be closed) is thus rejected
unless the caller fabricates a dummy address matching iova's page offset.

Conversely, nothing rejects UVERBS_ATTR_REG_MR_ADDR or UVERBS_ATTR_REG_MR_FD
with UVERBS_ATTR_REG_MR_PARENT_MR_HANDLE, so conflicting unchecked backing
attributes are forwarded alongside ex.parent_mr to reg_user_mr_ex().

When a parent MR handle is given, fresh backing-memory attributes (address,
fd, and fd_offset) should be rejected rather than required.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-uet-ib-cor=
e-v4-0-e4e3e9075b44@broadcom.com?part=3D12
