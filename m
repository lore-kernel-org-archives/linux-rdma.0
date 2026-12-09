Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833497;
	b=szmXE1Pcc1JRwLoUp+wa7QrejgShjJAdGa/nL0tFcGtNKJtY/83/oa8/vleW9Z2apWJn
	 /jnWHc3H9hwvLvmRG0hI/UxAcs6hU/FQIHD+fcJS0ksQwK1Wj0JnDWO8nrTIzfj2uZAaH
	 zdey36r4P7jB1uPoG/QwAxLgEe+15WIoRCMPEVCQ0gyyVBfZoHbkNFXSDbz7/ASd/FAL5
	 IG6WXrMOdIVkFX4+8gRJzHlVinLP55//NxmatbGy/qrragcoCRnuoe8kaOBQJ5SAk5tke
	 Fe7lSp8YEPTicrRMeMi6g/2hEqb8pNFiaXI6IkIPAihDaPYlSVMDygrjTzMFXUGWAZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VEZ1D31qcLx1A8o+ySfXmZIcYL3X10LXMrsj/oEaE0g=;
	b=ASeJjia+cxadz3mKWlPpeweHhc6lZy6jNNrtaFuSSr1E/0uKkpWreDaB8ksHyJpPIcv/
	 YGnHDE+pksmAYPHKULlLJc/jOe+yAhJ6ZIsKl2Bj8VFbRh9z01HUEuMzyCrtrm0f/mE06
	 FXgGowUKPgvZ/GmC1p/o85jlVf6omAOwwZVOau/9BGHwxnWWZNSLXJ6CSJnOOvVhrBjD4
	 Ae8RaSwXClZ8JMHNwOvLgVDEXOlZxmpdnM/B790JBZ43BoZxgm4F/F4a2FOsMVjz246oR
	 nwAvPpFNLv56zDpjn3O/70iIViXOLm5srLVw1IqHWW6P/jZdBK/tD88vA00rHlrN9lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnz84RBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C133606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 16:24:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnz84RBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE0A1F0092B;
	Wed,  9 Dec 2026 16:24:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833496;
	bh=VEZ1D31qcLx1A8o+ySfXmZIcYL3X10LXMrsj/oEaE0g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jnz84RBA29/YAptg1XHSjzw0B7tKlBamDNdE2DPvbmVgliVPVRpnY1rGV8/0Kub+4
	 Ul1jYSWEtP54BRrSEizjY3kNuHT5ly72NiHU4UXHsYSeRrwfdQJz/8Xso87c5Rlnwn
	 e6iICHIl9EH9fXMlF2gHqDTt8QWsHsh7O6R9Dt12FzdPx/4QzaiUpI9RsPoMklpDNd
	 SH8ND6TmHDCFpwgA6Hp1Tvm5U552WSVc4qnw26izhMTZLBGJJsFveLcHpbMiRjxfut
	 Dc4vmjaNlL7gxow7wNDvFLxB4HOWFsAxNHmpTlTdSSC/FnvE9Dov70cYnRyPsB93CK
	 1e2a2hO277ANA==
Message-ID: <sashiko-outbox-259160@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4] net/rds: do not leave ic->i_cm_id pointing at a
 freed cm_id
Reply-To: sashiko-reviews@lists.linux.dev
To: "Piyus Kedia" <piyus@iiitd.ac.in>, linux-rdma@vger.kernel.org
In-Reply-To: <20261208162436.291968-1-piyus@iiitd.ac.in>
References: <20261208162436.291968-1-piyus@iiitd.ac.in>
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
Date: Wed, 09 Dec 2026 16:24:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/cma: rdma_destroy_id_and_clear() advertises unsound
  lockless reader API
- [Low] RDMA/cma: rdma_destroy_id_and_clear() omits free/locking
  contract in doc
--

commit 1f94e02ea43e65e617b7060692dc2f542bf5b6b6
Author: Piyus Kedia <piyus@iiitd.ac.in>

net/rds: do not leave ic->i_cm_id pointing at a freed cm_id

