Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796871941;
	b=q0QpAEecruS07B5Dit5GFSXYsx7DlFnSEHj9YquWdL2QrAlU1Gp04qiFJHbIdDGbV7Bu
	 d/Hv6D5mFQyVWfCtEhN06mBHOmRVbvtplCZJT5i8SFFZcMg2LqLRz/ZE96zetxoDhmDHr
	 acKXJL7oB4Ml+3MF45REp9JQto/I7fQKKr+LgY1GNp5p1C0CuFKNSzXGWpbOLooi2o/e7
	 gZuzeFz1JVwYqG+3ZEhsRB/lA1XjZj4dvf0egPTpc6KM0EpdNZOGi0LhCpIunQB0wxdjG
	 WER+KYzCAPqoW0yGy9KXpujIYoGPXnvSHnAxF5eJvgtnGRcBx9Qwum6nLl8w3983ifw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796871941;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jjKhEyvIeOiR8bB2XJdhlOS5pY6h9ymzwntfqB2WTGI=;
	b=A1WbBy22Q/aQWJu5srWTYW4siPydakiXG4Dyan602719VHSyReoveK3YOjQWaU+QCxtY
	 5jnhpdZVhwnWzYBPdkfMDcEPCJ1pe4xJ8HjyXyMaJvdhta9RhOgei5lKOENonXyNMsFDd
	 h5H4kMMpuJ1p88TYVnUTTcSBHLAxj3PaGPjFaAbsnMa3RXchSEG1pL09353Ua9XCbT3++
	 f7iegD0FORLP3ASkba3R98bAIFKn2KmoQD25/TvQMbqP3eIkBrtwyoabP158EGyBYRj7w
	 fV9IUFdrrbstpB1r4gvSXY/Sp8CosKgzHgTPjqG245aB8MKsi3SdDuFPlBt8mCwHvpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2X2hP+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77AF1606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 03:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2X2hP+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 078801F00A04;
	Thu, 10 Dec 2026 03:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796871941;
	bh=jjKhEyvIeOiR8bB2XJdhlOS5pY6h9ymzwntfqB2WTGI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g2X2hP+7tN0FHvvPOhISXuHAvW7k7CbkvX5ZMdrOdpcpGA37R6w65VKUpluz85JnZ
	 XxGqfBhbq7xbAPgZUCtUHhJ0JWdQuglLwfyKgPlku1dh3vOmPSA1cBlYqhwjbyKmGp
	 ULoRtfvXbJpW+SDl+MSvufTJBbFx6NryIw0OgjW5tH5nfAZrXEfuQyRzBD1j/ywL9p
	 vCpyNGBTH+/J7r4ZQPLc9/ZrhMXzNvlYR5OBvxivAVVHXGWwiUcUbYATULsZxeHPtS
	 e9xwoJ+adOMRD9vQDikMELkYE3K3O5tKaFl1aajFIQhxDs09qh3BuZd0166PZT9NTX
	 bnlFhzV0dl9Gw==
Message-ID: <sashiko-outbox-260022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a
 dma-buf revoke fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacob Moroni" <jmoroni@google.com>, intel-wired-lan@lists.osuosl.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209030522.1257086-4-jmoroni@google.com>
References: <20261209030522.1257086-1-jmoroni@google.com>
 <20261209030522.1257086-4-jmoroni@google.com>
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
- [High] RDMA/irdma: irdma_wait_hw_reset() deadlocks during idpf
  remove/shutdown
- [Medium] RDMA/irdma: irdma_umem_dmabuf_revoke() ignores false
  irdma_wait_hw_reset()
--

commit f3c2c8863ae9d425cb6755c5fbb7791a472f5b23
Author: Jacob Moroni <jmoroni@google.com>

RDMA/irdma: Wait for the reset when a dma-buf revoke fails

This commit exports irdma_wait_hw_reset() and calls it from
irdma_umem_dmabuf_revoke() after requesting a device reset when MR
deregistration fails.

