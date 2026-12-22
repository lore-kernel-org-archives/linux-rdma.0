Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931639;
	b=L9dKwva1y35wEPXjB75agO5ZbPefQaY29sJE0VC2zNX57C3nqpCqy5+1m3AQm27KbZ6O
	 xbcSS9qcT45l52RK+tw5/EtS2Yb3oV8smiO/pCM/zkZNdg1CNv07KgXhrmz87b1avjSzU
	 ooMIW3KLz/smvHNArkhnSsbldAmt3ry5NXPxNsehCQrfDi7ALfB0O2+YMa3QZCgmteIJ7
	 1zo6CEZQzpdshT4sIf3uJLCRGQSWusOuRZRQwNWwnaf7JzdrhPAaT2qff/kcIfKFfriSN
	 IB3T5dRtXwf3ckzQQwok37P+gUU47JhT3P0CuCkdP3nKTu9ObHhQRffVWSX8iz3yLWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931639;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1qkSm35JYjQ2qpGWbv8tICkT+I3CRZiKOmn05D0Pz74=;
	b=HWZmIGpPS+5n/qRLfhSSLYv1NRkzJS1A7IWxKOFTjh5xFfUCuT85adm5N7zk+F8Tps8Z
	 Xi5LK4kxG/CNaHd3YoUyJf83FFY7qw/5yAHqCdLKolt2wewdxRvMEkWgaPutKm7OUDiCZ
	 9qloll8jts3sRUKnnrsdZkegzmn+O2je34Lfg6tbfLJ5iQgJ9imfMD5DsotZ03GfXUOL3
	 cD2ZbP9fV+poSm0pu4YHFdOUQ4u0AZkZ6xXqNaveXqUWfTSBQ/SjgUdGx3WWiXYOqjfyj
	 iGUK6qPurIAfcdcX92H2rsLrmuE98+WikKZyA6knWanI484duIef3V0QQkXVBhy/Tdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeyyRRvr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BCB606A31A;
	Tue, 22 Dec 2026 09:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BeyyRRvr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949F21F000D9;
	Tue, 22 Dec 2026 09:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797931639;
	bh=1qkSm35JYjQ2qpGWbv8tICkT+I3CRZiKOmn05D0Pz74=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=BeyyRRvrdDR1dM7LYWKg3q6NnxU7WNIdCKB4nBNNVhABWllk6OWiTDim02a84VMWQ
	 LZGAVH2tZS9SLJZc3Z6kGWPN+8VDxHVVP0f3REaP8HHeGUQTJdB9lyvqsFl2FmpbHQ
	 twU6PDAlCUFoUuMzJjhrNj/bSjykAEUNTpKW7X5KXKmzc5mcx8FuPWqc7A/Kf5x8L7
	 SyAosXkU4PO7mesGbFA4KinE04SOTGWBn4N/xNQjbWu6pUWJNzvmc9QLpWyjSzPkUi
	 sTio2ModRxafLMB+VKeRbD4ATc8xKhEdI4SDABlEOaEHL+xoHD72oEc0PfguuhzpNB
	 1Y7BwgCZb6jMA==
Message-ID: <sashiko-outbox-284071@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6] net: mana: Avoid waiting on dead HWC after
 device reset
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sahil Chandna" <sahilchandna@linux.microsoft.com>, linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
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
Date: Tue, 22 Dec 2026 09:27:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: mana: mana_drain_tx_cqs() skips polling if timeout
  expires before loop
- [Medium] net: mana: MANA_TX_DRAIN_TIMEOUT is shorter than 15s
  watchdog_timeo
--

commit 3299b5fbd9d2d492654034cb35fcef8b7dd7eb78
Author: Sahil Chandna <sahilchandna@linux.microsoft.com>

net: mana: Avoid waiting on dead HWC after device reset

This commit replaces the sleep-based TX drain in mana_dealloc_queues()
with synchronous TX CQ polling under a shared 5-second timeout, marks
the HWC dead after a successful device reset, and fails fast on later
HWC commands and teardown steps.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/=
ethernet/microsoft/mana/mana_en.c
> index 735c771a2fb15..9ab441b653089 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -3806,19 +3812,60 @@ int mana_attach(struct net_device *ndev)
>  	return 0;
>  }
> =20
> +#define MANA_TX_DRAIN_TIMEOUT	(5 * HZ)
> +#define MANA_TX_DRAIN_POLL_MS	300U

[Severity: Medium]
Is 5 seconds too short for MANA_TX_DRAIN_TIMEOUT compared to the 15 * HZ
ndev->watchdog_timeo set in mana_probe_port() for hardware FPGA
reconfiguration?

If a routine detach (such as mana_set_channels()) overlaps a 5-15 second
FPGA re-config stall, mana_dealloc_queues() prematurely resets the
device and sets hwc->hwc_dead, disrupting all vPorts and mana_ib users.

On CDX, mana_cdx_bus_ops has no schedule_serv_work, so a premature reset
leaves the device down until manually rebound.  Aligning
MANA_TX_DRAIN_TIMEOUT with at least the 15 * HZ watchdog timeout would
avoid this.

> +
> +static int mana_drain_tx_cqs(struct mana_port_context *apc,
> +			     struct hw_channel_context *hwc)
> +{
> +	unsigned long timeout =3D jiffies + MANA_TX_DRAIN_TIMEOUT;
> +	unsigned int delay_ms =3D 1;
> +	struct mana_cq *tx_cq;
> +	struct mana_txq *txq;
> +	int i, pending =3D 0;
> +
> +	while (!READ_ONCE(hwc->hwc_dead) && time_before_eq(jiffies, timeout)) {
> +		if (pending) {
> +			fsleep(delay_ms * USEC_PER_MSEC);
> +			delay_ms =3D min(delay_ms * 2, MANA_TX_DRAIN_POLL_MS);
> +		}
> +
> +		pending =3D 0;
> +		for (i =3D 0; i < apc->num_queues; i++) {
> +			txq =3D &apc->tx_qp[i]->txq;
> +			tx_cq =3D &apc->tx_qp[i]->tx_cq;
> +
> +			if (txq->napi_disabled) {
> +				do {
> +					tx_cq->work_done =3D 0;
> +					mana_poll_tx_cq(tx_cq);
> +				} while (tx_cq->work_done);
> +			}
> +
> +			pending +=3D atomic_read(&txq->pending_sends);
> +		}
> +
> +		if (!pending)
> +			break;
> +	}
> +
> +	return pending;
> +}

[Severity: Medium]
Can mana_drain_tx_cqs() return 0 without polling or counting
pending_sends if the deadline expires before the loop starts?

If a VM pause or preemption delays the thread past timeout before the
while check, the loop never runs and pending stays 0.  Then
mana_dealloc_queues() skips mana_gd_dev_reset() and immediately unmaps
and frees live txq->pending_skbs, risking DMA use-after-free.

Checking hwc_dead upfront and using a do-while loop guarantees at least
one CQ poll and pending_sends check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221092651.1743=
799-1-sahilchandna@linux.microsoft.com?part=3D1
