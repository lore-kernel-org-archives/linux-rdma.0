Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725345;
	b=QDqSd0v8f9ea3K6fT85AHhHxux3+p7ZK43HvGVEc67hK4Y6bPTY9IsCcjyeLXZ4YRxJ7
	 PvrXPnUONr/YYYvkbpgFgt78NpiSHHB6u65OTFJRsNB7wyOM+OUljnIBQMBHfmGlt6qxI
	 x2fTHyQuooIwj5BLLOwJZWte5N+b4jiebQBRIRkh9lMYYlaVaX2cWLtreTUO0++aCTBF5
	 2IjDFcyx2X5UKjkwphbKyyRnhHai6gW/JNgJhj/4yCZesB/kYaJ1JdYSczyECud/Iq8+V
	 aJVbGpuHmM4awzi8g2GckAwO/VLY+HZc3SpHfMCVoG6wIqWKk1Qn3LiaFOLnQdNqGOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725345;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rnJcuvccmAC+mC/uROl6jSWfu6kvE7XuO5UY1wDHu50=;
	b=TFIN92jotJFT6VfEcrFZoSXItu1apGlYg7xe1C6AzBLJCOd1it/MiwWqlBVVYEbyMkzs
	 eCD+me5hC1QnrqF6Ny9wJUyDVYhGBtKBbBtpRR5kR292AZ+S07gHfQcJuWwsWv/MNIJAE
	 aRc7lW3U0dHhaqS4V2PorgF6Ae+kdKQjg6szYXtSGka88Ca8rEAZcHrVSJPhm1YZAY/nc
	 2kzBCz03fNqOOLTbDy1byD7ucr29mGdQcrh+a7zhEr1gD/y//I53geq4WLkMkygf9tWv/
	 OQxCNEiiheQq2DUBjgsMx6+olC6OAuh/X3+Vmu7+tWhSch+sADsQw+7nsr7lMMJn6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWoVUwS8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228CD606A32D
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 10:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LWoVUwS8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF9351F0092B;
	Tue,  8 Dec 2026 10:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725345;
	bh=rnJcuvccmAC+mC/uROl6jSWfu6kvE7XuO5UY1wDHu50=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LWoVUwS8AL35JR9n5YwI464DqLx80djlR3lgztLT3y4c1zHWSvQw76OntOc22DVbB
	 Nryv+FNUTRR2sP+FmyPdAaVYiBE1D/38gxbmqKjWKODITXsPDjS+2tDd9RKhHZCPGc
	 SPezh9eZwcQr6T/GRmlaps2iyhUvhVTJf0nvXXFEiysRjJdarKHiS8mtp6bh1JkxXs
	 xeiKXbcyO4i7konJl/iGHH8eOW5d5O9PUrp6td3UOemfACZSaEIdBfsVoHD+HexEo6
	 eHWHyhEOPBVW+ViPFnhoZ0dhrJqzP/N39AGz4CsdXc4nfWaZYD0SrsaPjgvzh5cHJU
	 OIiXiYMY6Xwew==
Message-ID: <sashiko-outbox-256176@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/cma: handle a concurrent device removal
 in rdma_resolve_addr()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mahanta Jambigi" <mjambigi@linux.ibm.com>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208100505.2399032-1-mjambigi@linux.ibm.com>
References: <20261208100505.2399032-1-mjambigi@linux.ibm.com>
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
Date: Tue, 08 Dec 2026 10:22:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/cma: resolve_prepare_src() masks UAF by accepting
  RDMA_CM_DESTROYING
--

commit 132b985dcebb758fb59bba1ffc8263898ecd4b56
Author: Mahanta Jambigi <mjambigi@linux.ibm.com>

RDMA/cma: handle a concurrent device removal in rdma_resolve_addr()

This commit updates resolve_prepare_src() to check for RDMA_CM_DEVICE_REMOV=
AL
and RDMA_CM_DESTROYING when transitioning from RDMA_CM_ADDR_BOUND to
RDMA_CM_ADDR_QUERY fails after cma_bind_addr(), returning -ENODEV instead of
warning and returning -EINVAL.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index 337a49d1acf72..341017fb6f94e 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -4117,9 +4117,23 @@ static int resolve_prepare_src(struct rdma_id_priv=
ate *id_priv,
>  		ret =3D cma_bind_addr(&id_priv->id, src_addr, dst_addr);
>  		if (ret)
>  			return ret;
> -		if (WARN_ON(!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
> -					   RDMA_CM_ADDR_QUERY)))
> +		if (!cma_comp_exch(id_priv, RDMA_CM_ADDR_BOUND,
> +				   RDMA_CM_ADDR_QUERY)) {
> +			/*
> +			 * The device may be removed concurrently while
> +			 * cma_bind_addr() attaches this ID to it.
> +			 * cma_send_device_removal_put() has then moved the state
> +			 * away from RDMA_CM_ADDR_BOUND; report the removal instead
> +			 * of warning.
> +			 */
> +			if (cma_comp_exch(id_priv, RDMA_CM_DEVICE_REMOVAL,
> +					  RDMA_CM_DEVICE_REMOVAL) ||
> +			    cma_comp_exch(id_priv, RDMA_CM_DESTROYING,
> +					  RDMA_CM_DESTROYING))
> +				return -ENODEV;
> +			WARN_ON_ONCE(1);
>  			return -EINVAL;
> +		}

[Severity: Medium]
Should RDMA_CM_DESTROYING be exempted from WARN_ON_ONCE(1) here?

destroy_id_handler_unlock() is the only place that sets RDMA_CM_DESTROYING,
and it immediately calls _destroy_id(), which drops the reference via
cma_id_put() and frees id_priv with kfree().  Neither rdma_resolve_addr() n=
or
resolve_prepare_src() holds a cma_id_get() reference or handler_mutex.

CPU0                              CPU1
rdma_resolve_addr()
  resolve_prepare_src()
    cma_bind_addr()
                                  destroy_id_handler_unlock()
                                    id_priv->state =3D RDMA_CM_DESTROYING
                                    _destroy_id()
                                      cma_id_put(id_priv)
                                      kfree(id_priv)
    cma_comp_exch(id_priv, ...)   <-- use-after-free

Unlike RDMA_CM_DEVICE_REMOVAL, which cma_send_device_removal_put() sets
without transitioning to RDMA_CM_DESTROYING, observing RDMA_CM_DESTROYING
means id_priv is already being freed.  Silently returning -ENODEV masks that
use-after-free and can cause callers that clean up on error to double destr=
oy.

Only RDMA_CM_DEVICE_REMOVAL should be exempted from the warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208100505.2399=
032-1-mjambigi@linux.ibm.com?part=3D1
