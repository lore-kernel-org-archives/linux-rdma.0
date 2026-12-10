Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871940;
	b=vidVT4wdgHyxWcBDK/uNopU16DhK6uCYkUxJlvX1jpRbUIw0G7t1XuP8bSmqfyJou89s
	 JbO6gwZu4HoNOqVM475unidUOTIoUKzdXAtFTBZ4iOg+khvrqmPvXv98yeL8G4CKa+W0s
	 NgoKquE/eDag0o34P9gGOIAuwYKfC3BTS+D+TFxkSuBaN/0H5K+CYAJpEZPtSP5/8HLH1
	 ac1WJSP/sAZfvwGF5BjSWsmIXc7iBp0xIwxGtaUvP5U21aopmhjMY1u/kYp6q1Pt3tHxA
	 dj1cJPIe96+pB2DsVa/4mkEUc/iuY9u5grr3QnU7HBsgYm8CMQgunZcGmVpLRG7Yjaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871940;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=10LG3yASJcIB83WLygDKqBMc3xudooiUqgcAXiQunQc=;
	b=glPOEoqWedZsfS1aMkkrHyld4UIc20CvEpAzdexGj/zEtEUo0SVoy7MsoNZRgECGK+gg
	 Q3uU3u2Mtdau+YeRhdNUhoREVoQLguKZd5vJ4aRsrPKtGbHAlUFIYwOEytCeFI2mAbZ/c
	 z65LOHCR0k2+SBsuhuUZrPB/9RPGKJX2h13H5sLxssZqH6bcuSCXPBXxwGZjSHlPXUFez
	 RKg2c1HnkFNIBpQUaTP7pOturuXmDYzqwL7QzbSAZE360Z44P5zfEV4Prizt+ymPIHIjL
	 KEu79cxSOvwD/A6Sml1ufoGWUeXNepmdbHnXvO4SfhiaaJU+O+/xBSH0IfqjbpO4WEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WC2VwmfM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD54C606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WC2VwmfM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E4DF1F00A04;
	Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871940;
	bh=10LG3yASJcIB83WLygDKqBMc3xudooiUqgcAXiQunQc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WC2VwmfMOqloWdxAu3p2UU68d/sz+alkZD3ase4hAiKVv5wp5i/1dpLKGwz/Q+t8/
	 Wr6KX3twVnGIo73zC4k83uCCBecMlROx+H1zp25Fz6jFSrm/JfvPvd8bO+uApPQE9D
	 /qlNK9D9ZjDBT+WTOnrqr4FL0P5YjN7GJBqoEALv/D0UXPvEdxS61KLsAUw0/iSrSo
	 C9iKgQ6q2WBJoPQV2beRBjka3zxq1zjMyO/3BWlp7xuO/+hpiHjAZMzX5qy/fQx7jL
	 2nx4U+h2cXp0dGoLSQVg6fi5A40DRj8y3ywdjkmVD15TLqfbUyK/Zctz70WltDQM5H
	 ydCxmoJtVeoVw==
Message-ID: <sashiko-outbox-260021@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 2/3] RDMA/irdma: Wait for reset completion
 before releasing memory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-3-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-3-jmoroni@google.com>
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
Date: Thu, 10 Dec 2026 03:05:40 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/irdma: idpf_remove() and idpf_shutdown() stall 30s on
  reset_comp
- [Medium] RDMA/irdma: ig3rdma_core_probe() deadlocks 30s on device_lock
  during reset
--

commit 9c8f5bc4739cd0f31f4df4d99e610f997abe6847
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for reset completion before releasing memory

This commit makes destroy-related CQP commands wait up to 30 seconds for
the idpf AFTER_RESET event when a reset is pending, returning success once
the hardware reset completes instead of failing immediately or releasing
DMA-accessible memory early.

> diff --git a/drivers/infiniband/hw/irdma/ig3rdma_if.c b/drivers/infiniban=
d/hw/irdma/ig3rdma_if.c
> index b3e49e5bef104..f7f91c8fd82af 100644
> --- a/drivers/infiniband/hw/irdma/ig3rdma_if.c
> +++ b/drivers/infiniband/hw/irdma/ig3rdma_if.c

