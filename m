Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128909;
	b=xxuyvjteOSPgdQG2sDopO4n46XnkHls1DpJD4VS1G1R02V/plm6ydswontKgjMcKqTQ3
	 jy0ifV7RwwrpY7RoGExCBM8NCqnCyWGJywTbreUUAFpdzRkW/UZoT+blTI0A1XGiuQiG1
	 VMBdJDhH2TZoPS95uAhruHfEJu8Mir+mRGpmfsGCl4qGCn+hIxuEzsHpC9h+/4lt2XXuJ
	 Bu33Hi4TVD6+e+iMrIX2owmew5orSI1nxyg+4gk24ZPX7uaww3hPvNBZV7JYAOXQJ7QKu
	 EKGGUIn0HqAUftdMm3PKEuqX/ODVFFJgpALbF3ewkNVJdw8GgI1la/KuDkWjG/gml2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FUb48G0uYoRRgUa4f6tFgMT+OmwaOrtwP43BuSVy0OE=;
	b=vgAWzJl7rvvTtZai+xx1N+vqP+TyFJsekSS6ACw2COQLzDkopaU+vRCgL5EH62/2I6Vp
	 uP6tASAEwdjOIN0GEiSAUPD96Tvt0AProiu6K9Je4se0ZDubpO8WRIQfrWB4LcU7R6KZE
	 7qvr/bSS+Q0capL3fesMoqfIqT+UGHyUCVfgoD/3IB92htxYn5Ykpnl5UW+Oic1w/fsqD
	 aECdZTj/tyyf3LpjhuzXPnB9j47TLLAByy7ekKK/AN6gwFgOBldAoJa7kNaWzfZ6M4ja+
	 iNJRXa0w9FCSr5cbKaqDSpNPE5AFY4RX8UBTwBmbQAONPQ3ab0zwXWQjVLj5y2AutGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHMYk41G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4753F606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 02:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XHMYk41G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE6DB1F00936;
	Sun, 13 Dec 2026 02:28:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128908;
	bh=FUb48G0uYoRRgUa4f6tFgMT+OmwaOrtwP43BuSVy0OE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XHMYk41GAhAp8S0k6ShHrHnJd7hX2RbJGJEBPg7QJjG0IEcTI2q/0XYw16kVBOJs9
	 jUiFKXbfZ+u3J716BeXpi6CsmGdHkGVSovdZ6lI9nLRfO7DQgXw9KxBaIdBWP7+QED
	 ewpdHJV4aeaqIiJ0ha40NTlgu9poyWziUygz/NMk2vr4B6w7iI+daT2c6+FY3FmnZD
	 LYb2i1ohZSYWVz7p/G0svLtp4sCdrZkk6Fwh3QPCp+eqz4hJhlDxnxhGW6zX+5kEqL
	 zqI43UvPM9Q4KcSR0De2jrfLCTCKWTbPO2T6ShN9SRLyBnwAOaCuxIO6MT0ggExOEa
	 /2eVwejo0fjpA==
Message-ID: <sashiko-outbox-266218@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 1/3] idpf: reset the device before removing
 the RDMA aux devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212022755.747945-2-jmoroni@google.com>
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-2-jmoroni@google.com>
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
Date: Sun, 13 Dec 2026 02:28:28 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] idpf: device_lock in idpf_idc_issue_reset_event() causes 30s
  stall on unbind
- [Medium] idpf: deferring idpf_vc_core_deinit() leaves PTP active on
  reset and timeout
- [Low] idpf: WARN_REMOVE in idpf_remove() can be missed by concurrent
  irdma bind
--

commit b827583d4224d000d737687504a4dff00748aad9
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit triggers the hardware reset and waits for completion before
calling idpf_vc_core_deinit() and removing the RDMA auxiliary devices.  It
also adds IIDC_RDMA_EVENT_AFTER_RESET for post-reset notification and
IIDC_RDMA_EVENT_WARN_REMOVE for remove and shutdown paths.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/eth=
ernet/intel/idpf/idpf_lib.c
> index f0ebc0f186204..795e1f15cfa57 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
> @@ -1939,15 +1939,16 @@ static void idpf_init_hard_reset(struct idpf_adap=
ter *adapter)
>  	/* Prepare for reset */
>  	if (test_bit(IDPF_HR_DRV_LOAD, adapter->flags)) {
>  		reg_ops->trigger_reset(adapter, IDPF_HR_DRV_LOAD);
> -	} else if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> -		bool is_reset =3D idpf_is_reset_detected(adapter);
> -
> -		idpf_idc_issue_reset_event(adapter->cdev_info);
> +	} else if (test_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		/* Notify the RDMA driver that a reset is pending. It will be
> +		 * notified again after the reset completes before the aux devs
> +		 * are removed.
> +		 */
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_WARN_RESET);
> =20
> -		idpf_vc_core_deinit(adapter);
> -		if (!is_reset)
> +		if (!idpf_is_reset_detected(adapter))
>  			reg_ops->trigger_reset(adapter, IDPF_HR_FUNC_RESET);
> -		idpf_deinit_dflt_mbx(adapter);
>  	} else {

[Severity: Medium]
Does deferring idpf_vc_core_deinit() leave the PTP clock registered and
idpf_ptp_do_aux_work() running throughout the reset and indefinitely if
idpf_check_reset_complete() times out?

Previously, idpf_vc_core_deinit() called idpf_ptp_release() before
trigger_reset(), cancelling the 500ms aux worker and unregistering the PHC.
On a PF with IDPF_PTP_DIRECT access, idpf_ptp_read_src_clk_reg_direct() and
idpf_ptp_get_sync_device_time_direct() do not check idpf_is_reset_in_prog()
or 0xFFFFFFFF responses, so they keep writing cmd_sync, reading clock
registers, and returning 0 with bogus or all-ones timestamps to userspace
and cached_phc_time.

Gating direct PTP MMIO accesses on idpf_is_reset_in_prog(adapter) or
calling idpf_ptp_release() before triggering the reset would avoid this.

[ ... ]

> @@ -1962,6 +1963,13 @@ static void idpf_init_hard_reset(struct idpf_adapt=
er *adapter)
>  		goto unlock_mutex;
>  	}
> =20
> +	if (test_and_clear_bit(IDPF_HR_FUNC_RESET, adapter->flags)) {
> +		idpf_idc_issue_reset_event(adapter->cdev_info,
> +					   IIDC_RDMA_EVENT_AFTER_RESET);
> +		idpf_vc_core_deinit(adapter);
> +		idpf_deinit_dflt_mbx(adapter);
> +	}

