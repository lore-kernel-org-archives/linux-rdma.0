Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892572;
	b=Dk5zpDXk7j3OW2tku1JFrPcH/grIWYwATYVDYX8ArVPxZ2Bp+N3vqiJ1RtYLKVqxWFkP
	 10gVMkrh8JoIHxjDIJ5/J1Ize7V3ME/RMk6R20a6mdW8RtOtNFelDrlH7hjR+MGeG8Nlg
	 lMvat4+3o/byDyNY5x6qUqxq/lhwHj9iAvhVGF9s2qvZjZt6bpelObJXNC37uQpkN0pv7
	 EzOlYQzUL8wOKNJWeICOwwmKQAW+tGpeFqikFbrDBxDC2VR3FK7iCv7CbLMToludGYLWC
	 RLLCb2LR4vq0F04kZkfn8bI2vXntaoFzsQ1us/P8Ye1oQ09bMk8iRDva18twMGudJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892572;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aBP896YIEBdBxIyFEIlYCb0duQjFyyqsCXBjcFLeZkY=;
	b=dsgfs4RL8/frAORAxRy4XWUaMJejVT1DSixFUx2SUQbUIAF5N7b+3jdfO9/PxMcCdmAr
	 k+tkQWrOnkb1Z9jRZjeXyDAWN8fxah/+9cSAEoXqpghgoJKsbaxjfmvycjEdNBDHHceC5
	 AQsz1QGeqQ8QXMTCrZ2wP7nZfBbm5CJdCg0izk+Tab86pj2u4hcqbAOc3hWlulMCTs6kJ
	 lhiz79X43qB1uWMcwMmH8L7g0a6LGZ05HeFPq+DOecU2YelNvulbz6SSlFhIrzECZMhp3
	 vSgU4Nddj7yvahjoIEMlVpUROJWLBiO4CLMn1bJqxGSQBqsHkv069A/1Q0Oern3wU4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6lQlOXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85A4606A31D;
	Thu, 10 Dec 2026 08:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6lQlOXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D7C71F00936;
	Thu, 10 Dec 2026 08:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892572;
	bh=aBP896YIEBdBxIyFEIlYCb0duQjFyyqsCXBjcFLeZkY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=P6lQlOXMIpQK8138Y9r0DjZd90V7CltvmoZmT1GE1OqHHGnO+uxWpJAjJ0vw5QukH
	 33wQI8QZC/Q5qpAFPToTYRBcIh3eqijzZKlEjOrlD+TJMqIQxljO2xzwcljZZ5+gPD
	 vqDBkQZ6kJR2DZvVi8ydRjf3l4TtGLbVzFrMj4n3OLbGqycNl5NzNefyXzOaIwQSr9
	 L1sDoiQ23AVT+u2WTM/9923nXFuF/27t2+nwDJkCpYnacfqHmzZuPE17ldBQp5d/du
	 oLaDV/0zhg3ywMYX9zO0Nq6i59DBriIqYsbD1eE3bOUMOe/HZk0g39CIs9jvOoWRPY
	 7xtTQN1A29RUQ==
Subject: Re: [PATCH net-next v2] net: mana: Add CQE polling as first level TX
 timeout recovery
From: netdev-bot+sashiko@kernel.org
To: sahilchandna@linux.microsoft.com
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kotaranov@microsoft.com, horms@kernel.org,
 ernis@linux.microsoft.com, gargaditya@linux.microsoft.com,
 mawasthi@linux.microsoft.com, leitao@debian.org, linux-hyperv@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org
Date: Thu, 10 Dec 2026 08:49:31 +0000
Message-ID: <179689257115.3148.14127556692665871284@kernel.org>
In-Reply-To: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
References: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] mana_tx_timeout() now indexes apc->tx_qp[txqueue] with the index
  passed in by the watchdog and never checks it against apc->num_queues.
- [Medium] The new first-level recovery in mana_tx_timeout() only
  schedules NAPI on the stalled queue's TX CQ.
- [Medium] net: mana: missing barrier in mana_tx_multi_queue_stalled()
- [Low] The patch adds an early `if (!apc->port_is_up) return;` to
  mana_tx_timeout().

--

net: mana: Add CQE polling as first level TX timeout recovery

This patch changes mana_tx_timeout() so that a queue's first TX timeout
schedules NAPI on that queue's TX CQ instead of queueing a port-level
reset right away. A second timeout on the same queue within
2 * watchdog_timeo, or more than one stalled queue, escalates to the
existing detach/attach reset, and a tx_timeout_cqe_poll ethtool counter
is added.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..7c08a49ae9f49 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c

