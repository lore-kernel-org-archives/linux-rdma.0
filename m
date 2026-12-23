Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041243;
	b=mTMI3uhAn0BuIA1VVyRDvz70/FqvsVK2KRJhVP0OOEfnQsoX7BvOt0vXs5d7GkMFZIqa
	 Luk1RmNsSVI4Rb0PFqAw1GPbyWzwiu+tFPAfwKUGwXluz1d9GtBTCBNzFMHZ0/qNUvDKt
	 ufS68svfVfU7rW39EQuFfLVTMv2psrlKrv0Qm7HjO3wjcA/+04XPNFHObnVBgLjSol722
	 xtQ3fQz3eHezzcKVS3OsVIz1BBSyaRzel8YrmjpfIPnT85VUlwMWq8pspJcKf7BKAUnW3
	 QdD4GrIe5ygfTD73221i3H/CcxjJGJ8jioV4e/jtZQ5kJvqFrkwsAJ0ZlF0DMjK1GjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041243;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=O32EQlpxmI/eOTuFzOrNBS98I9i6C9+dgHWaaKefxhE=;
	b=kS4Ch+AHti0LAHLMtprJu4sF9g1x4BaDNepWgzmuTLYFndc1+4viYj1+oKd47RtWWhWL
	 25JrbdCAwUm942KgKZgaGYnN2BNbWgT32cufhil+UFTgp1r0tmtDPzFxF2Nkh6B5UlIoI
	 34D6mHVQy9np7r3KevP4gCPlInMgfF4Ry8OHgsZ3u+dqZe1wpN6pOe1efyfXkuW29Cujc
	 V0FWrXfxKx5pwYmk4CrjdGazsSRQZ5E2jOiVGz0B7WuUCKla6f5Nryas7vyBhIyPppizt
	 uLsleNcvMzsKay28jE0KoKtOKHT7Vq+GXUSW8ZR6MkqV5IXIi5a1YTXikmF8LlvDJLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYgGq6Ld;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 150AD606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 15:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYgGq6Ld
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 295581F000D9;
	Wed, 23 Dec 2026 15:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798041242;
	bh=O32EQlpxmI/eOTuFzOrNBS98I9i6C9+dgHWaaKefxhE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eYgGq6Ldz1tsUkpkE9cN6q2Wd8SEZNsDIrPhGRN+xyQtqyqjhP+cY6TdjQYrVxGPN
	 A07Q3n48KznIjNb0WvWa3aaENlxsfnASDUcSRJ6DvMI32/Kp1gHu4hos9GVRRJP9sN
	 8qrbkHHUq9jin3RLt3cPr7vtLgjTRK4OyuShoRWTPgYCQf72IpaznJjBpM34xEA77d
	 dwTZPSHy9gSiCqOoyLgckrO0nX7kSt9dskjLR+IeXJjO6XGhn0cMrDamxsTv5Cxz7G
	 zBXpEL46M0M6/r3N8wSlG5MHDVg6SIhXXI7vfVBxxjK0K4MMlRjSgmGwhWxN6QaDeB
	 E3eyTVHpu1/OA==
Message-ID: <sashiko-outbox-286354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/irdma: Also close the failed HMC object type on
 create error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luyao Bai" <bailuyao1997@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261223154040.3411031-1-bailuyao1997@gmail.com>
References: <20261223154040.3411031-1-bailuyao1997@gmail.com>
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
Date: Wed, 23 Dec 2026 15:54:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/irdma: closing failed HMC type in caller violates
  create/destroy contract
--

commit d45f6a0f6d36b1a56d04152154ea1f24a7714577
Author: Luyao Bai <bailuyao1997@gmail.com>

RDMA/irdma: Also close the failed HMC object type on create error

This commit changes irdma_create_hmc_objs() to close the failing HMC
object type in addition to earlier types on error, and moves the SD
range check in irdma_sc_del_hmc_obj() ahead of the PD loop.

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
> =20
>  	return status;
>  }

[Severity: Medium]
Should rollback of the failed HMC object type happen inside
irdma_sc_create_hmc_obj() rather than calling irdma_close_hmc_objects_type()
for the failed type in irdma_create_hmc_objs()?

Adjacent HMC types can share 2 MiB SDs (512-byte aligned FPM bases) tracked
by u.bp.use_cnt.  Once irdma_sc_create_hmc_obj() rolls back its own state on
error, closing the failed type here will double-decrement u.bp.use_cnt on
shared SDs and free them early, so this change would have to be reverted.

Closing the failed type in the caller also leaves the -ENOMEM leak in
irdma_sc_create_hmc_obj()'s exit_sd_error path unfixed, since
irdma_prep_remove_pd_page() clears sd_entry->valid without freeing the DMA
pages and irdma_sc_del_hmc_obj() then skips them.

Rolling back inside irdma_sc_create_hmc_obj() on both -ENOMEM and
irdma_hmc_finish_add_sd_reg() failures handles both leaks at the right layer
without deleting an object type whose creation failed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223154040.3411=
031-1-bailuyao1997@gmail.com?part=3D1
