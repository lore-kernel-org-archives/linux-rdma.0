Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800366;
	b=wUMeQ5zfehNHF//iT6TrMJE3+1VxH4vWFMEaIMqsufLdQ8HFTgbYfxfskt6ig5r+kukp
	 rcvIv6a4kiBDfC8fTE9EEia3dMP76DMuIWOoSWJIomAxrnvu215i5fJa5FIQ8MOCYbOQG
	 BQJnGsBzFUuhVgrmmPxl4NdJAWoPYU34+Yu40k9bSEg1cxUMefSc4k1uH/af4BS0HIvxq
	 Pj5blw+88+MZPljPiZyi5/VaKdaz0eIFX53d7ysj6EItP30iCE7wTLPY3ZfU4ynmy6gxG
	 //COuxNbV/jpANpjhtSRociGq0kba2SoRM92sJ2JrL2RfTeWYb4ffhSo58cHK033q9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800366;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=MhQmyTzvTCNq5H1BAUss3r5WiBANb1/kTtDBJcqkNlw=;
	b=qRWw8KIq+GAcZjDn5R/wbMnZnD8tDUGWl3GSfhc8/N2ToTymiEqhDeKBpkjQoY2YX6/d
	 k59EPE4cs7fCqw/gpNhqePN+9PuGTRoZt41FE5WxNQnvXlqVaiSF+y8cfGsYNAp74QqTo
	 PC0+wgq3VoQgtNLJPdfFlxPBpeIhCPJllZ94JiLzGSSjYCedtZ0TF+o8LhEy4Bqb+SRk4
	 hv6Bko9jmgRBZGzRibzrqsNKFbgsIHgAtvMjEqBuRKD1KIqRscpR4xNe4U1q+MlcFBjUB
	 pWUmUi4Vsy20U6vSewOf+aXYwSDpX2k36F5ZywLSuGvhtRErejjLj7iMcEATTcMBbnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YURxtMDF;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 648B3606A335;
	Wed,  9 Dec 2026 07:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648B3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=YURxtMDF
Received: from [10.26.7.43] (unknown [4.213.232.21])
	by linux.microsoft.com (Postfix) with ESMTPSA id DA0E820B7167;
	Tue,  8 Dec 2026 23:12:41 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com DA0E820B7167
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796800362;
	bh=MhQmyTzvTCNq5H1BAUss3r5WiBANb1/kTtDBJcqkNlw=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=YURxtMDF5jH8iutfZ/LSLLuOP43MQEx2Qc1NSNaZXoo2hG/j2GTVKKINTQj2yNjse
	 JH1D3hBzl1j3dLil5YN/+syMWOXYT6bLSg/VCaCDvEMDYaJGkvfP+RS5secuRGwYsZ
	 u3+sUwqiJgBnr00aJV/c10UcJ4A4JyibJfTznJtk=
Message-ID: <e0770815-b50b-4037-8fe8-45bf423a536a@linux.microsoft.com>
Date: Wed, 9 Dec 2026 12:42:42 +0530
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v2] net: mana: Add CQE polling as first level TX
 timeout recovery
To: sashiko-reviews@lists.linux.dev, linux-hyperv@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261207054831.3262209-1-sahilchandna@linux.microsoft.com>
 <sashiko-outbox-255827@kernel.org>
