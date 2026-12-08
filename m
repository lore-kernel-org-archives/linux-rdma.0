Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743037;
	b=3r35sn5p+mEJH6kqsS9HPz9GUT7Ha5WB4HPPe3JSb50f1xhKYuThB6J7LJhrWgf2VsZx
	 H9C/APMhFmJKcLmQDVipoELfMIUIUXvV2RKejvEs38ZcgFL6LSmrdd1cGc8W5kumHcbYr
	 PvkQx9CXZUVRXZL8AwWoNlEiJy33atsTC+AfHRWkHbJIDNFWMt8fGN2K2gkMnivCnBfaI
	 G4LtALlPbiSWlIaaZvB3fsyxVHAlTERSDqLqAXMNy7a7cD2QPpvljVLYEIKmi1wtY6Fq6
	 3fv+34wTp2l6DAzZuvofLn/jE0+bnRYYZk9lnaJFMAYR1RqEW196SrZS9mfZ8ro8YiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AaXkR1fRCuZirAj3i6HAVgjua9UAuiIVwsD3a2m3CCU=;
	b=Okm7CLuc+gydjO9J7HJNlhmu5I4bC6RmJ05lAerymQkfANri3+LvRW3bV82koYzOx6Ln
	 hrp/3o6CL1rR7Vp6vjKqq1h1H47lnKkfHqr/aV8ODi05OT4k+d2cRCXL/R2ylFs6wtbiZ
	 +H8wqzV8Rsep4Lb9iLp1ThVaVU2lSAZ21E1ayzIJl3u5QAGHIb2A1UvTlpwXl5KKSnmfu
	 LZ7CM/YeCSB0eTG5Qui46z9i9lFipE1MJa7SaI/l+w5/QOwg7Tc46ZWZ5an/0IRvjhym2
	 ly+WtcgK6riFBo5X8pPk07794gNrc3FBW65YENjpjX8nx1Cak+IuuV80ADnZ8U8YWYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktzgDnTx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BDA1606A680;
	Tue,  8 Dec 2026 15:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktzgDnTx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E6CD1F00A04;
	Tue,  8 Dec 2026 15:17:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743037;
	bh=AaXkR1fRCuZirAj3i6HAVgjua9UAuiIVwsD3a2m3CCU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ktzgDnTxxZQVovB+T7KfEONEx/nNDKhjivvyKgl6clrfVg41DAQcXoTH0lXnIIRK1
	 bGxXl3q2bi5pvttoIJgrFpQG+fc2Tbxyi33Porqfm8SJYhyZy+QJQ7RGhsgrn+8pNa
	 pY2dQzN/KGa0E894tnWjTF0WdCIQlpyTUUF8Pf3s1P4KkYMjDRf8do6AfOJJHVheYL
	 fjmSUQcicEGFDCKvBkbT838JkVkQqPCsSnQ2HEBAiBL4dIHO5TdChinR3TZ+jteSXd
	 YVkHXEe5MXSQ3kaj1JWRu+wvE7vHZKrWTqsMV2tj5PzyUi+xUtk56IteTbVoVZeJCw
	 MnqYkxeRY4HFQ==
Message-ID: <sashiko-outbox-256870@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 5/5] net: mana: use the reported HWC queue
 depth
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.5@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
 <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.5@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 15:17:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mana: redundant RCU waits in mana_hwc_destroy_queues()
  on HWC rebuild
- [Low] net: mana: unmarked concurrent access to HWC init report fields
--

commit c46838adbb88b39503178fa4ff1f93c316b37620
Author: Long Li <longli@microsoft.com>

net: mana: use the reported HWC queue depth

