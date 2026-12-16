Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417818;
	b=Q70oAlF7oAHbAXn+yWC21+OSWMfhOvVUf3oRCBzq46RctIIco6NGwk+bixGc/tr/5tA0
	 Nu5kqa7s9TSmthBABMHMbnGw1o3/YN9zMB+UOqfbijC09B65Ba1jj8clY7hR/LnKmvl4w
	 ueRqq5zE6Aaly/FqDlECDdFpjMH/kh0i/ok5YXTdZrpW9Ha1/Wzw2gmiHli/a7I+MsjkB
	 dIN+ybslxaiqH36rvd9t1kvO/36zFEx2bgbQstjiN7x40V/ojKcO9+zIPXbD0Elw/8Ya5
	 Y/iKA6a/RLQTV1mvOX0rKP6Uxjb9HFA3kE4olg33Tto8jsY/hg8u0aFS/rJzRWrctkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417818;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=IpKeo3xZnr3tX2LlO240UAtLIfAMyvbFxyI/+PZp3+Y=;
	b=SAQG5HDerh7ITXqmBZL5UNvydAkWxBwisCcjmtZVZysILuIHQhc9PMjH2AEdDxbL9ZXJ
	 43PSoAt3I3MnAmJGI4P8567tAoWVsaxp/dxcxxQ+8KT7xUwxnvj6pPhRNvvVwCKZut/0/
	 J4u6dFuu40/XHfckArJgMlhLTbAslJ/DglWAC6BN4WagvsK0ontjgQoBzbfdGzM9cYKaR
	 mMME/LaQLlYiZakNlNCkg0v5CfjlJemYBX77Dz8tk8k6oJC9RcqxVuUnU9fUxWOMvErDi
	 xpz4SGTGRHRpjRQEAXRiCR2oX5Ylvz1tMyJebDh/3xvSPEw2zlTNM74vU/McQo6bWXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkX4xrz8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3057B606A31F;
	Wed, 16 Dec 2026 10:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jkX4xrz8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3BA51F01562;
	Wed, 16 Dec 2026 10:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417817;
	bh=IpKeo3xZnr3tX2LlO240UAtLIfAMyvbFxyI/+PZp3+Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jkX4xrz8gOPgkuOICQ6hjoAgknn56DkvgEZoasxmgN95DlgeXgEH+U2lLh1zIZW1v
	 HfNCMOXBuP0MrXdKZXrmQnptl87eCsY4S9nqFJJ1Vq46KblKqAUZRwXPde7r5uWHJX
	 uwpSr+06v4jf8wDAluME2HIehfwpoRQmUB/TxH/j33+eUK3jgDmxETo95xXD84hKIS
	 +tnugDb88Kx5RL4YL1X7skJokgQWG7g0cSCzWDnvElRzNhsMp5Pq06uQA7ePHLDxJw
	 YMRGw9s0z2zWyhRpLgLQPT69rqzz87FDDZa067pj2OhWOsNK6dNwHgl0xs49LNPvwy
	 JynFiJrvd/dCQ==
Subject: Re: [PATCH net-next v16 1/4] net: mana: track when the HWC has been
 handed to the PF
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@kernel.org,
 andrew+netdev@lunn.ch, willemb@google.com, jgg@ziepe.ca, leon@kernel.org,
 haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 shradhagupta@linux.microsoft.com, horms@kernel.org, ernis@linux.microsoft.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org, weh@microsoft.com
Date: Wed, 16 Dec 2026 10:43:36 +0000
Message-ID: <179741781623.3136.14799115143441588271@kernel.org>
In-Reply-To: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.1@linux.microsoft.com>
References: <hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.1@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When the SMC ESTABLISH_HWC response poll times out, the patch
  deliberately leaves hwc->setup_active set.
- [Medium] The new comment in mana_hwc_destroy_channel() (and the
  matching sentence in the commit message) says the added…
- [Low] This patch fixes bugs users can hit but has no Fixes: tag.

--

net: mana: track when the HWC has been handed to the PF

