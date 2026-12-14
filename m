Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258080;
	b=emrhx7V7s0dmd4w9uGVKjcGBc90bCodc0iDrTf2F/Y2ZCXvpElROX8BnbP5g44CH9wFy
	 bcb6Fd0e8ogHKla9Xvkue1MA3xE84Tk9A6WIdDokVMj5yHUVyV9XaUZCfBFD56cDUzjAx
	 Wj3Q32ZUp+zYBbz9rO8KZSUSWLrn51DtiWJ25FxPN/KHi+fOCh0gywF3Bk0Acv5Uw2xiP
	 bX3BESovYcCxPYlbSsr20cPkeD9SI3FSaGd471y9RkDuqwFu5BSAXrHx5J+3cgUbGAxdj
	 hANZO7T2QhZX5sfZ9RH6dbJkyqU/q80SUTq2plQKnVHqgrdf4/PFor/SVbBuSL6rSlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NY+I2RRDCzqdW9UrjsaZtP7VISIrIkkg9lgSXzt5O00=;
	b=EttFNTbLA/SNz+RE/jBOi4LV/xsScd9pTaehhuph3NeKXiRxONZSzgM5ByY2zzMoAqVZ
	 ACN82+DVVup/K6ogSwuwOn3Nnw+5XipqPCikSKQk4duv4U7yCJjt5HkscoDHy0A1AWG9t
	 2lzRRtLaH3X4aXXXeiW8NilJ7iFl9dkND1Qif2KTHsgOXQbU2SPZUuyG8y/hifiFkNvzc
	 Wa7/ahrWeVD5IfM91iLU4i0mYwTz4HxV44MrN6it9CLIqbJe88oHzvpSSX2ErvrpWqBDf
	 8QGkq5R4u/nSHaH8+wYZN4dP3g/w077USmFJqUS3Xu3NB2oibSX7kFh5YzKQBnci7JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evK5odkn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555F2606A31D;
	Mon, 14 Dec 2026 14:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=evK5odkn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F731F00936;
	Mon, 14 Dec 2026 14:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258080;
	bh=NY+I2RRDCzqdW9UrjsaZtP7VISIrIkkg9lgSXzt5O00=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=evK5odkn6rXkVFjTef7PYJ3KYW3JpxB5L7pIm4GZEENeDJtOSKpuJ+ThHDogB0ozE
	 n3LhPbKia7IqbZEBtdo6n+XAsJbiamJXFGtMaenxWtW424+WNewn/jekvji1uKaVuJ
	 pjTq79gHSF3G7T4cIVGtB24Se7+ek6/+9tOP2qAhSwXrPuvzm+LasKs9v85seGxWBC
	 jnFSw5aXyOJp7KQQVMlmWHqRd46Z3X/Jrg/AYrD1i8kw2P1CrQCOzMtxBVM5x5GUvR
	 t4UN1zvdw9oUQTapF7LUZ8zdCeqte53hX4cAl1A+U5Jvua/jmBD4rMxKlM7G5ygnO6
	 4kflAjcbHjcSg==
Message-ID: <sashiko-outbox-268677@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v15 1/4] net: mana: track when the HWC has been
 handed to the PF
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.1@linux.microsoft.com>
References: <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.0@linux.microsoft.com>
 <hwc-v15.2ab7d14ab27f49cbbc958e47ac938cd0.1@linux.microsoft.com>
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
Date: Mon, 14 Dec 2026 14:21:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mana: eq_fenced skips synchronize_rcu() in
  mana_hwc_destroy_channel()
- [Low] net: mana: missing Fixes trailers on standalone HWC bug-fix
  commit
--

commit e5d3c65a1c215fa710c458719e2f6f9586059581
Author: Long Li <longli@microsoft.com>

> net: mana: track when the HWC has been handed to the PF
>
> mana_hwc_destroy_channel() currently uses gc->max_num_cqs > 0 to decide
> whether to send SMC_MSG_TYPE_DESTROY_HWC. That conflates PF ownership of
> the HWC with whether the VF happened to receive the
> HWC_INIT_DATA_MAX_NUM_CQS event: if establishing the HWC times out or
> fails before that event arrives, the PF already owns the HWC buffers and
> doorbells, yet teardown skips SMC_MSG_TYPE_DESTROY_HWC. Conversely, the
> device-reported max_num_cqs and cq_id are written directly to live GDMA
> state during IRQ handling before gc->cq_table is allocated.
>
> Report from mana_smc_setup_hwc() whether the setup request was written
> to the SMC aperture, store that in hwc->setup_active, and tear down the
> PF HWC whenever setup_active is set. Stage hwc_init_max_num_cqs and
> hwc_init_cq_id in hw_channel_context, validate them before allocating
> gc->cq_table, and publish gc->max_num_cqs and gc->cq_table with
> smp_store_release() paired with smp_load_acquire() in the EQ completion
> and throttle readers.
>
> During teardown, unpublish gc->cq_table and detach the HWC CQ from its
> parent EQ before destroying the EQ so a single RCU grace period drains
> all IRQ readers before freeing gc->cq_table, the HWC CQ/comp_buf, or
> any HWC structures. Clear queue->cq.parent on detach so destroying the
> CQ after its parent EQ does not dereference the freed EQ.
>
> Signed-off-by: Long Li <longli@microsoft.com>
> Signed-off-by: Wei Hu <weh@microsoft.com>