This commit rebuilds the HWC at the PF-reported queue depth when it fits
in the 4 KiB descriptor rings and the reported message sizes match the
bootstrap buffers, enforcing the negotiated message size limits and
falling back to a depth-one channel if rebuilding or testing fails.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index bf0d2ba43a186..3b3b06b5b8216 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -819,6 +836,15 @@ static int mana_hwc_establish_channel(struct hw_chan=
nel_context *hwc,
>  	u32 cq_id;
>  	int err;
> =20
> +	hwc->hwc_init_q_depth_max =3D 0;
> +	hwc->hwc_init_max_req_msg_size =3D 0;
> +	hwc->hwc_init_max_resp_msg_size =3D 0;
> +	hwc->hwc_init_max_num_cqs =3D 0;
> +	hwc->hwc_init_cq_id =3D 0;
> +	gc->hwc.pdid =3D INVALID_PDID;
> +	hwc->dest_vrq_id =3D 0;
> +	hwc->dest_vrcq_id =3D 0;
> +
>  	gc->hwc.doorbell =3D INVALID_DOORBELL;
>  	WRITE_ONCE(hwc->hwc_init_error, 0);
>  	init_completion(&hwc->hwc_init_eqe_comp);
> @@ -839,9 +865,9 @@ static int mana_hwc_establish_channel(struct hw_chann=
el_context *hwc,
>  	if (err)
>  		return err;
> =20
> -	*q_depth =3D hwc->hwc_init_q_depth_max;
> -	*max_req_msg_size =3D hwc->hwc_init_max_req_msg_size;
> -	*max_resp_msg_size =3D hwc->hwc_init_max_resp_msg_size;
> +	report->queue_depth =3D hwc->hwc_init_q_depth_max;
> +	report->max_req_msg_size =3D hwc->hwc_init_max_req_msg_size;
> +	report->max_resp_msg_size =3D hwc->hwc_init_max_resp_msg_size;

[Severity: Low]
Can these plain stores and loads on the hwc_init_* fields race with
mana_hwc_init_event_handler()?

The HWC EQ IRQ is already active before mana_smc_setup_hwc() and remains
active after GDMA_EQE_HWC_INIT_DONE, which is why hwc_init_cq_id and
hwc_init_max_num_cqs use WRITE_ONCE() in the handler and READ_ONCE() here.

Zeroing all five fields with plain stores and reading hwc_init_q_depth_max,
hwc_init_max_req_msg_size, and hwc_init_max_resp_msg_size without READ_ONCE=
()
(along with their plain stores in mana_hwc_init_event_handler()) leaves a
data race if an early or duplicate GDMA_EQE_HWC_INIT_DATA event arrives.

Using WRITE_ONCE() and READ_ONCE() for all five hwc_init_* fields would keep
accesses consistent.

[ ... ]

> @@ -942,6 +972,33 @@ static void mana_hwc_clear_cq_table(struct gdma_cont=
ext *gc)
>  	vfree(cq_table);
>  }
> =20
> +/* Setup is private; runtime teardown has unpublished and drained sender=
s. */
> +static void mana_hwc_destroy_queues(struct hw_channel_context *hwc)
> +{
> +	struct gdma_context *gc =3D hwc->gdma_dev->gdma_context;
> +
> +	mana_hwc_clear_cq_table(gc);
> +
> +	if (hwc->cq) {
> +		mana_hwc_destroy_cq(gc, hwc->cq);
> +		hwc->cq =3D NULL;
> +	}

[Severity: Medium]
Does mana_hwc_destroy_queues() perform three back-to-back synchronize_rcu()
waits on every HWC rebuild?

When the PF reports a queue depth in [2, 8] with 4 KiB message sizes,
mana_hwc_rebuild_channel() calls mana_hwc_teardown_queues() ->
mana_hwc_destroy_queues() on every normal probe and resume, and a second
time if the rebuild falls back to bootstrap.

Inside mana_hwc_destroy_queues(), mana_hwc_clear_cq_table() runs the first
synchronize_rcu().  Next, mana_hwc_destroy_cq() calls mana_gd_fence_eq() ->
mana_gd_deregister_irq(), which unlinks the EQ and runs a second
synchronize_rcu().

Immediately after, mana_gd_destroy_queue() -> mana_gd_destroy_cq() sees
eq->eq.child_cq[0] still populated in mana_gd_detach_cq() and calls
synchronize_net(), running a third synchronize_rcu() outside rtnl_lock even
though the parent EQ was already fenced.

Because MANA probes synchronously, these sequential grace periods add up
linearly across devices on boot and resume.  Unlinking gc->cq_table,
gic->eq_list, and eq->eq.child_cq[] before a single synchronize_rcu() would
eliminate the two redundant waits.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v14.a50d19af5d5=
945c699eae0cbc4b94128.0@linux.microsoft.com?part=3D5
