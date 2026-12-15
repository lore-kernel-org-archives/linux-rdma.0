Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378146;
	b=E240IdyC5nucIyVg48tVPnIg5Kg3CPZy2TZxMMVw4JZl1K5inPfqVpL5ObdFmnF/CtkW
	 Upv6ydFyd9lYZpYY4WZG4im9i2i8/L5W6v3VKs7bW7k8JlztjR7AxMICmTCTdNBlHkAs5
	 /2uyxZSQJueV8GZbyQ/Cyv8EpOw5pYqTCysoYhSluFSo2Tt90WZlZpqhX/gMVfdDF8mR0
	 VDdvXuRHuHxj0ERdJP9s5lw5/VFrfJx3cJIE6zkFBY9nlgOPJBHlDbgIavFSmJy0BVBRL
	 t+bcSQC+YG4in3/GITPcpPJJhEjZfbZiH04oimABZ0cXrBnJNz8bGZrUEIAosiySaMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378146;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IY579pG5u2d+8M5BfOcySK5qGPGc7PH6NWumYjD85PU=;
	b=bTJmUTx7GUWA16SvgsKJZrL8hDZMBXl1mZP/kuUHWQROaB35gBNThS/XgYsqbYdzxQd9
	 EFErpk7/bwPrHha05p3RYGygp49jzq4ZIPi2mkKOwyzvhD0WRm5P3mAlT39Cdc/f47ShC
	 xhZ7OAlUHeWPE4BF5Dd7i5ARiZeNt7aK04Lh3+RHTxAgMhSYL0aZLBy1IYUpHh0L9Q2VX
	 mmsYOD7tgTZJjeOuGBqkVNOtUJEx/s5LOdSGVQiQui0IeMX2LEgm2lC12ntq7a86Yx5BH
	 uvA8aKrR9pmq4TU67EUg4ZPM6Hiw1lOuTWCgpV6x35K3nY0V/ZDo5pvZciwQib72gIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ1bBmPq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A8606A32E
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 23:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SZ1bBmPq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE841F01565;
	Tue, 15 Dec 2026 23:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797378145;
	bh=IY579pG5u2d+8M5BfOcySK5qGPGc7PH6NWumYjD85PU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SZ1bBmPq95YRBRcQyWpjolm4wdMhIg0ZQ9WnzAqpa/HP73nRyMjyw1wiNkw9NAhtW
	 whNDY1uEIe5fNppu2xP+s/ehk6CjPHMXZXOggihfGrFWCvYIUfsEoq54vAukRhfMCp
	 leYQUUfUzl7a9X+xNu25vejUiMg5Hbt213CRea9zAeVDMhG890uN1jKd/uRfE7Id4k
	 qzyFJaI6RZsiizQxwBVhPGrs4/ECSZahK/DfNYbbowTV7WNCbP7gsVoEYZC070oxfL
	 Ztm0j73mBId9W1gjNmgxgHEDqrPrW0VomTtQnL4nRrcaCp6eThhGtK9DXdDsI6WaXh
	 r5h4bNUoA8F6w==
Message-ID: <sashiko-outbox-271626@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net v3 1/3] idpf: reset the device before removing
 the RDMA aux devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214234204.3449583-2-jmoroni@google.com>
References: <20261214234204.3449583-1-jmoroni@google.com>
 <20261214234204.3449583-2-jmoroni@google.com>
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
Date: Tue, 15 Dec 2026 23:42:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] idpf: WARN_REMOVE in idpf_remove() can be missed by concurrent
  irdma bind
--

commit a17200e6acd9bd280f750a0f4f1edab52b31cb8e
Author: Jacob Moroni <jmoroni@google.com>

idpf: reset the device before removing the RDMA aux devices

This commit reorders hard reset handling to trigger and wait for the HW
reset before deinitializing the core and removing RDMA auxiliary devices,
and adds IIDC_RDMA_EVENT_AFTER_RESET and IIDC_RDMA_EVENT_WARN_REMOVE
notifications for irdma.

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
> =20
>  	/* Be a good citizen and leave the device clean on exit */

[Severity: Low]
Can a concurrent irdma bind miss IIDC_RDMA_EVENT_WARN_REMOVE here and stall
idpf_remove()?

If no auxiliary driver is bound when idpf_idc_issue_reset_event() runs, it
drops IIDC_RDMA_EVENT_WARN_REMOVE without recording any removal state on
cdev_info.  Because cdev_info->adev->dev.type is NULL, __device_driver_lock=
()
does not acquire the parent PCI device lock during auxiliary probe, so a
concurrent modprobe irdma or auxiliary sysfs bind can still probe while
idpf_vc_core_deinit() is running:

CPU0 (idpf_remove)                 CPU1 (irdma bind)
idpf_idc_issue_reset_event(
  ..., IIDC_RDMA_EVENT_WARN_REMOVE)
  !adev->dev.driver -> returns
idpf_vc_core_deinit()
  idpf_ptp_release()
                                   ig3rdma_core_probe()
                                     irdma_ctrl_init_hw()
                                     idpf_idc_vport_dev_ctrl(..., true)
                                       ig3rdma_vport_probe()
  idpf_deinit_task()
    idpf_vport_dealloc()
      ig3rdma_vport_remove()
        destroy CQP fails
        idpf_idc_request_reset()
        irdma_wait_hw_reset()      <-- stalls 30s
  idpf_idc_deinit_core_aux_device()

Because idpf_deinit_task() tears down vport auxiliary devices before
idpf_idc_deinit_core_aux_device() runs ig3rdma_core_remove(), a destroy CQP
timeout during vport teardown requests a reset that idpf_vc_event_task()
ignores (IDPF_REMOVE_IN_PROG is set), blocking idpf_remove() in
irdma_wait_hw_reset() for the full 30-second timeout.  Recording persistent
removal state on cdev_info or unplugging the core auxiliary device before
vport teardown would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214234204.3449=
583-1-jmoroni@google.com?part=3D1
