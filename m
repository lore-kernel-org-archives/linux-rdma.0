Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128909;
	b=sv2zGHMec1xZYDugmFxo/NbPWFcbpsRvmOL1CQKX2KOVMabCnR6ecBzOaD7TX2mHF3nf
	 VbaoYUi6ohO3Wh8sxSbupA7kanYVRHroW2/gPrxfxiUrTeVswntFxoirVeavNZ5Tivv1k
	 IyE9agAEBWIhQsXZh1njibNXVcR7J1vkEpqeS5Bz3+jJUm8v9IUXR28Ue8lnmvur1J0bm
	 H1EiIBHw+NTBbhtc7y7sBXlMgokyV86O2NDogXLL+0H9wIewSVHmRzN/2qstcWoahYkPZ
	 vAktXIaMio7smHQBMqTIl1GQ3jrRrOajA5cTaTlTzCnlUKkmGxSv2Q4HzFFmRSK3jxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128909;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JzU+hIs0HFY7eE+Zgpug4lwav1bNsXTOkZSUnSmACvY=;
	b=Oor5rNHjSFjIewAIr1Wd9ZYpJpEJIgMtUMv3kcmtCmxLgr3nc7lEPOqAQg+EehkF4xZ+
	 af66qIgfdugm5UthJemOPk7vzfGwwTlCefdAPzL8kqssIpPs3HHhECiQ5Gqr/fQNq0jy/
	 6FXPiKKIYTKWUJ/uYKSzjVJlXvQQF9VmmQhLgXD+cdYw+GtRK/qrWQLD2xPUEH+CORHQ8
	 C+h1zM7oLOfFm0h2yFQPj4UeQFS6pWVWuG8tJYZYwe32qit80EALcY0+naslWVRueUe8w
	 ng4uCUC6o/TDE45jI1Q+wosPFzyUKdRhD1gA9yj4a5QYe/CT+YYYFJMFZAXCmYZcbeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OelDCRsa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88692606A329
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OelDCRsa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46F6C1F01563;
	Sun, 13 Dec 2026 02:28:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128909;
	bh=JzU+hIs0HFY7eE+Zgpug4lwav1bNsXTOkZSUnSmACvY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OelDCRsa78ZXFe0SA4Yj3bP/EYSXAT1r7goMrB2cJtXFK9pHvyIDgFSNvIPZOw7Bm
	 53z9KevSmaku16YAmn9ga+lzBKCRxvj04KzcKvxZ9x1ChIAvCEiALglvU7g3LUedNW
	 DY8S+e3iBj4jwl/Ui37Lk0jrX8DueF7r0Ypk/R+FCqi5ipizM4WokjVm89PHt9bHrR
	 O3L2R8botEQ9aqZwxSxAM225onW1JulvVaucspFq/o8NWpogX14vH1m7pXnCYjoasF
	 M4DygWCCEvumW+ua80dR3jmikoVygRAZFv4PftNEtBP3aQOtZ1vUUvmixN/KqJ3WiF
	 /wMHc6Jme0VfA==
Message-ID: <sashiko-outbox-266219@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v2 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261212022755.747945-3-jmoroni@google.com>
References: <20261212022755.747945-1-jmoroni@google.com>
 <20261212022755.747945-3-jmoroni@google.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/irdma: device_lock inversion with AFTER_RESET in
  ig3rdma_core_remove()
--

commit 3f4abd2dcd2706903520cc24e4e9db63663ee0bb
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for reset completion before releasing memory

When a destroy CQP command fails due to a pending reset on idpf, this
commit waits up to 30 seconds for IIDC_RDMA_EVENT_AFTER_RESET before
returning success, and completes the wait early on WARN_REMOVE or during
core removal when no reset has started.

> diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniban=
d/hw/irdma/ig3rdma_if.c
> index b3e49e5bef104..e7a88e0c135bb 100644
> --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c

[ ... ]

> @@ -211,6 +225,12 @@ static void ig3rdma_core_remove(struct auxiliary_dev=
ice *aux_dev)
>  	struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info;
>  	struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> =20
> +	/* Reset events cannot be delivered during core removal. If idpf has
> +	 * not started a reset, it cannot start one until removal is done, so
> +	 * stop waiting. Otherwise, let the destroys wait for the timeout.
> +	 */
> +	if (!rf->hw_reset_started)
> +		complete_all(&rf->reset_comp);
>  	idpf_idc_vport_dev_ctrl(cdev_info, false);
>  	irdma_ctrl_deinit_hw(rf);
>  	ig3rdma_decfg_rf(rf);

[Severity: Medium]
Can leaving rf->reset_comp incomplete here invert
device_lock(&aux_dev->dev) against IIDC_RDMA_EVENT_AFTER_RESET?

During an idpf hard reset, idpf_init_hard_reset() delivers WARN_RESET and
polls for reset completion while holding adapter->vport_ctrl_lock.  If
rmmod irdma or sysfs unbind enters ig3rdma_core_remove() in that window,
it holds device_lock(&aux_dev->dev) while waiting for AFTER_RESET:

CPU0 (rmmod / unbind)             CPU1 (idpf_init_hard_reset)
---------------------             ---------------------------
                                  mutex_lock(&adapter->vport_ctrl_lock)
                                  idpf_idc_issue_reset_event(WARN_RESET)
                                    rf->reset =3D true
                                    rf->hw_reset_started =3D true
device_lock(&aux_dev->dev)
ig3rdma_core_remove()
  idpf_idc_vport_dev_ctrl(false)
    ...
    irdma_dereg_mr()
      irdma_wait_hw_reset()
        wait_for_completion_timeout(&rf->reset_comp, ...)
                                  idpf_idc_issue_reset_event(AFTER_RESET)
                                    device_lock(&aux_dev->dev)
                                      <-- blocked until 30s timeout

Both driver removal and idpf LAN recovery stall for 30 seconds with
adapter->vport_ctrl_lock held and LAN netdevs detached.

When irdma_wait_hw_reset() times out, rf->hw_reset_done is still false
even though the reset already completed.  irdma_dereg_mr() then returns
-EBUSY, triggering WARN_ON(!list_empty(&ufile->uobjects)) in
uverbs_destroy_ufile_hw() and leaking the pinned user MR pages.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212022755.7479=
45-1-jmoroni@google.com?part=3D2