[Severity: Medium]
Can delivering IIDC_RDMA_EVENT_AFTER_RESET under
device_lock(&cdev_info->adev->dev) in idpf_idc_issue_reset_event() cause a
30-second stall when irdma is unbound or unloaded during a reset?

CPU0                              CPU1
idpf_init_hard_reset()
  mutex_lock(&vport_ctrl_lock)
  idpf_idc_issue_reset_event(WARN_RESET)
  reg_ops->trigger_reset()
  idpf_check_reset_complete()
                                  device_release_driver_internal()
                                    device_lock(&cdev_info->adev->dev)
                                    ig3rdma_core_remove()
                                      idpf_idc_vport_dev_ctrl(..., false)
                                        ...
                                          irdma_wait_hw_reset()
                                            wait_for_completion_timeout()
  idpf_idc_issue_reset_event(AFTER_RESET)
    device_lock(&cdev_info->adev->dev)  <-- blocks 30s on CPU1

With commit "RDMA/irdma: Wait for reset completion before releasing memory",
rf->hw_reset_started is already set when ig3rdma_core_remove() runs, so it
skips complete_all(&rf->reset_comp) and waits in irdma_wait_hw_reset() while
destroying IB resources (such as ib_mad's GSI QP1/CQ).  That blocks
idpf_init_hard_reset() from delivering AFTER_RESET while vport_ctrl_lock is
held, and when the 30-second timeout expires rf->hw_reset_done is still
false, causing irdma_dereg_mr() to fail with -EBUSY and leak pinned pages.

Two DMA-after-free paths also remain on concurrent unbind: if no vport IB
device is bound, ig3rdma_core_remove() enters irdma_ctrl_deinit_hw() without
calling irdma_wait_hw_reset() and frees AEQ, CEQ, CCQ, HMC, and CQP DMA
memory while the reset is still in progress; if unbind acquires device_lock
between idpf_idc_request_reset() and WARN_RESET, !rf->hw_reset_started is
still true so it completes reset_comp early and frees DMA memory before
trigger_reset() runs.

Signaling reset completion via state or a completion on cdev_info without
taking device_lock(&cdev_info->adev->dev) would let ig3rdma_core_remove()
wait cleanly for the hardware reset.

[ ... ]

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/et=
hernet/intel/idpf/idpf_main.c
> index 21be83dc82b1b..30c9ccd4cb839 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_main.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
> @@ -134,6 +134,11 @@ static void idpf_remove(struct pci_dev *pdev)
>  	if (adapter->num_vfs)
>  		idpf_sriov_configure(pdev, 0);
> =20
> +	/* The reset task cannot run any more. Tell the RDMA driver not to wait
> +	 * for a reset while its devices are removed.
> +	 */
> +	idpf_idc_issue_reset_event(adapter->cdev_info,
> +				   IIDC_RDMA_EVENT_WARN_REMOVE);
>  	idpf_vc_core_deinit(adapter);

[Severity: Low]
Can a concurrent irdma bind miss this one-shot IIDC_RDMA_EVENT_WARN_REMOVE
event and stall idpf_remove() for 30 seconds?

CPU0 (idpf_remove)                CPU1 (modprobe / sysfs bind)
idpf_idc_issue_reset_event(WARN_REMOVE)
  /* !adev->dev.driver, dropped */
idpf_vc_core_deinit()
  idpf_ptp_release()
                                  ig3rdma_core_probe()
                                    /* rf->reset_comp uncompleted */
                                  ig3rdma_vport_probe()
  idpf_deinit_task()
    idpf_vport_dealloc()
      idpf_idc_deinit_vport_aux_device()
        ig3rdma_vport_remove()
          /* CQP destroy fails -> waits 30s for reset_comp */
  idpf_idc_deinit_core_aux_device()  <-- not reached until timeout

Because idpf_idc_issue_reset_event() drops the event when no driver is bound
and idpf_deinit_task() tears down vport auxiliary devices before
idpf_idc_deinit_core_aux_device() runs ig3rdma_core_remove(), any CQP
destroy failure during vport removal waits for an AFTER_RESET that
vc_event_task will never send once IDPF_REMOVE_IN_PROG is set.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.7479=
45-1-jmoroni@google.com?part=3D1
