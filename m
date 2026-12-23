Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016892;
	b=lNU8VJbr80KM5hni3ycuFz89kn8dNIYeqpmXSGO6Ef3//2uaPd9EMSqNTre+Ru6t9Ppv
	 UBEMvqbjWrWoWgB7COtjlzCOrgDJoKsOI7DJ9nWUnjbS/IrRoS2hY3Q3BDio/PBEOnp95
	 wWDumY8Ke+kFkisrZHQn+tB0E+0hMwNEQg/1jJmt1/MX3BWMPyYZB30D7lyMTNmEnTUYx
	 tLZcrjmjYDTZNoxPak+sO11e1iGLdaK2H3ezfcQSqUHCRyG+3og+4yE08NpiaVngo5PfN
	 MYVCRNyq9SsnHG4Eq3DsbFRwMmi5DCz0nRD0l1iF+GEbM0E/Cdsj8aKef6YzUtC3AAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016892;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:Content-Language:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=er1GrIJGw/+4zRj/KoQJidvcUiyAY35WK2QF6UAFgiQ=;
	b=DOd61jzQ5S+gr/v1TVkTiYaL9gPUJul9dj6X6BKhMjlf5n/f53drkZHPX69QtDP1wVM3
	 IaIUFwrsiGNy8Atnx0nwNFYbSXrazpF5pnEVpnD3NOBSgh5dJqd/DyJb3PeU4o+jctrPR
	 peSjbwsMiApTeRkvy/VxCHcCSksf14jcR5xr4/a3njHyav7M7AQ4P95GSclClVe5lvUby
	 0TTjtMDqnERPv4YLGJ4iNN5g9t3xmZiuniAnxvEKfJnVOKfaXl/BR6k2DNDPS1vwVrPb8
	 BbPmTyzKKybm3dmLlDoV8cLlY/HYRhxOFEYRDcHupOCCHhi+hWpKaZn2uu+/pOE/DoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=AzKfLgi1;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34B9F606A31A;
	Wed, 23 Dec 2026 09:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34B9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=AzKfLgi1
Received: from [10.26.7.43] (unknown [4.213.232.18])
	by linux.microsoft.com (Postfix) with ESMTPSA id E510D20B7169;
	Wed, 23 Dec 2026 01:08:09 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com E510D20B7169
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1798016890;
	bh=er1GrIJGw/+4zRj/KoQJidvcUiyAY35WK2QF6UAFgiQ=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=AzKfLgi1KHb3lTzkoKvESzbAShQ8qky3UDE5r5LdFgvR8sU/IIYYHEXO45GjY2ODI
	 HPWtGV+4t79v6YK2ZMMAaZTMy+2eovpNO8RLGZsDMgBP3AjCd+2eRBC5e+eESyARwt
	 0mj0eliLKYjZtKoJ9+LbBuRza8NLaNWhoSei/ybs=
Message-ID: <6a2292f4-19c1-4c41-ad0b-d0a814476846@linux.microsoft.com>
Date: Wed, 23 Dec 2026 14:38:08 +0530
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
Subject: Re: [PATCH net v6] net: mana: Avoid waiting on dead HWC after device
 reset
To: sashiko-reviews@lists.linux.dev, linux-hyperv@vger.kernel.org,
 linux-rdma@vger.kernel.org
References: <20261221092651.1743799-1-sahilchandna@linux.microsoft.com>
 <sashiko-outbox-284071@kernel.org>