[ ... ]

> @@ -980,11 +1006,37 @@ static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
>  	if (test_bit(GC_IN_SERVICE, &gc->flags))
>  		return;
>  
> -	/* Note: If there are pending queue reset work for this port(apc),
> -	 * subsequent request queued up from here are ignored. This is because
> -	 * we are using the same work instance per port(apc).
> +	if (!apc->port_is_up)
> +		return;

[Severity: Low]
This isn't a bug, but the commit message doesn't mention this new early
return. Before this patch, every timeout that got past the
tx_timeout_skip_reset and GC_IN_SERVICE checks queued queue_reset_work.

Now any timeout reported while port_is_up is false is ignored. One example
is mana_detach(), which clears port_is_up before the drain in
mana_dealloc_queues(). That drain can wait up to 120 seconds while the
device is still present:

mana_detach() {
    ...
	apc->port_st_save = apc->port_is_up;
	apc->port_is_up = false;
    ...
}

The gate is probably needed to make the new apc->tx_qp[txqueue]
dereference safe. Could the changelog mention this change in when the
reset is queued?

> +
> +	tx_qp = apc->tx_qp[txqueue];
> +	last = READ_ONCE(tx_qp->txq.last_tx_timeout);
> +	WRITE_ONCE(tx_qp->txq.last_tx_timeout, jiffies);

[Severity: High]
Can txqueue be >= apc->num_queues here?

dev_watchdog() walks every queue up to dev->num_tx_queues and passes the
index to ndo_tx_timeout. For mana, num_tx_queues comes from
alloc_etherdev_mq(..., gc->max_num_queues_vport) in mana_probe_port().
However, mana_create_txq() allocates apc->tx_qp with only
apc->num_queues entries:

	apc->tx_qp = kzalloc_objs(struct mana_tx_qp *, apc->num_queues);

apc->num_queues defaults to min(max_num_queues_vport, MANA_DEF_NUM_QUEUES),
and ethtool -L can lower it further. So on many VMs, indices past
num_queues exist by default.

One possible sequence:

mana_detach()
  netif_tx_disable()
    stops all num_tx_queues queues and stamps their trans_start

mana_attach()
  apc->port_is_up = apc->port_st_save;
  smp_wmb();
  netif_device_attach()
    sets __LINK_STATE_PRESENT, then wakes the queues one at a time

Detach plus attach can take longer than watchdog_timeo, which is
plausible in the reset path where the drain can wait up to 120 seconds.
In that case dev_watchdog() on another CPU can find an unused queue
(index >= num_queues) that is still stopped with a stale trans_start.
The port_is_up check then passes, and apc->tx_qp[txqueue] reads past the
end of the array.

The code then reads and writes last_tx_timeout through that pointer. It
also calls napi_schedule(&tx_qp->tx_cq.napi), which does a cmpxchg on
n->state, adds the napi to the per-CPU poll list, and later calls
n->poll.

The old code never used txqueue to index a driver array, and
mana_tx_multi_queue_stalled() only scans [0, apc->num_queues). Should
mana_tx_timeout() return early, or escalate to the reset, when
txqueue >= apc->num_queues?

> +
> +	/* If more than one queue is stalled or if particular queue has been
> +	 * stalled again in less than 2 * timeout, progress to port level
> +	 * reset recovery.
> +	 */
> +	if (mana_tx_multi_queue_stalled(netdev) ||
> +	    (last && time_before_eq(jiffies, last +
> +	     2 * netdev->watchdog_timeo))) {
> +		/* Note: If there are pending queue reset work for this
> +		 * port(apc), subsequent request queued up from here are
> +		 * ignored. This is because we are using the same work
> +		 * instance per port(apc).
> +		 */
> +		queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
> +		return;
> +	}
> +
> +	/* First time timeout, or the previous one was 2 * timeout ago: try
> +	 * to recover by polling the TX CQ for completions before escalating to
> +	 * a port level reset.
>  	 */
> -	queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
> +	apc->eth_stats.tx_timeout_cqe_poll++;
> +	netdev_info(netdev,
> +		    "TX timeout on queue %u: polling TX CQ\n", txqueue);
> +	napi_schedule(&tx_qp->tx_cq.napi);

[Severity: Medium]
If an EQ interrupt is lost and stays lost, can this path keep the port
reset from ever running?

