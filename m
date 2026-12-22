Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977248;
	b=i0TwKzlY4EmxhrDl7/EhOYL/9hX+IR7A+/mFImA0RilRjMeZ/ldPKakSK/IjfbBx67+N
	 TlAHuH0biGqN5MeuM3zkh3dCzpGH09KAwOlTr5EoPCU8tBzi06Sa0yrWGHW0RdjhbEZHR
	 Y9eFUBw/pXQdCsJjBz+nJEITqXnKVb4w6gyY3yf/f7yKR4QiOESL2eoVQIvdIPEeeHYKo
	 3pxm26vt532lnTEF11R5sNCHwdcOyeF7iP26m74+ChiMEsivihz9LnRd0MKv0Mudig7au
	 BZe6sdD3dl/FPZDpvPBY3MkwY6DqiLxO90UdW+mrFWJVKtGev39FiK7+TfsNN14xobg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YgUvxXlKhgSl76nR9rrPS8qVvqTRmBzAGu1uPd4ECyI=;
	b=ktclFaH1+yleXSIEdIycy4RPKGJtXvD85O5R/v9nYb+7xF2wqR/Zq144lIReuvb92yTH
	 9PX0vlFOEHYtoBorEOe5G+K4ixRhDRobdRuhatY7W0Qh728SZkB6KEyClJbjWWyOE+xJN
	 e5nw2kDwXSGXNWurx4oPxinTTfO7jhqZW9Ds+0/hzMvn7flp9ZJ5MfjcyxwHxeDadJ+Mc
	 /EqJIPLQ2Jy2ANe+WXRmXV/4Lt4hhgcotyQPV0KT6F2nSQFetFbWrTHjQWSwJfRG9jzOD
	 td6Qmz8f4QVVzaMFnrIHilLaJjQv01KAnTB+av/w98F27M/h+MWKTfS95KmlmTX3BSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRbK6e+H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1109606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 22:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRbK6e+H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3856B1F000DB;
	Tue, 22 Dec 2026 22:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797977248;
	bh=YgUvxXlKhgSl76nR9rrPS8qVvqTRmBzAGu1uPd4ECyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRbK6e+HdWGzy5ut/tet1nUAjddO5dtlHQ1KqaUKMlEcrR5E1mqAV46gxUyk8tsIm
	 UamKArmQkYqS9rc0jeoyqIIMe7Si4BnLEPJCMQuxpkeTwJjroP4UVqOhYKthI5L1nR
	 +NnZtu9HfosamouK4b8apNzxL4fuzMvUiK+k8o7Ym93VIERJ/4N7fK1VRrPjMTeTtg
	 tLhJK+oG5y4jODy+lJ4sBttnJN0GXsacT3EK72UIfX4f8L+zTlY1QzuF1x6VqT21g8
	 164JRFklMHuebJtoD/o1teVUIkVVbnp8PgL8O1h36d6KwIkQzKyGMI0+CUYibEvlH6
	 92bsiRswtj0dw==
Message-ID: <sashiko-outbox-285079@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/irdma: Also close the failed HMC object type on
 create error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261222215145.2691323-1-bailuyao1997@gmail.com>
References: <20261222215145.2691323-1-bailuyao1997@gmail.com>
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
Date: Tue, 22 Dec 2026 22:07:27 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/irdma: closing failed HMC type causes OOB read in
  irdma_sc_del_hmc_obj()
--

commit c6abc0e7ac49c9d7d86ae3b61e92f5781379b051
Author: Luyao Bai <bailuyao1997@gmail.com>

RDMA/irdma: Also close the failed HMC object type on create error

This commit changes the error unwind loop in irdma_create_hmc_objs() to
also close the failing HMC object type instead of only earlier ones.

> diff --git a/drivers/infiniband/hw/irdma/hw.c b/drivers/infiniband/hw/ird=
ma/hw.c
> index 1d57b3c9f4906..13ec7ac3676b3 100644
> --- a/drivers/infiniband/hw/irdma/hw.c
> +++ b/drivers/infiniband/hw/irdma/hw.c
> @@ -965,14 +965,13 @@ static int irdma_create_hmc_objs(struct irdma_pci_f=
 *rf, bool privileged,
>  		return irdma_sc_static_hmc_pages_allocated(dev->cqp, 0, dev->hmc_fn_id,
>  							   true, true);
> =20
> -	while (i) {
> -		i--;
> -		/* destroy the hmc objects of a given type */
> +	/* destroy the hmc objects of the failed type and all earlier ones */
> +	do {
>  		if (dev->hmc_info->hmc_obj[iw_hmc_obj_types[i]].cnt)
>  			irdma_close_hmc_objects_type(dev, iw_hmc_obj_types[i],
>  						     dev->hmc_info, privileged,
>  						     false);
> -	}
> +	} while (i--);

[Severity: Medium]
Can closing the failed type here cause an out-of-bounds read of
sd_table.sd_entry[] in irdma_sc_del_hmc_obj()?

If irdma_sc_create_hmc_obj() rejects type i with -EINVAL because sd_idx or
sd_lmt exceeds sd_table.sd_cnt (which irdma_sc_parse_fpm_commit_buf()
derives only from the object with the largest base), this loop now passes
type i to irdma_close_hmc_objects_type() -> irdma_sc_del_hmc_obj().

In irdma_sc_del_hmc_obj(), the PD loop indexes sd_table.sd_entry[sd_idx]
before checking sd_idx and sd_lmt against sd_table.sd_cnt.  That reads
past the sd_entry array, and if adjacent slab memory has valid set and
entry_type =3D=3D IRDMA_SD_TYPE_PAGED, it can dereference pd_table->pd_entr=
y.

Rolling back newly allocated SDs inside irdma_sc_create_hmc_obj() on error
(which also fixes the -ENOMEM partial-allocation leak there) and moving
the sd_cnt bounds check before the PD loop in irdma_sc_del_hmc_obj() would
avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222215145.2691=
323-1-bailuyao1997@gmail.com?part=3D1
