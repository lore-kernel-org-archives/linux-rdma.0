Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986355;
	b=V/jGoKT3P1y985ZgrQQ2F/V/I0+f+7te1bcqZ7+zBoC6P+05b2RYatGXMA6pu+Im8uac
	 bnOOeN1VnQBmjr36yU434mirCPSoLtzeNPs2U/XN8Ol80pJfkvV5mXA69xSAA6k7dJG3s
	 tVBj4MVoV3xmZRPQxeWlq2sOQc1XojlETR/JrwDI1333krz9TJyuTKA/zq39OhyYFi7LF
	 RIS+Vb7YU6TBNP4z0F0IG3XwBj6W1aQJbYoJvjhf4vqVaR2vKujISaYPZAGJlKcU4qizJ
	 UeqA4/SPwud/n+34CkxsUJJc9F9K55V77p2x3pYIagH2dIURT5QLrowb340y1Zm1gtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KoeJrnr81Y43B0lK6/NFnaoCR/HrK7u15spn8iirglY=;
	b=3Sr+ugtH2Xb1dKOpFPB/yWTD0LncA5zLEJLZRhOqW5iLgIERA/T5diKwO7R6OEGKSFIj
	 RIJSomusXAb4uGkpYGlZQz+GHqjroWNyckUYmhJaI3K/MBPTIZjsKDQLQA65FrTH7gRw7
	 CMZiNScHHZSSnZ7IyXsR5TD3ws09EWoFeAPmen5vDbVsrBULGok9zbRmETb+inOMIhmj6
	 mcvk/eImBI1o6KDooWzr+FD17FEk+QfC1CEOFS5bqwgroHQj8MvM/N2iVdockV04uWSye
	 /+oOmEQIgzD7ri4D+PiGGSZtQuLGmUx6L52FVxP/OLMZl8K8PPmSQdO5VnMJVcLPa4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="CV1b+7/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 718D2606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 10:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CV1b+7/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63C01F0092B;
	Fri, 11 Dec 2026 10:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986355;
	bh=KoeJrnr81Y43B0lK6/NFnaoCR/HrK7u15spn8iirglY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CV1b+7/lo50ll0LiDVPLsdoiDJOk3+b547+K5NOqVIHyC5KMx4ZhsCggyf0aDxLAC
	 zR16xVRLPL1cH/jlwsj6SyqkyNpR65GgFz+zg2P+2DsXAV/vvCoWgcN754bt4N73Pz
	 q27u3Q3iUkY+M5MTgMGZ5GBup7fKnj4ThAv5bc6LScO5KN41Gm6C+RHovz3jqfx9Ab
	 WSmkz5ntiF8jkPp888p7wmGoJKioH71pg72eEVD+CG77jytn/52mtAPAOk6JmT+e9E
	 NutHYRZlyZodXRs79pOyIRz7enJT9h4McivbRVy+GYF1iMMqPHeoQwB8aJHzKXnmvi
	 uhrpW/me6Jopw==
Message-ID: <sashiko-outbox-263173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v6 4/5] RDMA/ionic: Accept CQ ring buffers as ioctl
 umem attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211092234.1169845-5-abhijit.gangurde@amd.com>
References: <20261211092234.1169845-1-abhijit.gangurde@amd.com>
 <20261211092234.1169845-5-abhijit.gangurde@amd.com>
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
Date: Fri, 11 Dec 2026 10:52:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/ionic: mm->pinned_vm leak on unaligned VA CQ ring
  rejection
--

commit b17abf6dfda806cdb833e5e04562fba347106f92
Author: Abhijit Gangurde <abhijit.gangurde@amd.com>

RDMA/ionic: Accept CQ ring buffers as ioctl umem attributes

This commit registers optional per-UDMA UVERBS_ATTR_UMEM attributes on
UVERBS_METHOD_CQ_CREATE so userspace can pass CQ ring buffers via
ib_uverbs_buffer_desc descriptors instead of raw addresses in
ionic_cq_req.

> diff --git a/drivers/infiniband/hw/ionic/ionic_controlpath.c b/drivers/in=
finiband/hw/ionic/ionic_controlpath.c
> index ad821d91a4681..37e012f0614be 100644
> --- a/drivers/infiniband/hw/ionic/ionic_controlpath.c
> +++ b/drivers/infiniband/hw/ionic/ionic_controlpath.c
[ ... ]
> @@ -105,11 +112,26 @@ static int ionic_cq_get_user_umem(struct ionic_ibde=
v *dev, struct ionic_cq *cq,
>  	if (rc)
>  		return rc;
> =20
> -	umem =3D ib_umem_get_cq_buf_or_va(&dev->ibdev, NULL, req_cq->addr,
> -					req_cq->size, IB_ACCESS_LOCAL_WRITE);
> +	umem =3D ib_umem_get_attr(&dev->ibdev, attrs,
> +				ionic_cq_buf_attrs[udma_idx], req_cq->size,
> +				IB_ACCESS_LOCAL_WRITE);
>  	if (IS_ERR(umem))
>  		return PTR_ERR(umem);

[Severity: Medium]
Can this leak mm->pinned_vm when userspace passes an unaligned virtual
address descriptor?

For an unaligned address straddling a page boundary (e.g. addr =3D P + 0x80=
0,
size =3D PAGE_SIZE), ib_umem_get_attr() pins 2 pages and adds 2 to
mm->pinned_vm.

ionic_pgtbl_init_ring() then calls ib_umem_find_best_pgoff(umem, PAGE_SIZE,
0) -> ib_umem_find_best_pgsz(), which sets umem->iova =3D 0 before returning
0 for the non-zero page offset.

On the -EINVAL unwind, ib_umem_release() subtracts ib_umem_num_pages(umem),
which uses the overwritten umem->iova and subtracts 1 instead of 2.
Repeated rejected calls permanently leak mm->pinned_vm until the process
exhausts its RLIMIT_MEMLOCK limit.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211092234.1169=
845-1-abhijit.gangurde@amd.com?part=3D4
