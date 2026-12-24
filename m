Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798115220;
	b=v0SJn5WITCKd21Bk/omnm3rkYvHA2umuJUtKAmm2FplLvQKgNrn9SxmM146F+IRPlHgR
	 8++DGC+TJUOJvFZ4/m4lbM0YQp/xl4wkBT8HvCM/5XErx0T7+H6mNKo4+QH8jjbLNfLCy
	 xKCxA3ndtQkybOAFDKm1DXohzhFhPlk1dJ10616CCcUvkSFR3fvep1JswqIUtRyw9/H7R
	 osAOB7QwFOyFU5XsfyITIhrm3QBUhdlmQtJzO3qkmh5j6YUmqAo/xcv8iim224DJ1/M3C
	 TV2CBJcawdxoU2XvvU8AhVbeJ39PeQ+HLhv7ontfWYCBJHXsZ6RbtLe/UrP1a12thPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798115220;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=2Jscye6WV/jiPdXXnp6sfZtDQ+abaONXN6HqoY93SUE=;
	b=cB8z1dbtwi2tDBk64l9c1LhMHurSnKFJLIsNVjudjzd2tvo3apP262AQJdwkR2CMupV3
	 I3jVd4NbSd/eLW39g+PPk4IfF96/OR0E2BVeW6xE3Qsod+vXjwWvQPRilytbV+zNtbFPu
	 DC+5i4Cr/UkIIEtM7YPoLo+G4tkS4+2saJPsfNkUHyPwuUZ3lObTsSB2pFH28/dIT4H7/
	 dQ9TQNMK51pNz4nyvYb8sqwDPM68zJzB7UEGTsY9sSRlgnRJ1Z/t/o9erxuFZQq1nNEpP
	 xdI+PBu2mWwW4GbJLsMNrrk1Zsf1a0UsQEdD61054I2/QA7aVuuI66Cu1Uei3y+Argg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULMZ8n0w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC16606A31A;
	Thu, 24 Dec 2026 12:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULMZ8n0w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2E101F000D9;
	Thu, 24 Dec 2026 12:26:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798115219;
	bh=2Jscye6WV/jiPdXXnp6sfZtDQ+abaONXN6HqoY93SUE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ULMZ8n0wuALaTPgLlojtBjnq4arzFFHIVwdoqXgW8iLjjOhmZCKXHTGy4+QSELDN3
	 +Lrg7HA+eb17SJFJJ8RWGnbXsV4M3mA/e8ChcSxFAkZHqKY1gSvBI18V3N4Bu0dhbn
	 Ne7UlDXm1NNfe0AUplYX2lbre8Os94+LEYX5giqmC4IXed015wSccc5CzZlf3Xelf3
	 LFIfcmI3BgFIz2Kv6a+EA3mGE+0eCfJDND8oPbK/MNlP41JJY189XhbFudxuPDphbc
	 HEL2be2lv+kXdq4gUbrSGXChv9mNii3iWvQUhwjL1guDTCC2Gdn99YF8MWyFgFpzog
	 z75YzpO2vNorQ==
Subject:
 Re: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device reset
From: netdev-bot+sashiko@kernel.org
To: sahilchandna@linux.microsoft.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kotaranov@microsoft.com, horms@kernel.org,
 ernis@linux.microsoft.com, gargaditya@linux.microsoft.com,
 mawasthi@linux.microsoft.com, kees+treewide@kernel.org,
 schakrabarti@linux.microsoft.com, leitao@debian.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org