[Severity: Low]
This fixes standalone DMA and IRQ use-after-free bugs in HWC setup and
teardown.  Should it include:

  Fixes: 62ea8b77ed3b ("net: mana: Improve the HWC error handling")
  Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network=
 Adapter (MANA)")

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index fb9f38f65911c..1803870c1cf7b 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -811,31 +834,50 @@ int mana_hwc_create_channel(struct gdma_context *gc)
>  void mana_hwc_destroy_channel(struct gdma_context *gc)
>  {
>  	struct hw_channel_context *hwc =3D gc->hwc.driver_data;
> +	struct gdma_queue **cq_table;
> +	bool eq_fenced;
> +	int err;
> =20
>  	if (!hwc)
>  		return;
> =20
> -	/* gc->max_num_cqs is set in mana_hwc_init_event_handler(). If it's
> -	 * non-zero, the HWC worked and we should tear down the HWC here.
> +	if (hwc->setup_active) {
> +		err =3D mana_smc_teardown_hwc(&gc->shm_channel, false);
> +		hwc->setup_active =3D false;
> +		if (err)
> +			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
> +	}
> +
> +	/* Unpublish cq_table before fencing the EQ so a single RCU grace
> +	 * period drains all IRQ/completion readers before any HWC or table
> +	 * memory is freed.
>  	 */
> -	if (gc->max_num_cqs > 0) {
> -		mana_smc_teardown_hwc(&gc->shm_channel, false);
> -		WRITE_ONCE(gc->max_num_cqs, 0);
> +	cq_table =3D gc->cq_table;
> +	WRITE_ONCE(gc->cq_table, NULL);
> +
> +	eq_fenced =3D hwc->cq && hwc->cq->gdma_eq &&
> +		    hwc->cq->gdma_eq->eq.msix_index !=3D INVALID_PCI_MSIX_INDEX;
> +
> +	if (hwc->cq) {
> +		mana_hwc_destroy_cq(gc, hwc->cq);
> +		hwc->cq =3D NULL;
>  	}
> =20
> -	if (hwc->cq)
> -		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
> +	if (cq_table && !eq_fenced)
> +		synchronize_rcu();
> =20
> -	synchronize_rcu();
> +	WRITE_ONCE(gc->max_num_cqs, 0);
> +	vfree(cq_table);

[Severity: Medium]
Can eq_fenced cause mana_hwc_destroy_channel() to skip synchronize_rcu()
and free cq_table while mana_gd_intr() is still reading it?

mana_hwc_destroy_cq() now detaches gdma_cq and clears queue->cq.parent
before destroying gdma_eq, so the later mana_gd_destroy_cq() no longer
calls synchronize_net().  That leaves mana_gd_deregister_irq() as the
only RCU grace period when eq_fenced is true, but it can return early
without unlinking the EQ or calling synchronize_rcu():

drivers/net/ethernet/microsoft/mana/gdma_main.c:mana_gd_deregister_irq() {
	...
	msix_index =3D queue->eq.msix_index;
	if (WARN_ON(msix_index >=3D gc->num_msix_usable))
		return;
	...
}

During mana_gd_setup(), if GDMA_QUERY_MAX_RESOURCES returns
resp.max_msix =3D=3D 0, mana_gd_query_max_resources() overwrites
gc->num_msix_usable with 0 before returning -ENOSPC.  Unwind then calls
mana_hwc_destroy_channel() before remove_irqs(), while eq_fenced is true
for msix_index 0:

CPU0                              CPU1 (<hardirq>)
                                  mana_gd_intr()
                                    rcu_read_lock()
                                    mana_gd_process_eqe()
                                      cq_table =3D smp_load_acquire(...)
mana_hwc_destroy_channel()
  WRITE_ONCE(gc->cq_table, NULL)
  mana_hwc_destroy_cq()
    mana_gd_deregister_irq()
      /* 0 >=3D 0, returns early */
  /* eq_fenced: no synchronize_rcu */
  vfree(cq_table)
                                      cq =3D READ_ONCE(cq_table[cq_id])
                                        <-- use-after-free

Calling synchronize_rcu() unconditionally when cq_table is non-NULL (or
having mana_gd_deregister_irq() report whether it actually fenced the EQ)
would avoid relying on the upfront eq_fenced check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v15.2ab7d14ab27=
f49cbbc958e47ac938cd0.0@linux.microsoft.com?part=3D1