> diff --git a/drivers/infiniband/hw/irdma/verbs.c b/drivers/infiniband/hw/=
irdma/verbs.c
> index 9cc1b65eea267..7fd56a12a0516 100644
> --- a/drivers/infiniband/hw/irdma/verbs.c
> +++ b/drivers/infiniband/hw/irdma/verbs.c
> @@ -3723,6 +3723,7 @@ static void irdma_umem_dmabuf_revoke(void *priv)
>  			iwdev->rf->reset =3D true;
>  			iwdev->rf->gen_ops.request_reset(iwdev->rf);
>  		}
> +		irdma_wait_hw_reset(iwdev->rf);
>  	}
>  }

[Severity: High]
Can irdma_wait_hw_reset() deadlock for the 30-second timeout during
idpf_remove() or idpf_shutdown()?

Both idpf_remove() and idpf_shutdown() set IDPF_REMOVE_IN_PROG and cancel
vc_event_task before calling idpf_vc_core_deinit().  Once
IDPF_REMOVE_IN_PROG is set, idpf_vc_event_task() returns immediately, so
reset requests never run and irdma_hw_reset_done() is never called.

Inside idpf_vc_core_deinit(), idpf_deinit_task() unplugs the vport
auxiliary devices before idpf_idc_deinit_core_aux_device() runs
ig3rdma_core_remove(), which is the only removal path that calls
complete_all(&rf->reset_comp).

If irdma_hwdereg_mr() fails during idpf_deinit_task() ->
ig3rdma_vport_remove() -> irdma_dereg_mr(), irdma_wait_hw_reset()
self-deadlocks for 30 seconds because ig3rdma_core_remove() cannot run
until idpf_deinit_task() returns.

A concurrent dmabuf exporter hits the same deadlock on dma_resv_lock:

CPU0                              CPU1
----                              ----
idpf_remove()
  set_bit(IDPF_REMOVE_IN_PROG, ...)
  cancel_delayed_work_sync(...)
  idpf_vc_core_deinit()
    idpf_deinit_task()
      ig3rdma_vport_remove()
                                  dma_resv_lock(dmabuf->resv)
                                  irdma_umem_dmabuf_revoke()
                                    request_reset() /* dropped */
                                    irdma_wait_hw_reset() <-- waits 30s
        irdma_dereg_mr()
          ib_umem_dmabuf_revoke()
            dma_resv_lock(...) <-- blocks on CPU1

Once the 30-second timeout expires with rf->hw_reset_done still false,
ib_umem_dmabuf_revoke_locked() unmaps and unpins the pages while the
hardware has not been reset (on an idpf VF, idpf_vf_trigger_reset() is a
no-op once IDPF_REMOVE_IN_PROG is set), leaving a DMA-after-free window.

[Severity: Medium]
Can ignoring the false return from irdma_wait_hw_reset() still allow
DMA-after-free when a reset is not confirmed?

Because irdma sets disassociate_ucontext, open uverbs contexts with
dmabuf MRs do not pin the irdma module, so rmmod irdma can enter
ig3rdma_core_remove() while a revoke is waiting in irdma_wait_hw_reset().

Driver detach holds device_lock(&cdev_info->adev->dev), blocking
idpf_idc_issue_reset_event() from delivering the reset event, while
ig3rdma_core_remove() calls complete_all(&rf->reset_comp) immediately
with rf->hw_reset_done still false.

irdma_umem_dmabuf_revoke() then returns without checking the result, and
ib_umem_dmabuf_revoke_locked() unmaps and unpins the dmabuf while the
STAG is still active in hardware.

A 30-second timeout in irdma_wait_hw_reset() has a similar effect: it
calls complete_all(&rf->reset_comp) with rf->hw_reset_done false, so
both the current and any later revokes on the device return immediately
without waiting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209030522.1257=
086-1-jmoroni@google.com?part=3D3
