Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743036;
	b=gXkpGcFzbeVvw4P4UH2+j+muzdAEVK2eEtVw7qGTGx3XARcNiiNyLRK4+kRM4/TsbRPY
	 b9G+vauPpILFJfPyzSH2xs3jGSwD9MChkpwQcea0ZGQ8rcxOv3omfr7dqrEnJ0PsbGz5I
	 o1Dw+euPpCVxpgAEF7PdddEppDGyZUoJ65dkBtMR+yDAIEPlB8WKFhm5l3MTzKlzUvMnu
	 V2x32+1njcVQP5pBtl6xuyonS7QuNkO+2kanwZ66RtzZeLTZR+X+aXkNXXhWpGRa+2m96
	 RfvgY8edddrRohYaAyGWPovKkKeJtKqI3brVEZcRUlUCoXgaoMnOLwNB9SBSui24HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743036;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vnLZ1jdYSlbgSY7Y8IE2dsUDa5hStxFCmEpT+v9uOd0=;
	b=drdSFlHuiJWYYOn4ZV+cIMjcyvUuu70EllaRgn8DjKdpyIld/3I8ODlzjDa0Itfbr7dj
	 t852vLUgqG9HAmf2ckXeAq0/MaM914rKx5SAVEgQjFb5iw2uMY5tHyqNSar3yufgqQSBR
	 cLT4v4Hy4wVFSQ3JhU3CDllaLQ3Y4yzJ8kMTA1mJUZ/yBbxw2xNjGa07/UDigSn/E8J4L
	 gischKudUq5vWpeUfjccx7xz/wrSH+nJSAxbwy9MBbno9XE2WQWwpJCMTfZjXyFxoBAmp
	 OvAvPZA9vIplYKWbd0/8I4m2j5ksrpvpa7B9qk3S9aYgmhadKuK5ls+87FeBJfsBQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3MbOj7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B0A606A32F;
	Tue,  8 Dec 2026 15:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k3MbOj7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 160761F0092B;
	Tue,  8 Dec 2026 15:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743036;
	bh=vnLZ1jdYSlbgSY7Y8IE2dsUDa5hStxFCmEpT+v9uOd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=k3MbOj7hfsUnBfcFG+F3BwQuNJPxTZGQnUdjI0OGzSKXph1U7/ZB0sy9iUW5LvI3d
	 mmlw8H/dW4AMmtxGAWhO5wLFDKda65CbwC/MEOawRte85tvD/NAazY6XTVvvjbjGZ3
	 O8CMfMLvINMOwvRAsCIwCkGOYUcC8kBzs21KOhUKG8Ua/dYD3O2dpTEcaHFeGVeCbu
	 CEk/D9jYOX445xo4GHPSFDE8chUolEyWSPFzsTMl6aA/5PrMlHMGQqw/I9zMrc/TRu
	 sj0vUdIC6uyn1PuVyp1p63Gw3uyMAQGiRcFkMPY0d6cy/havmVtPfZQpwZOEfgWrn4
	 eU6+jc5ArNpTw==
Message-ID: <sashiko-outbox-256867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v14 2/5] net: mana: keep HWC queues until the
 PF acknowledges teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Hu" <weh@linux.microsoft.com>
Cc: linux-rdma@vger.kernel.org, linux-hyperv@vger.kernel.org
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.2@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0@linux.microsoft.com>
 <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.2@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 15:17:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mana: mana_gd_resume() bypasses HWC retention on RDMA
  probe error
- [Medium] net: mana: mana_hwc_free_retained_channel() leaks coherent
  DMA on unbind
--

commit 2a22d1829ead932d038a43380c23b0365199c8a5
Author: Long Li <longli@microsoft.com>

net: mana: keep HWC queues until the PF acknowledges teardown

This commit serializes shared-memory HWC transactions and keeps HWC queue
DMA allocations alive until the PF acknowledges DESTROY_HWC, fencing IRQ
dispatch on teardown failure and preventing probe or resume failures from
escalating to PCI rescans when teardown is unacknowledged.

Link: https://lore.kernel.org/r/179527856753.3135.1812581824985082274@kerne=
l.org

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net=
/ethernet/microsoft/mana/gdma_pci.c
> index 208dadbcf977c..e002ecebf8cb9 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c

[ ... ]

