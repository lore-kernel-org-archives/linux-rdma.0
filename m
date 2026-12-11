Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984687;
	b=ZBKZZ4tArrZNH8VwlJ2rEbtQ8BxfFWnilTUmgtEaew4TKrsjPZAQma4HodlrW9RvniQq
	 Nnl+oKuBhrNRPBLrgpqjrHPp1+R0cBf22Brau752o8jghffXxzVlZYfTPm0t0nzrxqri5
	 nLYo2n15fvhf3/XxiCUQwTZo1fRUj0Qlkn6DKE3kMAjAwxUTOEcXLHQgxPFV2FMW8vPBE
	 w37UOFdcLg7c5KqDWSwSecOrpAHCoWosyEih2cnPDfBnMG4XbC+7s5brJ1V6I5uqY6bX6
	 J7CVmPvzCYap6yX4PyOuCAYQ72CGxDNTZVsTanXv/zWAEi+sAD2ivDJ1Br1SYDx8igQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984687;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MnfkEQ7VM6rwdhYuafvajp3mEfaCBEwPxGOoQkor9Nk=;
	b=GRQG6A3Z/J4lgLC0vaxgazKoL4PJoyOIPQioIuV/maa3deMwF14TlNOcOGD7h5ayIs20
	 0oo4S/7iHHZlJ8puP6veMy7KM8WygV+cudnaGik3eRlMLDDyNL1y9i46BPytxpcJKOlnj
	 06kUK9tAAewItkgYsbId2GGlb+wgY8+MyjWaaxw7ydGjzQaa+TKndgxN+DzxLc7C3ue5c
	 eOR8Bg+VGBlguV3xnCI7PLH/ROA3MKzCYNvBtUdjnFG5LqGw/pLvxRbzzkO9e0Wq+J+hN
	 nijMVjAW7PmehZQpjlAbd1YSaV4/7/V/xcs9ZAQ+nIRpQe49f2yCFFL8Fi5tkjrkL8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YYLMP/IQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00050606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 10:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YYLMP/IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDE651F0093B;
	Fri, 11 Dec 2026 10:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796984686;
	bh=MnfkEQ7VM6rwdhYuafvajp3mEfaCBEwPxGOoQkor9Nk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YYLMP/IQU0K7icTQ2yyAiyXuZ0jZXmCgLZIEMXEf63EIczlrKLXejHNJ9jLlNo+0x
	 R6OAJ3Digv2fw2u9gJRRgCr1ND1lHPNbJqlksQvnVeBYkXdomFKe6ZR7jK7eaEjByH
	 OhTagxP+PlJksynLXadvA/QMQxe1zX5WEkbGz2KBVQdz2hfvFf7+UvzIl8Nqh94DGn
	 fzvMTMuc8vCLFhkbCr2Rfg+ISc5P5y7B8j03rWTfc306mxN78Ey+3LZa0KWb3nmryj
	 HXy/AfLizSxWC3cVcG/BYmBRPIEN1aNrTL48kvKSv5npQhNbo6d22Uazf17k67KlBr
	 gHv9fZkYwfhrg==
Message-ID: <sashiko-outbox-263083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v6 2/5] RDMA/ionic: Use ib_umem_find_best_pgoff() for
 user ring page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211092234.1169845-3-abhijit.gangurde@amd.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-3-abhijit.gangurde@amd.com>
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
Date: Fri, 11 Dec 2026 10:24:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/ionic: mm->pinned_vm leak on failed unaligned ring
  creation
--

commit 40f49814e0d492791210486497091931f1fb7156
Author: Abhijit Gangurde <abhijit.gangurde@amd.com>

RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables

This commit removes the page-alignment check from ionic_validate_qdesc()
and introduces ionic_pgtbl_init_ring() to validate user ring alignment
and build the page table via ib_umem_find_best_pgoff().

> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/in=
finiband/hw/ionic/ionic_controlpath.c
> index f1d88f52c6d56..fd4af41a1d0cc 100644
> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> @@ -20,9 +20,6 @@ static int ionic_validate_qdesc(struct ionic_qdesc *q)
>  	    !q->depth_log2 || !q->stride_log2)
>  		return -EINVAL;
> =20
> -	if (q->addr & (PAGE_SIZE - 1))
> -		return -EINVAL;
> -
>  	/* Keep the shift counts below within the width of their types */
>  	if (q->depth_log2 > order_base_2(IONIC_MAX_DEPTH))
>  		return -EINVAL;

[ ... ]

> @@ -80,6 +77,25 @@ static void ionic_put_cqid(struct ionic_ibdev *dev, u3=
2 cqid)
>  	ionic_resid_put(&dev->inuse_cqid, bitid);
>  }
> =20
> +/*
> + * The device takes a user ring as a list of pages, with no offset into =
the
> + * first page, so the ring has to start on a page boundary.
> + */
> +static int ionic_pgtbl_init_ring(struct ionic_ibdev *dev,
> +				 struct ionic_tbl_buf *buf,
> +				 struct ib_umem *umem, dma_addr_t dma)
> +{
> +	unsigned long pg_sz =3D PAGE_SIZE;
> +
> +	if (umem) {
> +		pg_sz =3D ib_umem_find_best_pgoff(umem, PAGE_SIZE, 0);
> +		if (!pg_sz)
> +			return -EINVAL;
> +	}
> +
> +	return ionic_pgtbl_init(dev, buf, umem, dma, 1, pg_sz);
> +}

[Severity: High]
Can this leak mm->pinned_vm when userspace passes an unaligned ring
address?

With the check removed from ionic_validate_qdesc(), an unaligned ring
(for example, offset 0x800 with size PAGE_SIZE) is now pinned by
__ib_umem_get_va(), which sets umem->iova to the unaligned address and
charges 2 pages to mm->pinned_vm via ib_umem_num_pages(umem).

ionic_pgtbl_init_ring() then calls ib_umem_find_best_pgoff() ->
ib_umem_find_best_pgsz(umem, PAGE_SIZE, 0), which overwrites umem->iova
to 0 before returning 0.  On error, ib_umem_release() uncharges
ib_umem_num_pages(umem), which reads umem->iova and subtracts 1 page.

Repeated rejected ring creations permanently leak 1 page of pinned_vm
per call until the process hits RLIMIT_MEMLOCK and later allocations
fail with -ENOMEM.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092234.1169=
845-1-abhijit.gangurde@amd.com?part=3D2