Content-Language: en-US
From: Sahil Chandna <sahilchandna@linux.microsoft.com>
In-Reply-To: <sashiko-outbox-284071@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22-12-2026 14:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] net: mana: mana_drain_tx_cqs() skips polling if timeout
>   expires before loop
> - [Medium] net: mana: MANA_TX_DRAIN_TIMEOUT is shorter than 15s
>   watchdog_timeo
> --
> 
> commit 3299b5fbd9d2d492654034cb35fcef8b7dd7eb78
> Author: Sahil Chandna <sahilchandna@linux.microsoft.com>
> 
> net: mana: Avoid waiting on dead HWC after device reset
> 
> This commit replaces the sleep-based TX drain in mana_dealloc_queues()
> with synchronous TX CQ polling under a shared 5-second timeout, marks
> the HWC dead after a successful device reset, and fails fast on later
> HWC commands and teardown steps.
> 
>> diff --git a/drivers/net/ethernet/microsoft/mana/mana_en.c b/drivers/net/ethernet/microsoft/mana/mana_en.c
>> index 735c771a2fb15..9ab441b653089 100644
>> --- a/drivers/net/ethernet/microsoft/mana/mana_en.c
>> +++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
> 
> [ ... ]
> 
>> @@ -3806,19 +3812,60 @@ int mana_attach(struct net_device *ndev)
>>  	return 0;
>>  }
>>  
>> +#define MANA_TX_DRAIN_TIMEOUT	(5 * HZ)
>> +#define MANA_TX_DRAIN_POLL_MS	300U
> 
> [Severity: Medium]
> Is 5 seconds too short for MANA_TX_DRAIN_TIMEOUT compared to the 15 * HZ
> ndev->watchdog_timeo set in mana_probe_port() for hardware FPGA
> reconfiguration?
> 
> If a routine detach (such as mana_set_channels()) overlaps a 5-15 second
> FPGA re-config stall, mana_dealloc_queues() prematurely resets the
> device and sets hwc->hwc_dead, disrupting all vPorts and mana_ib users.
> 
> On CDX, mana_cdx_bus_ops has no schedule_serv_work, so a premature reset
> leaves the device down until manually rebound.  Aligning
> MANA_TX_DRAIN_TIMEOUT with at least the 15 * HZ watchdog timeout would
> avoid this.
> 
This is a corner case but i analyzed this scenario. The timeout of 5
seconds was agreed with the hardware team: if sends are still pending
after that, the device can not complete and hence issue flr.
On the paths that reach mana_dealloc_queues() during fpga reconfig
,the reset does not affect anything that is not already
being torn down:
- GDMA_EQE_HWC_FPGA_RECONFIG is handled by mana_serv_fpga(), which
removes the device and rescans the parent bus. The drain runs as part of
that removal.
- On the TX timeout path, the drain only starts after the 15s
watchdog_timeo has fired, so the device is reset only after about
20s without completions. watchdog_timeo is how long a TX queue may stall
before the stack calls mana_tx_timeout(). In testing under load, the
outstanding completions arrived within about 100ms, and completions
delayed by 1s were drained without a reset.So, I would still argue to
keep this version as is with 5 seconds timeout.
>> +
>> +static int mana_drain_tx_cqs(struct mana_port_context *apc,
>> +			     struct hw_channel_context *hwc)
>> +{
>> +	unsigned long timeout = jiffies + MANA_TX_DRAIN_TIMEOUT;
>> +	unsigned int delay_ms = 1;
>> +	struct mana_cq *tx_cq;
>> +	struct mana_txq *txq;
>> +	int i, pending = 0;
>> +
>> +	while (!READ_ONCE(hwc->hwc_dead) && time_before_eq(jiffies, timeout)) {
>> +		if (pending) {
>> +			fsleep(delay_ms * USEC_PER_MSEC);
>> +			delay_ms = min(delay_ms * 2, MANA_TX_DRAIN_POLL_MS);
>> +		}
>> +
>> +		pending = 0;
>> +		for (i = 0; i < apc->num_queues; i++) {
>> +			txq = &apc->tx_qp[i]->txq;
>> +			tx_cq = &apc->tx_qp[i]->tx_cq;
>> +
>> +			if (txq->napi_disabled) {
>> +				do {
>> +					tx_cq->work_done = 0;
>> +					mana_poll_tx_cq(tx_cq);
>> +				} while (tx_cq->work_done);
>> +			}
>> +
>> +			pending += atomic_read(&txq->pending_sends);
>> +		}
>> +
>> +		if (!pending)
>> +			break;
>> +	}
>> +
>> +	return pending;
>> +}
> 
> [Severity: Medium]
> Can mana_drain_tx_cqs() return 0 without polling or counting
> pending_sends if the deadline expires before the loop starts?
> 
> If a VM pause or preemption delays the thread past timeout before the
> while check, the loop never runs and pending stays 0.  Then
> mana_dealloc_queues() skips mana_gd_dev_reset() and immediately unmaps
> and frees live txq->pending_skbs, risking DMA use-after-free.
> 
> Checking hwc_dead upfront and using a do-while loop guarantees at least
> one CQ poll and pending_sends check.
> Ack.