This commit adds rdma_destroy_id_and_clear() to clear the caller's pointer
under handler_mutex before destroying the rdma_cm_id, and updates RDS to use
it along with READ_ONCE()/WRITE_ONCE() on ic->i_cm_id and a NULL check in
rds_ib_post_reg_frmr().

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index 337a49d1acf72..d3ced8c4e8236 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c
> @@ -2126,6 +2126,17 @@ void rdma_destroy_id(struct rdma_cm_id *id)
>  }
>  EXPORT_SYMBOL(rdma_destroy_id);
> =20
> +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp)
> +{
> +	struct rdma_id_private *id_priv =3D
> +		container_of(*idp, struct rdma_id_private, id);
> +
> +	mutex_lock(&id_priv->handler_mutex);
> +	WRITE_ONCE(*idp, NULL);
> +	destroy_id_handler_unlock(id_priv);
> +}
> +EXPORT_SYMBOL(rdma_destroy_id_and_clear);
> +
>  static int cma_rep_recv(struct rdma_id_private *id_priv)
>  {
>  	int ret;

[Severity: Medium]
Should RDMA core export rdma_destroy_id_and_clear() when it cannot make
lockless reads of *idp safe against use-after-free?

destroy_id_handler_unlock() calls _destroy_id(), which frees id_priv
synchronously via kfree(id_priv) with no RCU grace period, refcount, or
reader exclusion.  Any lockless reader that loads *idp before
WRITE_ONCE(*idp, NULL) can still dereference freed memory:

CPU0                                CPU1
rds_ib_post_reg_frmr()              rds_ib_conn_path_shutdown()
  i_cm_id =3D READ_ONCE(ic->i_cm_id)    rdma_destroy_id_and_clear(...)
                                        mutex_lock(&id_priv->handler_mutex)
                                        WRITE_ONCE(*idp, NULL)
                                        destroy_id_handler_unlock(id_priv)
                                          _destroy_id() -> kfree(id_priv)
  ib_post_send(i_cm_id->qp, ...)  <-- use-after-free

Exporting this helper bakes an unsound lockless-reader pattern into a
permanent RDMA core API, and it breaks rdma_cm's convention of passing
struct rdma_cm_id * by value by mutating caller-owned memory under CMA's
internal handler_mutex.  Synchronizing RDS's FRMR paths against
rds_ib_conn_path_shutdown() would close the use-after-free without adding
this helper to RDMA core.

> diff --git a/include/rdma/rdma_cm.h b/include/rdma/rdma_cm.h
> index d639ff889e649..346c7b9b86fc1 100644
> --- a/include/rdma/rdma_cm.h
> +++ b/include/rdma/rdma_cm.h
> @@ -168,6 +168,20 @@ struct rdma_cm_id *rdma_create_user_id(rdma_cm_event=
_handler event_handler,
>    */
>  void rdma_destroy_id(struct rdma_cm_id *id);
> =20
> +/**
> + * rdma_destroy_id_and_clear - Destroys an RDMA identifier and clears the
> + *   caller's pointer to it.
> + *
> + * @idp: Where the caller keeps the identifier.
> + *
> + * *idp is set to NULL under the identifier's handler lock, in the same
> + * critical section that stops further event callbacks: an event handler=
 for
> + * the identifier has either returned before the pointer is cleared or is
> + * not called again.  Code that reads *idp without a lock sees NULL from=
 then
> + * on rather than a pointer to freed memory.
> + */
> +void rdma_destroy_id_and_clear(struct rdma_cm_id **idp);
> +
>  /**
>   * rdma_restrict_node_type - Restrict an RDMA identifier to specific
>   *   RDMA device node type.

[Severity: Low]
Does this kernel-doc omit the lifetime and locking preconditions of
rdma_destroy_id_and_clear()?

The comment advertises that lockless readers of *idp see NULL rather than a
pointer to freed memory, without warning that _destroy_id() frees id_priv
synchronously with no RCU grace period, so readers that loaded *idp before
the clear still hit a use-after-free unless externally synchronized.

It also leaves caller preconditions undocumented: *idp must be non-NULL and
serialized against concurrent writers or destroyers (container_of(*idp, ...)
runs before locking handler_mutex), and the function cannot be called from
within the identifier's event handler callback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208162436.2919=
68-1-piyus@iiitd.ac.in?part=3D1