[ ... ]

> @@ -182,6 +184,9 @@ static int ig3rdma_core_probe(struct auxiliary_device=
 *aux_dev,
>  	if (err)
>  		goto err_cfg_rf;
> =20
> +	/* idpf supports "reset done" notification */
> +	rf->hw_reset_wait =3D true;
> +
>  	err =3D irdma_ctrl_init_hw(rf);
>  	if (err)
>  		goto err_ctrl_init;

[Severity: Medium]
Can setting rf->hw_reset_wait before idpf_idc_vport_dev_ctrl() cause a
30-second deadlock on device_lock(&aux_dev->dev) if a CQP command times
out during probe?

ig3rdma_core_probe() runs with device_lock(&aux_dev->dev) held and
synchronously registers the vport IB device via idpf_idc_vport_dev_ctrl()
-> ig3rdma_vport_probe() -> ib_register_device().

During registration, ib_mad_port_open() allocates a CQ and creates a GSI
QP.  If a CQP command times out there, irdma sets rf->reset, queues
vc_event_task, and the error unwind destroys the CQ/QP and waits on
rf->reset_comp:

CPU0 (probe)                      CPU1 (vc_event_task)
------------                      --------------------
device_lock(&aux_dev->dev)
ig3rdma_core_probe()
  rf->hw_reset_wait =3D true
  ... -> ib_mad_port_open()
    create_mad_qp() timeout
      rf->reset =3D true
      queue vc_event_task
    ib_free_cq()
      irdma_wait_hw_reset()       idpf_vc_event_task()
        wait(&rf->reset_comp)       idpf_init_hard_reset()
                                      idpf_idc_issue_reset_event()
                                        device_lock(&aux_dev->dev)
                                          <-- blocked on CPU0

idpf_idc_issue_reset_event() takes device_lock(&aux_dev->dev) to send
IIDC_RDMA_EVENT_WARN_RESET before triggering the hardware reset, so
rf->reset_comp only wakes after the 30-second timeout.  The unwind then
frees CQ/QP DMA memory before the hardware reset has even started.

[ ... ]

> @@ -211,6 +216,7 @@ static void ig3rdma_core_remove(struct auxiliary_devi=
ce *aux_dev)
>  	struct iidc_rdma_core_dev_info *cdev_info =3D idc_adev->cdev_info;
>  	struct irdma_pci_f *rf =3D auxiliary_get_drvdata(aux_dev);
> =20
> +	complete_all(&rf->reset_comp);
>  	idpf_idc_vport_dev_ctrl(cdev_info, false);
>  	irdma_ctrl_deinit_hw(rf);
>  	ig3rdma_decfg_rf(rf);

[Severity: Medium]
Is calling complete_all(&rf->reset_comp) in ig3rdma_core_remove() too late
during idpf_remove() and idpf_shutdown()?

Both paths set IDPF_REMOVE_IN_PROG, cancel adapter->vc_event_task, and
then call idpf_vc_core_deinit():

drivers/net/ethernet/intel/idpf/idpf_virtchnl.c:idpf_vc_core_deinit() {
    ...
	idpf_deinit_task(adapter);
	idpf_idc_deinit_core_aux_device(adapter);
}

idpf_deinit_task() removes the vport auxiliary devices synchronously
(ig3rdma_vport_remove() -> irdma_ib_unregister_device()) before
idpf_idc_deinit_core_aux_device() calls ig3rdma_core_remove().

If rf->reset is already set without rf->hw_reset_done, or a destroy CQP
command times out during ib_unregister_device(), idpf_vc_event_task()
exits immediately because IDPF_REMOVE_IN_PROG is set.

Neither IIDC_RDMA_EVENT_AFTER_RESET nor ig3rdma_core_remove() can then
wake rf->reset_comp.  Teardown stalls for 30 seconds per PCI function or
VF, bypassing idpf_shutdown()'s 500 ms timeout.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D2