The poll path is mana_poll()->mana_cq_handler(), and it re-arms only the
CQ:

	if (w < cq->budget) {
		mana_gd_ring_cq(gdma_queue, SET_ARM_BIT);

TX CQ i and RX CQ i share the parent EQ apc->eqs[i]. That EQ is re-armed
only at the end of mana_gd_process_eq_events(), which runs only from
mana_gd_intr(). As the commit message notes, the poll does not recover a
lost MSI-X on the parent EQ. RX CQ i is then never serviced, and no
watchdog notices.

Escalation requires the same queue to time out again within
2 * watchdog_timeo of its last timeout. dev_watchdog() only fires after a
queue has been stopped for more than watchdog_timeo past its trans_start,
so that wait uses up half of the 30 second window.

The queue may need more than about 15 seconds to refill after the poll.
That can happen with light TX traffic, or when TCP backs off because ACKs
arrive on the dead RX queue. In that case the check fails,
last_tx_timeout is overwritten, and the code polls again.

This can repeat indefinitely while tx_timeout_cqe_poll keeps counting.
Before this patch, the first timeout queued queue_reset_work, which
recreated the EQs.

Does this match the commit message, which says:

    If any subsequent TX timeout fires on the queue within 2 * watchdog_timeo
    of the previous one, or in case multiple queues are stalled, escalate to
    existing port-level detach/attach reset as the CQE poll did not recover
    the queue.

[ ... ]

> @@ -959,11 +959,37 @@ static int mana_change_mtu(struct net_device *ndev, int new_mtu)
>  	return err;
>  }
>
> +static bool mana_tx_multi_queue_stalled(struct net_device *netdev)
> +{
> +	struct mana_port_context *apc = netdev_priv(netdev);
> +	bool queue_stalled = false;
> +	struct netdev_queue *nq;
> +	unsigned int i;
> +
> +	for (i = 0; i < apc->num_queues; i++) {
> +		nq = netdev_get_tx_queue(netdev, i);
> +
> +		if (!netif_xmit_stopped(nq) ||
> +		    !time_after(jiffies, READ_ONCE(nq->trans_start) +
> +					 netdev->watchdog_timeo))
> +			continue;
> +
> +		if (queue_stalled)
> +			return true;
> +
> +		queue_stalled = true;
> +	}
> +
> +	return false;
> +}
> +
>  static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
>  {
>  	struct mana_port_context *apc = netdev_priv(netdev);
>  	struct mana_context *ac = apc->ac;
>  	struct gdma_context *gc = ac->gdma_dev->gdma_context;
> +	struct mana_tx_qp *tx_qp;
> +	unsigned long last;
>
>  	/* Debug knob for bringup/qualification: when set, log the timeout and
>  	 * skip the reset so the failing state is preserved for telemetry.

[Severity: Medium]
Does this scan need the same barrier that dev_watchdog() uses before
it reads trans_start?

netif_tx_stop_queue() stores trans_start first and then sets
__QUEUE_STATE_DRV_XOFF after smp_mb__before_atomic(). dev_watchdog()
pairs with that explicitly:

	if (!netif_xmit_stopped(txq))
		continue;

	/* Paired with WRITE_ONCE() + smp_mb...() in
	 * netdev_tx_sent_queue() and netif_tx_stop_queue().
	 */
	smp_mb();
	trans_start = READ_ONCE(txq->trans_start);

mana_tx_multi_queue_stalled() reads nq->state through
netif_xmit_stopped() and then reads nq->trans_start, with nothing
between the two loads. On a weakly ordered CPU such as arm64, the
trans_start load can complete before the state load. A queue that was
just stopped can then be seen with the XOFF bit set and an old
trans_start.

The other queues are not quiesced at this point.
netif_freeze_queues() in dev_watchdog() only sets
__QUEUE_STATE_FROZEN and then drops each _xmit_lock again.
mana_xdp_tx() takes __netif_tx_lock() and calls __mana_start_xmit()
without checking the frozen bit. __mana_start_xmit() can then call
netif_tx_stop_queue() on its queue. So XDP_TX or XDP_REDIRECT traffic
on another queue can stop that queue while this scan is running.

If that happens, the newly stopped queue is counted as a second
stalled queue. A single-queue stall then goes straight to the
detach/attach reset instead of the CQE poll, which is exactly the
reset this patch is trying to avoid.

Should there be an smp_rmb() between the two reads, or an smp_mb() to
match dev_watchdog()?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207054831.3262209-1-sahilchandna%40linux.microsoft.com
