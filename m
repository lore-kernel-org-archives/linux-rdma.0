Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796708934;
	b=06iZdqMFo3t209icarVVcbHXxaGbVmiVRYC4wY9g4NZiSX/1r/gWV54g1CVNJ5b2bNA1
	 6zY4iYwiJofRngewgYBlbFJYO9Gl1sIYnd7sYE58kLXGNV1iUU7TwFMA3f1/fvnSNHTx4
	 1FjWybtXfa/4pAvTQTFrZCJg2Hly+dGJ8MgV8pWaztFyfZfwbkWphQWB5QKMy8mO+doS1
	 6dZ1JJvoXvW7G9hhTIA7rN3QW3Ae/ByqVJICNe6nAnlw7yfBmTtyT2BBrek1gH3GBoTqw
	 kHtTKPl0sT8BVsF3omz+X8HQAMYG23aB/TCvjQ8Q54uhcVV85FtvKngr4ejusjrI5PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796708934;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EuciXyxcTQq/POJGKR6YowpJhyeqOQC5fMcOLXHpstE=;
	b=GSgCkaZbX4Rt1gYiN2EalqOtNyLnLVpKUhtJKDh4WbvEMBjUwZRzmg5VEUcFteI8WUQq
	 tLRjG4ULSspMezcPf9SwV4kwu2jQd2WEZ/dLfQguHLjCqx9dH/5ROwiWCHEzjo+zOybsH
	 UcHZCn7DBIYH94tytTg+g84QAlpvuYZWNWLsMdshRp6nkoj3VsqVM8bVtog/YfJcj8EQ1
	 ULAiRvOx4j4zApCA2hq37suCdHru6YA4YoVMLnKOsxiKfST0xM+WJHFsQMHimwbpfUNTr
	 ZcykgzAlkmsuqTUaO4NMEDiEqHOQmMNETaY9rNVieygVKvO+CwzcD4PZPJxMTa5g5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9MyNWB0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D860606A32D;
	Tue,  8 Dec 2026 05:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M9MyNWB0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3891F0092B;
	Tue,  8 Dec 2026 05:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796708933;
	bh=EuciXyxcTQq/POJGKR6YowpJhyeqOQC5fMcOLXHpstE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=M9MyNWB0HTA2IAruGA2pjmSEfRb+olr7acfdj6n2qEnIBXYehOYzLPOnN9V6FmfgH
	 GtPUqpXuzFJSxJ1qDDXaA4Hk+2SWS7FiGR5kkxb5FxXZ7ZUyLmKiynC/wP8HXjsiR+
	 306ESEZUDRTPXgB/zF2SGRUn1riLs+6zCFdUQvq01lcWyad1iE2iGoKn8pteYUruot
	 DV7oQBYf/WsiU3znM4MPK/Uoih6Lhgfx7k+NipQ+VYiXjYJ9B4n59jIwOv4qZ0FGH2
	 l19tkTJ4bekolcQ9S/CQhjGd0xbZ5AZ+j3v4Iojv6X1epPNujsrBBkppeTUzz1NwOF
	 5Zw6Tj35k9Q4A==
Message-ID: <sashiko-outbox-255827@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] net: mana: Add CQE polling as first level
 TX timeout recovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sahil Chandna" <sahilchandna@linux.microsoft.com>, linux-hyperv@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
References: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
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
Date: Tue, 08 Dec 2026 05:48:52 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] net: mana: time-only escalation in mana_tx_timeout() misses
  wedged EQ
- [Medium] net: mana: missing barrier in mana_tx_multi_queue_stalled()
- [Medium] net: mana: missing txqueue bounds check in mana_tx_timeout()
--

commit 117ab57c3c1c4a3ee361d4cf13e8cb6a1a682b81
Author: Sahil Chandna <sahilchandna@linux.microsoft.com>

net: mana: Add CQE polling as first level TX timeout recovery

This commit changes mana_tx_timeout() to schedule NAPI on the stalled TX
queue's CQ on a first timeout instead of immediately queueing a port reset,
escalating to a port reset if multiple queues are stalled or the same queue
times out again within 2 * watchdog_timeo.

> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/=
ethernet/microsoft/mana/mana_en.c
> index 95bf153c3e1a8..7c08a49ae9f49 100644
> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> @@ -959,11 +959,37 @@ static int mana_change_mtu(struct net_device *ndev,=
 int new_mtu)
