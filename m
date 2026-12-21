Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856980;
	b=1S6xrfZvlMyT0klRHzdQvASGJD3n6Er16af4FueBW9ZKBhMOOgA0EHFROWcgZecjmOD0
	 IIZvJExyMUxBzXKkkq57uwl2DBs1ZaWXYf2WDowZQjsev6IVWX8xfArDEyU0xBXKDzyL6
	 en3iyP4fKzR8MQD9VOQATI2tBSJlsxpxjfW50+j8LzuJMwKRJ0jbpCsEoWOZeMbck8/VG
	 cWnsZ11F69UsNpT2oZup+p9DWNjAcsA4Tzlm11S84cO/CXor1M+RhOk/oybDLLPXkys+2
	 1kFMrypqbyl7u4zlaJFL+2hIpeOzDfn1tSVShRRHIxiSP+xqEdbtVKHo/6WsImlOhzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856980;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=57AXxUfBUkH7WeGyaXzyv53rSsOuIBanbFe2fypbij4=;
	b=LjhFyy9fUeiuHVtgOeo4eLUAxtN3tcKDaYOUt53B5QTkp8gxZeipWzM00nmmVIZXlU6t
	 fuu+F6yvJ2Ylkh2vjQV3WUUXgztVZWBwWMcUpGXspi5Ogk/EwyA+eWDd8JfNCycG2Ds55
	 tX+ZmH+4xljlLcgzxteu4qO0UVaU778HSL4Ftmhq3Mvq6pkY0jMK02na4TjfaXyzIdJLQ
	 XWuNjHn5z4Rc8d20HIddQiC8AEaYBwXEi/LCM2sLaBoDcrrVVSrJJEd/0Su8P2GXWu2/B
	 tzXr2WyEKbk/1Gu/cT+MPtSLWDmY5LQozFtTbwsLZeav07flE8/NdO8+ALcLSNLN9Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeozFJX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE2606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 12:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jeozFJX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CB01F000D9;
	Mon, 21 Dec 2026 12:43:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856980;
	bh=57AXxUfBUkH7WeGyaXzyv53rSsOuIBanbFe2fypbij4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jeozFJX6V3/9cIcZnDeP1U7Owl/lovt4Z5ChokwwIkPVSpXJ0DTlU+piF37mCnIZ4
	 jIA0IIpIV508+jPGvypOS6Q+1havm2mS2kgdQRvBLnGl8/HxwC10AmEGawm9I4HNBs
	 I3lLTk58QQpXEEB2/ot+zhh0qudxO6G+ZroGOEHx9FRryNnFsB3TAsHCgfydaSsKBW
	 C0s70K5sl37tH7mufasAsup1pW3ly5iy2bbZYxnbcAHVN8KPI7kQk7nyloertQvnCU
	 SVbi/TSbd9oS+DL7oUg/utuxXDnUmYMU80xWahmYBZQamYHNwPeZ4vkCRGQW2omNMu
	 bhPPgCdqrTHow==
Message-ID: <sashiko-outbox-281637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v7 2/5] RDMA/ionic: Use ib_umem_find_best_pgoff() for
 user ring page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221122750.2050493-3-abhijit.gangurde@amd.com>
References: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
 <20261221122750.2050493-3-abhijit.gangurde@amd.com>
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
Date: Mon, 21 Dec 2026 12:42:59 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/ionic: mm->pinned_vm leak on failed unaligned ring
  creation
- [Medium] RDMA/ionic: ib_umem_find_best_pgoff() zeroes umem->iova
  leaking pinned_vm
--

commit 13e3cc88f9da488ffd78e9f502d3cbd110bb48fe
Author: Abhijit Gangurde <abhijit.gangurde@amd.com>

RDMA/ionic: Use ib_umem_find_best_pgoff() for user ring page tables

This commit removes the upfront page-alignment check in
ionic_validate_qdesc() and adds ionic_pgtbl_init_ring() to validate user
ring alignment and choose the page size via ib_umem_find_best_pgoff().

> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/in=
finiband/hw/ionic/ionic_controlpath.c
> index 81bce49bf1ed5..2b635a21441d5 100644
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

[Severity: High]
Does removing this pre-pin alignment check leak a page of mm->pinned_vm
accounting whenever userspace submits an unaligned ring?

With this check gone, an unaligned user ring such as a PAGE_SIZE buffer
starting at a 0x800 page offset is pinned first via __ib_umem_get_va(),
which sets umem->iova =3D addr and charges 2 pages to mm->pinned_vm.
ionic_pgtbl_init_ring() then calls ib_umem_find_best_pgoff(umem,
PAGE_SIZE, 0), which enters ib_umem_find_best_pgsz() with virt =3D 0 and
unconditionally sets umem->iova =3D 0 before returning 0:

drivers/infiniband/core/umem.c:ib_umem_find_best_pgsz() {
	...
	umem->iova =3D va =3D virt;
	...
}

On the error path, ib_umem_release() subtracts ib_umem_num_pages(umem)
from mm->pinned_vm, which computes the page count from umem->iova rather
than umem->address and therefore uncharges only 1 page instead of 2.
Repeated failed ring creations from an unprivileged user permanently
inflate mm->pinned_vm until RLIMIT_MEMLOCK is exhausted.  Preserving
pre-pin alignment validation or fixing ib_umem_find_best_pgsz() and
ib_umem_release() in RDMA core first would avoid this regression.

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

[Severity: Medium]
Can ib_umem_find_best_pgoff(umem, PAGE_SIZE, 0) clobber umem->iova to 0
on failure and cause ib_umem_release() to under-uncharge mm->pinned_vm?

When a pinned user ring spans an extra page due to a non-zero page
offset, ib_umem_find_best_pgoff() passes virt =3D 0 to
ib_umem_find_best_pgsz(), overwriting umem->iova before rejecting the
ring with -EINVAL.  The caller's unwind path (for example
ionic_create_cq_common() -> ib_umem_release()) then recomputes
ib_umem_num_pages(umem) from the zeroed umem->iova and subtracts one
fewer page than was charged, leaking VmPin accounting until the process
hits RLIMIT_MEMLOCK.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221122750.2050=
493-1-abhijit.gangurde@amd.com?part=3D2