This commit adds a hwc->setup_active flag, set by mana_smc_setup_hwc(),
that records whether the PF may own the HWC. That flag, rather than
gc->max_num_cqs, now decides whether SMC_MSG_TYPE_DESTROY_HWC is sent. The
commit also stages the device-reported max_num_cqs and cq_id, publishes
gc->cq_table with release/acquire ordering, and reorders HWC teardown so
the EQ is destroyed before the CQ and the other queues.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index fb9f38f65911c..1286e8751d52f 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -811,31 +834,50 @@ int mana_hwc_create_channel(struct gdma_context *gc)
>  void mana_hwc_destroy_channel(struct gdma_context *gc)
>  {
>  	struct hw_channel_context *hwc = gc->hwc.driver_data;
> +	struct gdma_queue **cq_table;
> +	int err;
>  
>  	if (!hwc)
>  		return;
>  
> -	/* gc->max_num_cqs is set in mana_hwc_init_event_handler(). If it's
> -	 * non-zero, the HWC worked and we should tear down the HWC here.
> -	 */
> -	if (gc->max_num_cqs > 0) {
> -		mana_smc_teardown_hwc(&gc->shm_channel, false);
> -		WRITE_ONCE(gc->max_num_cqs, 0);
> +	if (hwc->setup_active) {
> +		err = mana_smc_teardown_hwc(&gc->shm_channel, false);
> +		hwc->setup_active = false;
> +		if (err)
> +			dev_err(hwc->dev, "Failed to tear down HWC: %d\n", err);
>  	}

[Severity: Low]
Should this patch carry Fixes: tags?

The max_num_cqs gate replaced here came from commit 62ea8b77ed3b ("net:
mana: Improve the HWC error handling"). Because of that gate, DESTROY_HWC
is skipped when the 60 second HWC_INIT EQE wait times out after a
successful SMC handshake.

The detach plus synchronize_rcu() teardown below, mana_gd_detach_cq(), and
the child_cq[] throttle reader came from commit 684603842b78 ("net: mana:
Add support to process throttled EQEs"), which is tagged
Cc: stable@vger.kernel.org. This patch changes that teardown order. It also
clears queue->cq.parent in the shared mana_gd_detach_cq() helper, which
mana_en uses too.

Could this be split into separate patches? This one commit covers:

  - ownership tracking
  - staging and validation of max_num_cqs/cq_id
  - acquire/release publication, with NULL table checks in the EQE
    handlers
  - teardown reordering

These fixes target different original commits. One Fixes: tag can't
describe all of them, and they can't be backported or bisected on their
own.

> -	if (hwc->cq)
> +	/* Unpublish cq_table and detach the HWC CQ, then wait for an RCU
> +	 * grace period so all EQ completion and throttle readers drain before
> +	 * freeing cq_table or HWC queues even if EQ IRQ deregistration exits
> +	 * early.
> +	 */
> +	cq_table = gc->cq_table;
> +	WRITE_ONCE(gc->cq_table, NULL);
> +
> +	if (hwc->cq && hwc->cq->gdma_cq)
>  		mana_gd_detach_cq(gc, hwc->cq->gdma_cq);
>  
> -	synchronize_rcu();
> +	if (cq_table || (hwc->cq && hwc->cq->gdma_cq))
> +		synchronize_rcu();
> +
> +	WRITE_ONCE(gc->max_num_cqs, 0);
> +	vfree(cq_table);
>  
> -	if (hwc->txq)
> +	if (hwc->cq) {
> +		mana_hwc_destroy_cq(gc, hwc->cq);
> +		hwc->cq = NULL;
> +	}

[Severity: Medium]
Does the "even if EQ IRQ deregistration exits early" part of this
comment hold? mana_gd_deregister_irq() has two early returns that skip
list_del_rcu():

drivers/net/ethernet/microsoft/mana/gdma_main.c:mana_gd_deregister_irq() {
    ...
	msix_index = queue->eq.msix_index;
	if (WARN_ON(msix_index >= gc->num_msix_usable))
		return;
    ...
	gic = xa_load(&gc->irq_contexts, msix_index);
	if (WARN_ON(!gic))
		return;
    ...
}

When either return is taken, the HWC EQ stays linked on gic->eq_list, yet
mana_hwc_destroy_cq()->mana_gd_destroy_queue() frees it anyway.

The synchronize_rcu() added here runs before the EQ is unlinked, and in
this case the EQ is never unlinked. So the grace period only waits for
readers that had already started.

Can an MSI-X 0 interrupt that arrives after this grace period, but before
bus_ops->remove_irqs() frees the IRQ, still reach the freed EQ? It would
go through mana_gd_intr() and walk eq_list. It would then touch the EQ's
ring memory, eq.child_cq[], and eq.callback/eq.context. The context is
the hwc, which is also freed with kfree().

One way to reach the early return is through mana_gd_setup().
mana_hwc_create_channel() succeeds, then mana_gd_query_max_resources()
gets resp.max_msix == 0:

drivers/net/ethernet/microsoft/mana/gdma_main.c:mana_gd_query_max_resources() {
    ...
		if (gc->num_msix_usable > resp.max_msix)
			gc->num_msix_usable = resp.max_msix;
	} else {
		gc->num_msix_usable = min(resp.max_msix, num_online_cpus() + 1);
	}
    ...
	if (gc->num_msix_usable <= 1)
		return -ENOSPC;
    ...
}

The destroy_hwc error path then calls mana_hwc_destroy_channel() with
num_msix_usable == 0. The HWC EQ on msix_index 0 therefore takes the
first WARN_ON() return.

The early return that leaves the EQ linked already existed before this
patch. However, the new comment here and the commit message both say the
added RCU wait covers this case. The new comment in mana_hwc_destroy_cq(),
which says EQ IRQ deregistration drains the handlers, has the same
problem.

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/shm_channel.c b/drivers/net/ethernet/microsoft/mana/shm_channel.c
> index d21b5db06e509..c8b03c4ac3b2d 100644
> --- a/drivers/net/ethernet/microsoft/mana/shm_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/shm_channel.c

[ ... ]

> @@ -229,6 +239,8 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
>  	/* Write 256-message buffer to shared memory (final 32-bit write
>  	 * triggers HW to set possession bit to PF).
>  	 */
> +	if (submitted)
> +		*submitted = true;
>  	dword = (u32 *)shm_buf;
>  	for (i = 0; i < SMC_APERTURE_DWORDS; i++)
>  		writel(*dword++, sc->base + i * SMC_BASIC_UNIT);
> @@ -239,8 +251,13 @@ int mana_smc_setup_hwc(struct shm_channel *sc, bool reset_vf, u64 eq_addr,
>  	 */
>  	err = mana_smc_read_response(sc, SMC_MSG_TYPE_ESTABLISH_HWC,
>  				     SMC_MSG_TYPE_ESTABLISH_HWC_VERSION,
> -				     reset_vf);
> +				     reset_vf, &rejected);
>  	if (err) {
> +		/* Clear ownership only when the PF explicitly rejected setup;
> +		 * keep it set on timeout or invalid header so teardown runs.
> +		 */
> +		if (rejected && submitted)
> +			*submitted = false;
>  		dev_err(sc->dev, "Error when setting up HWC: %d\n", err);
>  		return err;
>  	}

[Severity: Medium]
Does teardown actually run in the timeout case?

A timeout from mana_smc_read_response() means bit 31 of the last aperture
dword stayed set for the whole poll. That poll is 20000 iterations, about
20-40 seconds. So the PF still owns the SMC aperture.

mana_hwc_destroy_channel() then calls mana_smc_teardown_hwc(), which first
polls the same possession bit:

drivers/net/ethernet/microsoft/mana/shm_channel.c:mana_smc_teardown_hwc() {
    ...
	/* Ensure already has possession of shared memory */
	err = mana_smc_poll_register(sc->base, false);
	if (err) {
		dev_err(sc->dev, "Timeout when tearing down HWC\n");
		return err;
	}
    ...
}

Unless the PF releases the aperture during that second 20-40 second
window, this returns -ETIMEDOUT before the DESTROY_HWC header is written.

mana_hwc_destroy_channel() only logs "Failed to tear down HWC". It then
frees the HWC EQ/CQ/RQ/SQ rings and message buffers through
mana_hwc_destroy_cq() and mana_hwc_destroy_wq(). Their addresses were
already handed to the PF in the ESTABLISH request.

The comment in mana_smc_teardown_hwc() says the DESTROY response is
"required to ensure hardware invalidates MST entries before software
frees memory".

With a persistent SMC timeout, is the net effect just an extra 20-40
second stall on the probe/resume failure path? The VF still frees
buffers that the PF may later DMA into if it processes the delayed
ESTABLISH_HWC request.

Freeing the buffers after a failed teardown was already the behaviour
before this patch. The commit message does not mention the added stall.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v16.5fbcc46c021fbab95eb9a0844e9c7f63.0%40linux.microsoft.com
