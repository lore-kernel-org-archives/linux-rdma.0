Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871940;
	b=GCPRnCgUUZVcpfukeGd+khpkDpT9nurJ7fRN0Ix/wuVGRQoWry+60M31+Du7i0/WTxWJ
	 N44DrEBtgHY2Wc4UNC9rtN3qjZBPmGqaDonJH4jW/MPB8gl/fXiWyIJcXx8EXs4JZ2dFJ
	 8xzXiJri4CrdBiO7hvqmwri+rSHTjq8G8i/BzbFuL0djJJBtBuRKP6qufkq2PqTqwgEZo
	 ZAltbqg3TMJQAx3BBPZdBCxm4xV9HlUo03slgD1u0wau0M9Xdjnb4Apb9JL2UE+RZa6B4
	 5C01Klj05bUNzQen342qPrVEtq6wZc+p+/p5t8tuyFEwpEtv/1mTlNEzYPusVaSYLVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cVJvW1H66TQ++ZjsAzE5m0+cG7M5TuGdbFAaLWbYTbQ=;
	b=S4z45GD4lQQV7enFBd1LO2mJUXMuxpEv4P5Fyg535JuPAwM5Gh1x+NPs8qC6QeMEJxAG
	 M9UDGs1DEgryFfiLRhk2FwSCyRGNTDIdB3+Bd8hTQ0449+M9hw0xyPMuGpJS169//k7ZD
	 YQ5ihOiSU1SScZJo20yH6+na914hfw1M8oxF/TjlSoa2tYUAcYb0y79uD/SbharP5pxfe
	 WDc8CQUhYPTV1QvpMbaDzodSD8XbuEFHZdOJ25xqh/A/v96ekAzavE4x3kg007nP59xdR
	 wM2RVkpgXFzjUjQwywHExbBT8BYWTtUNM6x8YTIlCSBvk6QmznYx4qcVfPgXjjkkFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOwUxHNR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEFC606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iOwUxHNR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D403A1F0092B;
	Thu, 10 Dec 2026 03:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871940;
	bh=cVJvW1H66TQ++ZjsAzE5m0+cG7M5TuGdbFAaLWbYTbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iOwUxHNRUaaeZdEuzQBECT46Lhd+roHpnqIUr9wZe8tJtVXa9pfNd+fzI1+UbnGYo
	 UeHotwtx3CmpQcwmg5zaira5aXkVih2kXhr2MM0mQMhvkvGGzhYIZwFvCTVn+j46/Q
	 2OVQheDndFx6uEYyeyesyanm17Lt2V8vdFvdnN/wus9BznfMRpevNz0zoHOV3HIa8H
	 3wHgx7SRRSiHlhcr8jzq5jXJn/Sy14dP+V7cxdXHvVxmwUEcfWmLPKvFgMecQpvboq
	 Uq/Pn1AAWArounKyz3vB3C+lm7dUYnTOAL3q8wqNoZrXSH4L3CJbjacPNoR9wug8sC
	 eZDte6oRjxoHA==
Message-ID: <sashiko-outbox-260020@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 1/3] idpf: reset the device before removing the
 RDMA aux devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-2-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-2-jmoroni@google.com>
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
Date: Thu, 10 Dec 2026 03:05:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: idpf_idc_issue_reset_event() device_lock prevents
  remove reset wait
--

commit f7b7871d713d506edf33306ae8f897d1ca50f4cf
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit delays core and default mailbox deinitialization in
idpf_init_hard_reset() until after the hardware reset completes, and adds
a new IIDC_RDMA_EVENT_AFTER_RESET event delivered before removing the
RDMA auxiliary devices.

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
>  		dev_err(dev, "Unhandled hard reset cause\n");
>  		err =3D -EBADRQC;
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
> +
>  	/* Reset is complete and so start building the driver resources again */
>  	err =3D idpf_init_dflt_mbx(adapter);
>  	if (err) {

[Severity: Medium]
Can delivering IIDC_RDMA_EVENT_AFTER_RESET under device_lock() in
idpf_idc_issue_reset_event() prevent ig3rdma_core_remove() from waiting for
the hardware reset to complete, leading to DMA-after-free on a concurrent
driver unbind?

idpf_init_hard_reset() sends IIDC_RDMA_EVENT_WARN_RESET and sleeps in
idpf_check_reset_complete() while the RDMA core auxiliary device stays bound
and unlocked.  If sysfs unbind runs during that window, it holds
device_lock(&cdev_info->adev->dev) and blocks IIDC_RDMA_EVENT_AFTER_RESET:

CPU0 (idpf_init_hard_reset)         CPU1 (sysfs unbind)
---------------------------         -------------------
idpf_idc_issue_reset_event(WARN_RESET)
  /* rf->reset =3D true */
reg_ops->trigger_reset(...)
idpf_check_reset_complete()
  /* sleeps for seconds */
                                    device_release_driver_internal()
                                      device_lock(&cdev_info->adev->dev)
                                      ig3rdma_core_remove()
                                        complete_all(&rf->reset_comp)
                                        irdma_ctrl_deinit_hw(rf)
                                          dma_free_coherent()
                                            <-- DMA-after-free
idpf_idc_issue_reset_event(AFTER_RESET)
  device_lock(&cdev_info->adev->dev)  /* blocks on CPU1 */

Because ig3rdma_core_remove() cannot wait for an event that requires
device_lock(), commit "RDMA/irdma: Wait for reset completion before releasi=
ng
memory" wakes rf->reset_comp early with rf->hw_reset_done still false.

Teardown then skips hardware destroy commands (since rf->reset is true) and
frees DMA memory for control queues and IB resources, while also waking any
irdma_wait_hw_reset() callers before the hardware reset finishes.

Signaling reset completion without taking device_lock(&cdev_info->adev->dev)
would let ig3rdma_core_remove() wait for the hardware reset before freeing
DMA memory.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D1