>  	return err;
>  }
> =20
> +static bool mana_tx_multi_queue_stalled(struct net_device *netdev)
> +{
> +	struct mana_port_context *apc =3D netdev_priv(netdev);
> +	bool queue_stalled =3D false;
> +	struct netdev_queue *nq;
> +	unsigned int i;
> +
> +	for (i =3D 0; i < apc->num_queues; i++) {
> +		nq =3D netdev_get_tx_queue(netdev, i);
> +
> +		if (!netif_xmit_stopped(nq) ||
> +		    !time_after(jiffies, READ_ONCE(nq->trans_start) +
> +					 netdev->watchdog_timeo))
> +			continue;

[Severity: Medium]
Does this need an smp_mb() or smp_rmb() between netif_xmit_stopped(nq) and
READ_ONCE(nq->trans_start)?

netif_tx_stop_queue() orders its trans_start write before setting
__QUEUE_STATE_DRV_XOFF, paired with smp_mb() in dev_watchdog().  Although
dev_watchdog() freezes queues first, mana_xdp_tx() does not check
__QUEUE_STATE_FROZEN and can call netif_tx_stop_queue() concurrently.

On weakly ordered architectures such as ARM64, the load of nq->trans_start
can be reordered ahead of nq->state, pairing a newly stopped queue with a
stale trans_start and falsely escalating a single-queue transient stall to
a full port reset.

[ ... ]

> @@ -980,11 +1006,37 @@ static void mana_tx_timeout(struct net_device *net=
dev, unsigned int txqueue)
>  	if (test_bit(GC_IN_SERVICE, &gc->flags))
>  		return;
> =20
> -	/* Note: If there are pending queue reset work for this port(apc),
> -	 * subsequent request queued up from here are ignored. This is because
> -	 * we are using the same work instance per port(apc).
> +	if (!apc->port_is_up)
> +		return;
> +
> +	tx_qp =3D apc->tx_qp[txqueue];
> +	last =3D READ_ONCE(tx_qp->txq.last_tx_timeout);
> +	WRITE_ONCE(tx_qp->txq.last_tx_timeout, jiffies);

[Severity: Medium]
Can apc->tx_qp[txqueue] read out of bounds here when apc->num_queues is
smaller than netdev->num_tx_queues?

mana_probe_port() allocates netdev->num_tx_queues up to
gc->max_num_queues_vport (up to 64), while apc->tx_qp only has
apc->num_queues entries (16 by default).  dev_watchdog() iterates up to
netdev->num_tx_queues rather than real_num_tx_queues.

During a detach/attach cycle lasting longer than watchdog_timeo,
mana_detach() stops and stamps trans_start on all netdev->num_tx_queues
queues via netif_device_detach() without disarming watchdog_timer, and
mana_attach() sets apc->port_is_up before netif_device_attach() wakes them:

CPU0                              CPU1
mana_detach(ndev, false)
  netif_device_detach(ndev)
    netif_tx_stop_all_queues()
...
mana_attach(ndev)
  apc->port_is_up =3D true
  netif_device_attach(ndev)
    set __LINK_STATE_PRESENT
    netif_tx_wake_all_queues()
      /* wakes 0..num_queues-1 */
                                  dev_watchdog()
                                    /* skips woken 0..num_queues-1 */
                                    /* sees inactive queue i stopped */
                                    mana_tx_timeout(ndev, i)
                                      apc->tx_qp[i]  <-- out-of-bounds read

That reads past apc->tx_qp and dereferences a wild tx_qp pointer for
last_tx_timeout and napi_schedule(), causing memory corruption or a kernel
oops.  Checking txqueue >=3D apc->num_queues before indexing apc->tx_qp
prevents this.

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

[Severity: Medium]
Can a single wedged parent EQ fail to escalate to a port reset here?

When a parent EQ loses its MSI-X interrupt, scheduling tx_qp->tx_cq.napi
drains the TX CQ once and wakes the queue, but does not recover the EQ.
If the queue then takes longer than watchdog_timeo (15s) to fill and stop
again, the next timeout arrives more than 2 * watchdog_timeo after last.

Because last_tx_timeout is overwritten on every timeout, time_before_eq()
stays false and mana_tx_timeout() keeps polling instead of escalating.
This regresses recovery into repeated 15-second TX stalls and leaves the
paired RX queue on apc->eqs[i].eq permanently dead, as RX has no watchdog.

Checking whether a normal EQ interrupt arrived since the last CQE poll (for
example via cq->dim_event_ctr, incremented only in mana_schedule_napi())
would detect an unrecovered EQ regardless of TX rate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207054831.3262=
209-1-sahilchandna@linux.microsoft.com?part=3D1