Content-Language: en-US
From: Sahil Chandna <sahilchandna@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-255827@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 08-12-2026 11:18, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] net: mana: time-only escalation in mana_tx_timeout() misses
>   wedged EQ
> - [Medium] net: mana: missing barrier in mana_tx_multi_queue_stalled()
> - [Medium] net: mana: missing txqueue bounds check in mana_tx_timeout()
> --
> 
> commit 117ab57c3c1c4a3ee361d4cf13e8cb6a1a682b81
> Author: Sahil Chandna <sahilchandna@linux.microsoft.com>
> 
> net: mana: Add CQE polling as first level TX timeout recovery
> 
> This commit changes mana_tx_timeout() to schedule NAPI on the stalled TX
> queue's CQ on a first timeout instead of immediately queueing a port reset,
> escalating to a port reset if multiple queues are stalled or the same queue
> times out again within 2 * watchdog_timeo.
> 
>> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
>> index 95bf153c3e1a8..7c08a49ae9f49 100644
>> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
>> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
>> @@ -959,11 +959,37 @@ static int mana_change_mtu(struct net_device *ndev, int new_mtu)
>>  	return err;
>>  }
>>  
>> +static bool mana_tx_multi_queue_stalled(struct net_device *netdev)
>> +{
>> +	struct mana_port_context *apc = netdev_priv(netdev);
>> +	bool queue_stalled = false;
>> +	struct netdev_queue *nq;
>> +	unsigned int i;
>> +
>> +	for (i = 0; i < apc->num_queues; i++) {
>> +		nq = netdev_get_tx_queue(netdev, i);
>> +
>> +		if (!netif_xmit_stopped(nq) ||
>> +		    !time_after(jiffies, READ_ONCE(nq->trans_start) +
>> +					 netdev->watchdog_timeo))
>> +			continue;
> 
> [Severity: Medium]
> Does this need an smp_mb() or smp_rmb() between netif_xmit_stopped(nq) and
> READ_ONCE(nq->trans_start)?
> 
> netif_tx_stop_queue() orders its trans_start write before setting
> __QUEUE_STATE_DRV_XOFF, paired with smp_mb() in dev_watchdog().  Although
> dev_watchdog() freezes queues first, mana_xdp_tx() does not check
> __QUEUE_STATE_FROZEN and can call netif_tx_stop_queue() concurrently.
> 
> On weakly ordered architectures such as ARM64, the load of nq->trans_start
> can be reordered ahead of nq->state, pairing a newly stopped queue with a
> stale trans_start and falsely escalating a single-queue transient stall to
> a full port reset.
> 
> [ ... ]
> 
Ack,addressed in v3.
>> @@ -980,11 +1006,37 @@ static void mana_tx_timeout(struct net_device *netdev, unsigned int txqueue)
>>  	if (test_bit(GC_IN_SERVICE, &gc->flags))
>>  		return;
>>  
>> -	/* Note: If there are pending queue reset work for this port(apc),
>> -	 * subsequent request queued up from here are ignored. This is because
>> -	 * we are using the same work instance per port(apc).
>> +	if (!apc->port_is_up)
>> +		return;
>> +
>> +	tx_qp = apc->tx_qp[txqueue];
>> +	last = READ_ONCE(tx_qp->txq.last_tx_timeout);
>> +	WRITE_ONCE(tx_qp->txq.last_tx_timeout, jiffies);
> 
> [Severity: Medium]
> Can apc->tx_qp[txqueue] read out of bounds here when apc->num_queues is
> smaller than netdev->num_tx_queues?
> 
> mana_probe_port() allocates netdev->num_tx_queues up to
> gc->max_num_queues_vport (up to 64), while apc->tx_qp only has
> apc->num_queues entries (16 by default).  dev_watchdog() iterates up to
> netdev->num_tx_queues rather than real_num_tx_queues.
> 
> During a detach/attach cycle lasting longer than watchdog_timeo,
> mana_detach() stops and stamps trans_start on all netdev->num_tx_queues
> queues via netif_device_detach() without disarming watchdog_timer, and
> mana_attach() sets apc->port_is_up before netif_device_attach() wakes them:
> 
> CPU0                              CPU1
> mana_detach(ndev, false)
>   netif_device_detach(ndev)
>     netif_tx_stop_all_queues()
> ...
> mana_attach(ndev)
>   apc->port_is_up = true
>   netif_device_attach(ndev)
>     set __LINK_STATE_PRESENT
>     netif_tx_wake_all_queues()
>       /* wakes 0..num_queues-1 */
>                                   dev_watchdog()
>                                     /* skips woken 0..num_queues-1 */
>                                     /* sees inactive queue i stopped */
>                                     mana_tx_timeout(ndev, i)
>                                       apc->tx_qp[i]  <-- out-of-bounds read
> 
> That reads past apc->tx_qp and dereferences a wild tx_qp pointer for
> last_tx_timeout and napi_schedule(), causing memory corruption or a kernel
> oops.  Checking txqueue >= apc->num_queues before indexing apc->tx_qp
> prevents this.
> 
Ack,addressed in v3.
>> +
>> +	/* If more than one queue is stalled or if particular queue has been
>> +	 * stalled again in less than 2 * timeout, progress to port level
>> +	 * reset recovery.
>> +	 */
>> +	if (mana_tx_multi_queue_stalled(netdev) ||
>> +	    (last && time_before_eq(jiffies, last +
>> +	     2 * netdev->watchdog_timeo))) {
>> +		/* Note: If there are pending queue reset work for this
>> +		 * port(apc), subsequent request queued up from here are
>> +		 * ignored. This is because we are using the same work
>> +		 * instance per port(apc).
>> +		 */
>> +		queue_work(ac->per_port_queue_reset_wq, &apc->queue_reset_work);
>> +		return;
>> +	}
> 
> [Severity: Medium]
> Can a single wedged parent EQ fail to escalate to a port reset here?
> 
> When a parent EQ loses its MSI-X interrupt, scheduling tx_qp->tx_cq.napi
> drains the TX CQ once and wakes the queue, but does not recover the EQ.
> If the queue then takes longer than watchdog_timeo (15s) to fill and stop
> again, the next timeout arrives more than 2 * watchdog_timeo after last.
> 
> Because last_tx_timeout is overwritten on every timeout, time_before_eq()
> stays false and mana_tx_timeout() keeps polling instead of escalating.
> This regresses recovery into repeated 15-second TX stalls and leaves the
> paired RX queue on apc->eqs[i].eq permanently dead, as RX has no watchdog.
> 
> Checking whether a normal EQ interrupt arrived since the last CQE poll (for
> example via cq->dim_event_ctr, incremented only in mana_schedule_napi())
> would detect an unrecovered EQ regardless of TX rate.
> 
Ack,addressed in v3.
