Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856882;
	b=u5ycS0aUMFlfNHgvmS2Kuc9glVyoFDTF0bd0jTWiuvgFeHCWXvfimpthEVH3ly/F097l
	 wWuLikYDG1gQsByOcqEx3/kyibhSVceRPtZ8la/e/p/ueR2fcYqN+0HEoz8ZA3oisvzw1
	 UXWnkae+QNLHzjdmoR3QSNEUToBrt7yT1vHTborjFFLVDCz0KfzYqE+WySH3ZljWltOi/
	 U887cng1BoPjIXD2VRjRxIyYJg1TwEH4/zFTxht9i8GgHbC2fU4cg/fFegWZLOHivwwji
	 Sz6gijEjrOreREIJ7K3PqkW+fVzNWL7EwPcfuFbpGI66kz3DFEveCIrtbU9KHn+96rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kmg1EbqZj4CD6cWAzKGHwFhkYNqHEqca9o3rcbacHQc=;
	b=DYhMyHAWFCo4LA0J+dxyUCfufZVmh7E78+7lvAjlzRigOnXl2HtW3XyefR/3LXZicaRL
	 ikokw0llCWE2QGcL+jOKlD3nekJdJMFYcNpIjn8qsGfpneXNJD6ZGq0yB5uhob5n08ny/
	 6SvOqkfsT2h8AwtnsCIvOr7XWlcv7eWR5uqYYMm4he2rSgOEHAYgHRlkHaOztqHsgUQV4
	 fsZD2dDtmPkg/YgmJ+mBGv02HSPK013gnKVR2F+EKJ1lHE43HaSgIdZGmSjwrcmCazMwl
	 ZZ8lepjTZuF97fii5MHnu+RPPHi3Agf86RrqYzxoX9/SruonffDMsFiJNIleVxmjg1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NkJo/YQA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B545606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 12:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NkJo/YQA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2B61F000D9;
	Mon, 21 Dec 2026 12:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856881;
	bh=kmg1EbqZj4CD6cWAzKGHwFhkYNqHEqca9o3rcbacHQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NkJo/YQAVkoPOH13Z+dAlMBPZEpU4QDP3rtaG9UPtnqDUeg4FGrrvmINZEPa/OP+1
	 gBoqh5dAp34Npkq1MYPkZhIiy0k3Br4UaIhiL/31MyxalUtMvWCi3ykCHNwHHb2dZ4
	 gCOy5pwSkvNGm2c5dRNtYY2mXZd7KvhJdwZ8M1j39Y+QgXS40nDHNm1NCta6F2SJx/
	 sCfqXEzXmj2aWwAj0pIUz1H9rSFNnYdQjHUnT0eIkogxcPD2I6DUaIn11iLah0Tmza
	 dIZO7IyBYQXcRTOp7if39PYx3WtgMYLINeWI4vPlLmPKXfFF4dGzdSyfs66STmNCqA
	 UeZ+W5rlkstRw==
Message-ID: <sashiko-outbox-281636@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v7 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221122750.2050493-5-abhijit.gangurde@amd.com>
References: <20261221122750.2050493-1-abhijit.gangurde@amd.com>
 <20261221122750.2050493-5-abhijit.gangurde@amd.com>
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
Date: Mon, 21 Dec 2026 12:41:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/ionic: mm->pinned_vm leak on unaligned VA CQ ring
  rejection
--

commit 3c27b22fa4cead5f14eec77c4150af04970c82cb
Author: Abhijit Gangurde <abhijit.gangurde@amd.com>

RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes

This commit adds optional ioctl UVERBS_ATTR_UMEM attributes for CQ ring
buffers and pins them via ib_umem_get_attr_or_va() in
ionic_create_cq_common().

> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/in=
finiband/hw/ionic/ionic_controlpath.c
> index 9d0ce76a066b2..4ecc884b8cca5 100644
> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
> @@ -113,15 +113,27 @@ static int ionic_get_user_q_umem(struct ionic_ibdev=
 *dev,
>  	if (IS_ERR(umem))
>  		return PTR_ERR(umem);
> =20
> +	/* The device is given the pages of the ring and nothing else */
> +	if (umem->length !=3D q->size) {
> +		ib_umem_release(umem);
> +		return -EINVAL;
> +	}
> +
>  	*umem_out =3D umem;
>  	return 0;
>  }
> =20
> +static const u16 ionic_cq_buf_attrs[] =3D {
> +	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0,
> +	IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_1,
> +};
> +
>  int ionic_create_cq_common(struct ionic_vcq *vcq,
>  			   struct ionic_tbl_buf *buf,
>  			   const struct ib_cq_init_attr *attr,
>  			   struct ionic_ctx *ctx,
>  			   struct ib_udata *udata,
> +			   const struct uverbs_attr_bundle *attrs,
>  			   struct ionic_qdesc *req_cq,
>  			   int udma_idx)
>  {
> @@ -150,7 +162,8 @@ int ionic_create_cq_common(struct ionic_vcq *vcq,
>  	INIT_LIST_HEAD(&cq->flush_rq);
> =20
>  	if (udata) {
> -		rc =3D ionic_get_user_q_umem(dev, req_cq, NULL, 0,
> +		rc =3D ionic_get_user_q_umem(dev, req_cq, attrs,
> +					   ionic_cq_buf_attrs[udma_idx],
>  					   IB_ACCESS_LOCAL_WRITE, &cq->umem);
>  		if (rc)
>  			goto err_qdesc;

[Severity: Medium]
Can this leak mm->pinned_vm when userspace passes an unaligned VA CQ ring?

If userspace passes an unaligned VA descriptor (e.g. addr =3D P + 0x800,
length =3D PAGE_SIZE) in IONIC_IB_ATTR_CREATE_CQ_BUF_UMEM_0,
ionic_get_user_q_umem() pins it via ib_umem_get_attr_or_va(), which sets
umem->iova to that address and adds 2 pages to mm->pinned_vm.

ionic_create_cq_common() then calls ionic_pgtbl_init_ring() ->
ib_umem_find_best_pgoff(umem, PAGE_SIZE, 0) -> ib_umem_find_best_pgsz(),
which overwrites umem->iova with 0 before rejecting the non-zero page offset
and returning 0.

On the error unwind, ib_umem_release() subtracts ib_umem_num_pages(umem)
from mm->pinned_vm using the overwritten umem->iova =3D 0, so it subtracts 1
instead of 2.  Repeated rejected calls permanently consume the process's
RLIMIT_MEMLOCK budget until exit, making later pinning fail with -ENOMEM.

Checking that the umem is page-aligned before calling
ib_umem_find_best_pgoff() (or not overwriting umem->iova on failure) would
prevent the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221122750.2050=
493-1-abhijit.gangurde@amd.com?part=3D4