Date: Thu, 24 Dec 2026 12:26:58 +0000
Message-ID: <179811521840.179043.1554590915872103767@kernel.org>
In-Reply-To: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mana_drain_tx_cqs()
  (drivers/net/ethernet/microsoft/mana/mana_en.c) computes `timeout =…
- [Medium] The patch cuts the TX drain deadline from 120 s to a single 5
  s window shared by all queues (MANA_TX_DRAIN_TIMEOUT).

--

net: mana: Avoid waiting on dead HWC after device reset

This patch replaces the sleep-based TX drain in mana_dealloc_queues() with
synchronous TX CQ polling under one shared 5 second deadline. If sends are
still outstanding after that, the device is reset. A successful reset marks
the HWC dead, so mana_hwc_send_request() fails fast and mana_fence_rqs()
and the SHM teardown handshake are skipped.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 735c771a2fb15..9ab441b653089 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -3806,19 +3812,60 @@ int mana_attach(struct net_device *ndev)
>  	return 0;
>  }
>  
> +#define MANA_TX_DRAIN_TIMEOUT	(5 * HZ)

[Severity: Medium]
Is 5 seconds long enough for a healthy but throttled device to complete
the sends it already has queued?

The commit message says:

  The 5 seconds is not based on a hardware limit: in testing under
  load, the outstanding completions had all arrived within about
  100 ms.

When this deadline expires, mana_dealloc_queues() calls
mana_gd_dev_reset(). That does a function level reset via pcie_flr(),
and on success hwc_dead is set.

The driver supports a bandwidth clamp down to 100 Mbps through
mana_shaper_set()->mana_set_bw_clamp(). Also, mana_start_xmit() leaves
XDP frames out of BQL (cb->xdp). So an SQ can fill up to tx_queue_size,
which can be as large as MAX_TX_BUFFERS_PER_QUEUE (16384).

As an example, 16384 frames of 1500 bytes is about 24 MB per queue. At
12.5 MB/s, a few such queues need well over 5 seconds to drain.

In that case, could a normal ifdown, ethtool -L/-G or MTU change on a
throttled port reset the whole PCI function? Every vPort and mana_ib
user on that function would lose its hardware state. Later HWC commands
would also fail fast until the HWC is recreated.

This depends on the device delaying TX completions to match the clamp,
which can't be confirmed from the driver source. The previous 120 second
deadline made this case much less likely.

> +#define MANA_TX_DRAIN_POLL_MS	300U
> +
> +static int mana_drain_tx_cqs(struct mana_port_context *apc,
> +			     struct hw_channel_context *hwc)
> +{
> +	unsigned long timeout = jiffies + MANA_TX_DRAIN_TIMEOUT;
> +	unsigned int delay_ms = 1;
> +	struct mana_cq *tx_cq;
> +	struct mana_txq *txq;
> +	int i, pending = 0;
> +
> +	while (!READ_ONCE(hwc->hwc_dead) && time_before_eq(jiffies, timeout)) {

[Severity: Medium]
Can this loop return 0 without polling the CQs even once?

pending starts at 0, and the deadline is checked before the first pass.
The task could be preempted, or the guest vCPU stalled (for example
during host servicing), for more than 5 seconds between computing
timeout and the first time_before_eq() check. In that case the loop
body never runs and mana_drain_tx_cqs() returns 0.

mana_dealloc_queues() then treats this as "all sends completed":

    pending = mana_drain_tx_cqs(apc, hwc);

    if (pending && !READ_ONCE(hwc->hwc_dead)) {

As a result, mana_gd_dev_reset() is skipped and hwc_dead is not set.
The loop that follows still unmaps and frees every SKB on
txq->pending_skbs and forces pending_sends to 0.

If the device really is stuck here, its TX buffers get unmapped without
a reset and without any check that the device is idle. The later
teardown commands, starting with mana_disable_vport_rx(), then wait the
full hwc_timeout with RTNL held.

The old code checked atomic_read(&txq->pending_sends) again after its
wait loop, whether or not the timeout had expired. Would a do/while, or
computing the return value from pending_sends after the loop, close
this gap?

> +		if (pending) {

[ ... ]

> +		if (!pending)
> +			break;
> +	}
> +
> +	return pending;
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261221092651.1743799-1-sahilchandna%40linux.microsoft.com