> @@ -714,7 +720,7 @@ static int mana_gd_resume(struct pci_dev *pdev)
> =20
>  	err =3D mana_gd_setup(gc);
>  	if (err)
> -		return err;
> +		goto check_hwc;
> =20
>  	err =3D mana_probe(&gc->mana, true);
>  	if (err)
> @@ -728,6 +734,10 @@ static int mana_gd_resume(struct pci_dev *pdev)
> =20
>  cleanup_gd:
>  	mana_gd_cleanup(gc);
> +check_hwc:
> +	/* Keep the binding and DMA handles for a later DESTROY retry. */
> +	if (gc->hwc.driver_data)
> +		return -ENOTRECOVERABLE;
>  	return err;
>  }

[Severity: Medium]
Can a mana_rdma_probe() failure in mana_gd_resume() bypass the check_hwc
guard and escalate to a PCI rescan?

If mana_gd_setup() and mana_probe() succeed but mana_rdma_probe() fails
with -ETIMEDOUT or -EPROTO (for example in mana_gd_register_device()),
mana_gd_resume() calls mana_rdma_remove() and returns err directly,
skipping cleanup_gd and check_hwc.

mana_serv_reset() then treats -ETIMEDOUT or -EPROTO as a trigger for
mana_serv_rescan(), removing the PCI device and immediately re-probing.
If DESTROY_HWC fails during mana_gd_remove(), this abandons the retained
HWC coherent DMA allocations and can allocate another set on re-probe.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/n=
et/ethernet/microsoft/mana/hw_channel.c
> index 130b249318f20..39a0ed32e43c7 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -871,9 +979,44 @@ void mana_hwc_destroy_channel(struct gdma_context *g=
c)
>  	kfree(hwc);
>  	gc->hwc.driver_data =3D NULL;
>  	gc->hwc.gdma_context =3D NULL;
> +}
> =20
> -	vfree(gc->cq_table);
> -	gc->cq_table =3D NULL;
> +static void mana_hwc_free_retained_wq(struct hwc_wq *wq)
> +{
> +	if (!wq)
> +		return;
> +
> +	kfree(wq->msg_buf);
> +	kfree(wq->gdma_wq);
> +	kfree(wq);
> +}
> +
> +/* Final disposal after IRQ and service-work teardown, not a retry path.
> + * Free only software state: unacknowledged HWC DMA allocations stay liv=
e.
> + */
> +void mana_hwc_free_retained_channel(struct gdma_context *gc)
> +{
> +	struct hw_channel_context *hwc =3D gc->hwc.driver_data;
> +
> +	if (!hwc)
> +		return;
> +
> +	gc->hwc.driver_data =3D NULL;
> +	mana_hwc_clear_cq_table(gc);
> +
> +	if (hwc->cq) {
> +		kfree(hwc->cq->gdma_eq);
> +		kfree(hwc->cq->gdma_cq);
> +		kfree(hwc->cq->comp_buf);
> +		kfree(hwc->cq);
> +	}
> +
> +	mana_hwc_free_retained_wq(hwc->txq);
> +	mana_hwc_free_retained_wq(hwc->rxq);
> +	kfree(hwc->caller_ctx);
> +	mana_gd_free_res_map(&hwc->inflight_msg_res);
> +	kfree(hwc);
> +	gc->hwc.gdma_context =3D NULL;
>  }

[Severity: Medium]
Does mana_hwc_free_retained_channel() leak the six coherent HWC DMA
allocations and violate the DMA-API unbind contract on PCI surprise
removal?

On PCI surprise removal or forced VF revocation, MMIO reads return
0xFFFFFFFF and mana_smc_teardown_hwc() times out.  Because teardown does
not check pci_dev_is_disconnected(), mana_hwc_free_retained_channel()
frees only the wrapper structs and skips mana_gd_free_memory().

This permanently leaks all six HWC coherent DMA allocations and triggers
WARN(1) in dma_debug_device_change() on BUS_NOTIFY_UNBOUND_DRIVER under
CONFIG_DMA_API_DEBUG.  Checking pci_dev_is_disconnected() on final
teardown would allow freeing the DMA buffers when the device is gone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/hwc-v14.a50d19af5d5=
945c699eae0cbc4b94128.0@linux.microsoft.com?part=3D2
