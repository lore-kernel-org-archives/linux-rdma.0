Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969931;
	b=svue2igFX8vaeuI7uHLr7ZgMnNiqXwAphwwxnDOzifapL9y1q0atS9lp8YDOARMhIRy6
	 2jLqDGnp7CaljiTNiAsOSnE94CLvkKVKVvCM0bVNVHaTeHcAHMlxE158XC/DKlrAPTub5
	 qR6PFZPATxWT4uels4hJuWBPdLTxdq7aSWOzGk8fr7zm6bB1D/dieolxTQ9XfAOHA+I76
	 UqyHtEcixSOOSX6Nb58ibX+fgTUtSI5GR4iRhtkVzTWqtr8TjgyozugyZ4z4xV4Qn5tCV
	 hOOthf4/ekDEoXp4G3N8QYTiFDEPl8Q/PtpNI4LnMb75kjciR4URyy8FtUQfFQMKteQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969931;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=DSTWofAvL8a3vOKgDazBBtwpLaS/RhI4hORHy5v2hUA=;
	b=tKXI6qCju94adXjec3g6isimq0qz8/Eyinrn4h3uU4YokKNwC9uvG36x0zTqd5z6EHD2
	 EvjMPQmAd8ZGma00cND5VD63ZHHmfNBNr60CBvwhITdH/v2j9XftvPsbwjP578m57yekN
	 kSbHbbYNWIzy3KCL4p+A8t78jwVS0LCMPnBEr8HwpKeH489FelQk5lZwL5U2W11xhQxv3
	 sksSsft/J7/7wnJ58M8ZxzxTh+JIRzSXfi0DOXRGUgfZts6jT6nNEyiB7b4yRgrf7Zlc0
	 Mbhvn/4rLWhd3aGZSOGHJJDaxGTOWWizvQanA5YSwdLEUQQIyesBch4zAE6R9ubOs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiC9WQsK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E235606A336;
	Fri, 11 Dec 2026 06:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GiC9WQsK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8815C1F0092B;
	Fri, 11 Dec 2026 06:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969931;
	bh=DSTWofAvL8a3vOKgDazBBtwpLaS/RhI4hORHy5v2hUA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=GiC9WQsKxs5xJ9hhCT35emxfFosKcEpf3Rdty2+/pYWQMMJPGc4j+GcHWOeGoeLsY
	 n3ZtOoS5ecpM+AwZlVeh+jWhA3SwM8LaKUweMusCH+rYOobuugmbWwUGkKaKrst2oc
	 6aGwvn8+w39Sq5TD3u5JYDGsVTiwbJtD4T2rMaF5+6Rz563SRLxoTabWBValPJ8h5C
	 g4TixBJJd8utM0mjV+cUwWabYot6fCtXkWjVvGaEX0ThlbpCxJ9TwdedfwSmdBiumI
	 7LYOjwZCARUEmQt2MfLdRJF8zyB6flw69UygudsNLOCTG2t+U0gurO34oNKZcr5O4S
	 yAaIY9Po75+hQ==
Subject: Re: [PATCH net-next v14 2/5] net: mana: keep HWC queues until the PF
 acknowledges teardown
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@google.com,
 andrew+netdev@lunn.ch, jgg@ziepe.ca, leon@kernel.org, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, stephen@networkplumber.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 gargaditya@linux.microsoft.com, kees+treewide@kernel.org, kees@kernel.org,
 mawasthi@linux.microsoft.com, weh@microsoft.com, edumazet@kernel.org
Date: Fri, 11 Dec 2026 06:18:49 +0000
Message-ID: <179696992906.3148.5357872704333359749@kernel.org>
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.2@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.2@linux.microsoft.com>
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

Thank you for your contribution! Sashiko AI review found 6 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 5 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The reset path can leave the device bound but dead, with
  nothing left in the driver that will retry.
- [Medium] The retention logic treats every DESTROY_HWC failure as 'the
  PF still owns the HWC DMA'.
- [Medium] The stale-service-work filter cannot tell the binding that
  queued the work from a later rebind of the same pci_dev.
- [Medium] net: mana: mana_gd_resume() bypasses HWC retention on RDMA
  probe error
- [Medium] net: mana: mana_hwc_free_retained_channel() leaks coherent DMA
  on unbind
- [Low] mana_serv_rescan() decides whether to rescan under device_lock
  (`!pdev->dev.driver` for PROBE, `pdev->driver == &mana_driver` for…

--

net: mana: keep HWC queues until the PF acknowledges teardown

This commit keeps the HWC rings and buffers whenever the PF does not
acknowledge DESTROY_HWC. In that case it fences IRQ dispatch and retries
DESTROY before a new ESTABLISH_HWC on the same binding. It also reworks
cq_table publication and frees only software state on final detach. The
PCI service and recovery paths now filter stale work and no longer
escalate to PCI removal when a retained channel cannot be torn down.

Link: https://lore.kernel.org/r/179527856753.3135.1812581824985082274@kernel.org

> diff --git a/drivers/net/ethernet/microsoft/mana/gdma_pci.c b/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> index 208dadbcf977c..e002ecebf8cb9 100644
> --- a/drivers/net/ethernet/microsoft/mana/gdma_pci.c
> +++ b/drivers/net/ethernet/microsoft/mana/gdma_pci.c

[ ... ]

> +static void mana_serv_rescan(struct pci_dev *pdev,
> +			     enum mana_rescan_reason reason)
>  {
> +	struct pci_dev *target = pdev;
>  	struct pci_bus *parent;
> +	bool rescan;
>  

[ ... ]

> +	/* Filter stale work. A separate bind can still race PCI removal. */
> +	device_lock(&pdev->dev);
> +	if (reason == MANA_RESCAN_PROBE)
> +		rescan = !pdev->dev.driver;
> +	else
> +		rescan = pdev->driver == &mana_driver;
> +	device_unlock(&pdev->dev);
> +	if (!rescan)
> +		return;
>  
>  	pci_lock_rescan_remove();
> -
> -	bus = pdev->bus;
> -	if (!bus) {
> -		dev_err(&pdev->dev, "MANA service: no bus\n");
> +	if (!device_is_registered(&pdev->dev))
>  		goto out;
> -	}
>  
> -	parent = bus->parent;
> -	if (!parent) {
> +	if (reason == MANA_RESCAN_FPGA)
> +		target = pci_upstream_bridge(pdev);
> +	if (!target || !target->bus) {
>  		dev_err(&pdev->dev, "MANA service: no parent bus\n");
>  		goto out;
>  	}
>  
> -	pci_stop_and_remove_bus_device(bus->self);
> +	parent = target->bus;
> +	pci_stop_and_remove_bus_device(target);

[Severity: Low]
mana_serv_rescan() decides whether to rescan while holding device_lock(),
but it calls device_unlock() before pci_lock_rescan_remove(). Driver-core
bind and unbind do not take pci_rescan_remove_lock.

Can the binding change while this work waits for pci_rescan_remove_lock?
For example, it could be waiting behind another FPGA rescan that holds the
lock across msleep(MANA_SERVICE_PERIOD * 1000).

Once the lock is taken, only device_is_registered() is checked. That means
pci_stop_and_remove_bus_device(target) may act on a stale decision.

The reset path has a second window. mana_serv_reset() drops its
guard(device) before mana_do_service() calls
mana_serv_rescan(pdev, MANA_RESCAN_RESET), which takes the device lock
again.

Would repeating the binding check after pci_lock_rescan_remove() narrow
this? pci_stop_and_remove_bus_device() already uses the lock order
rescan_remove -> device_lock.

> @@ -82,23 +81,23 @@ static void mana_serv_fpga(struct pci_dev *pdev)
>  	pci_unlock_rescan_remove();
>  }
>  
> -static void mana_serv_reset(struct pci_dev *pdev)
> +/* Return true if recovery needs to escalate to PCI re-enumeration. */
> +static bool mana_serv_reset(struct pci_dev *pdev)
>  {
> -	struct gdma_context *gc = pci_get_drvdata(pdev);
>  	struct hw_channel_context *hwc;
> +	struct gdma_context *gc;
>  	int ret;
>  
> -	if (!gc) {
> -		/* Perform PCI rescan on device if GC is not set up */
> -		dev_err(&pdev->dev, "MANA service: GC not setup, rescanning\n");
> -		mana_serv_rescan(pdev);
> -		return;
> -	}
> +	guard(device)(&pdev->dev);
> +	if (pdev->driver != &mana_driver)
> +		return false;
>  
> +	gc = pci_get_drvdata(pdev);

[Severity: Medium]
Can this check tell the binding that queued the work apart from a later
rebind of the same pci_dev?

mana_pci_schedule_serv_work() sets GC_IN_SERVICE on the current gc. It
then queues work that records only the pdev and the type:

    mns_wk->pdev = to_pci_dev(gc->dev);
    mns_wk->type = type;
    pci_dev_get(mns_wk->pdev);
    INIT_WORK(&mns_wk->serv_work, mana_serv_func);
    schedule_work(&mns_wk->serv_work);

mana_gd_remove() does not cancel this work. Suppose the device is unbound
and bound again before the work gets the device lock. Then
pci_get_drvdata() returns the new gc.

In that case the work sets hwc_timeout to 0 on the new HWC. It then runs a
full suspend, msleep and resume cycle on a binding that never asked for a
reset.

At the end it clears GC_IN_SERVICE on the new gc, even though this work
never set it there. The "Already in service" serialization for that
binding is lost.

If resume returns -ETIMEDOUT or -EPROTO, mana_serv_rescan(pdev,
MANA_RESCAN_RESET) also removes and re-enumerates the new binding. The
pdev->driver == &mana_driver check in mana_serv_rescan() has the same blind
spot.

Would it be enough to record the gc, or a binding generation, in the work
item and compare it under the device lock?

[ ... ]

> @@ -714,7 +720,7 @@ static int mana_gd_resume(struct pci_dev *pdev)
>  
>  	err = mana_gd_setup(gc);
>  	if (err)
> -		return err;
> +		goto check_hwc;
>  

[ ... ]

> @@ -728,6 +734,10 @@ static int mana_gd_resume(struct pci_dev *pdev)
>  
>  cleanup_gd:
>  	mana_gd_cleanup(gc);
> +check_hwc:
> +	/* Keep the binding and DMA handles for a later DESTROY retry. */
> +	if (gc->hwc.driver_data)
> +		return -ENOTRECOVERABLE;
>  	return err;
>  }

[Severity: Medium]
Does the mana_rdma_probe() failure path in mana_gd_resume() still
escalate to PCI removal?

check_hwc is only reached when mana_gd_setup() or mana_probe() fails.
If both succeed and mana_rdma_probe() fails afterwards, the function
calls mana_rdma_remove() and returns err directly:

    err = mana_rdma_probe(&gc->mana_ib);
    if (err)
        mana_rdma_remove(&gc->mana_ib);

    return err;

mana_rdma_probe() sends GDMA_REGISTER_DEVICE through
mana_gd_register_device(). If the PF stops answering here, that
returns -ETIMEDOUT. If it replies with an error status, it returns
-EPROTO. mana_serv_reset() returns true for both, and
mana_do_service() then calls mana_serv_rescan(pdev,
MANA_RESCAN_RESET).

That runs pci_stop_and_remove_bus_device(), and mana_gd_remove()
sends DESTROY_HWC for the channel that is still live. If the same
unresponsive PF does not acknowledge it, mana_gd_free_context() drops
only the software state and the HWC rings and buffers are abandoned.
pci_rescan_bus() then probes the function again, and the new
ESTABLISH_HWC can hand another bundle to the PF.

The commit message says:

    If resume cannot tear down its retained channel, leave it bound
    rather than escalating to PCI removal.

On this path resume never tried to tear the channel down, so the
check_hwc guard is not involved. gc->hwc.driver_data is also non-NULL
for a healthy channel here, so testing it would not separate the two
cases.

Should mana_serv_reset() only escalate to a rescan once the HWC has
been destroyed with an acknowledgement? Or is this path meant to be
handled differently?

[Severity: Medium]
What retries DESTROY on this binding after the reset path returns here?

The first DESTROY_HWC attempt runs in
mana_gd_suspend()->mana_gd_cleanup()->mana_hwc_destroy_channel(). About
10 s later, a second attempt runs in
mana_gd_resume()->mana_gd_setup()->mana_hwc_create_channel(). If both fail,
mana_gd_resume() returns -ENOTRECOVERABLE.

mana_serv_reset() only escalates on -ETIMEDOUT or -EPROTO:

    if (ret == -ETIMEDOUT || ret == -EPROTO) {
        ...
        return true;
    }
    ...
    clear_bit(GC_IN_SERVICE, &gc->flags);
    return false;

So it only logs, clears GC_IN_SERVICE and returns.

By then the netdev is gone. mana_hwc_fence_channel() has fenced the HWC EQ
that delivers GDMA_EQE_HWC_RESET_REQUEST. The other trigger, the
gf_stats_work path in mana_en.c, needs a live mana context.

The commit message says:

    Retry its DESTROY before allocating a replacement on the same binding.

That retry seems to happen only after an external PM resume, a manual
unbind and rebind, or a reboot.

Before this patch, the same failure escalated to a PCI remove and rescan.
That normally brought the VF back.

In mana_gd_probe(), -ENOTRECOVERABLE also turns off the delayed recovery
rescan.

Would a deferred retry be feasible here, for example by rescheduling the
service work? This looks unchanged at the end of the series (dc52d685).

[ ... ]

> diff --git a/drivers/net/ethernet/microsoft/mana/shm_channel.c b/drivers/net/ethernet/microsoft/mana/shm_channel.c
> index d21b5db06e509..df9d05062dd57 100644
> --- a/drivers/net/ethernet/microsoft/mana/shm_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/shm_channel.c

[ ... ]

> -int mana_smc_teardown_hwc(struct shm_channel *sc, bool reset_vf)
> +static int mana_smc_teardown_hwc_locked(struct shm_channel *sc, bool reset_vf,
> +					bool *setup_active)
>  {
>  	union smc_proto_hdr hdr = {};
>  	int err;
>  
> +	lockdep_assert_held(&sc->transaction_lock);
> +
> +	if (!*setup_active)
> +		return 0;
> +
>  	/* Ensure already has possession of shared memory */
>  	err = mana_smc_poll_register(sc->base, false);
>  	if (err) {

[Severity: Medium]
What happens on this path when the device is surprise-removed?

pciehp marks a device that is no longer present with
pci_dev_set_disconnected() before it calls
pci_stop_and_remove_bus_device(). MMIO reads then return all-ones.
MMIO to a VF the host has already revoked presumably reads back the
same way. mana_smc_poll_register(sc->base, false) sees BIT(31) set in
the last dword and waits out the full poll timeout. Then
mana_smc_teardown_hwc() returns -ETIMEDOUT.

mana_hwc_destroy_channel() handles that like any other unacknowledged
DESTROY_HWC. It fences the channel and leaves gc->hwc.driver_data set.
mana_gd_remove() then calls mana_gd_free_context(), and
mana_hwc_free_retained_channel() only kfree()s gdma_eq, gdma_cq and,
through mana_hwc_free_retained_wq(), each wq's gdma_wq and msg_buf.
mana_gd_free_memory() is never called. The six dma_alloc_coherent()
buffers from mana_gd_create_hwc_queue() and mana_hwc_alloc_dma_buf()
are leaked.

The commit message describes this leak as deliberate while the PF may
still use the DMA. Does that still apply once
pci_dev_is_disconnected() is true and the function is being removed?
As it stands, each surprise removal leaks the whole HWC bundle. It
also stalls remove for the poll timeout.

The DMA API notices as well. After the remove callback returns,
__device_release_driver() sends BUS_NOTIFY_UNBOUND_DRIVER and
dma_debug_device_change() reports:

    device driver has pending DMA allocations while released from device

err_printk() uses WARN(), so with CONFIG_DMA_API_DEBUG and
panic_on_warn the unbind panics.

Would it be safe to skip DESTROY_HWC and free the DMA normally when
pci_dev_is_disconnected() reports the device gone? For the live-PF
case, is this unbind WARN considered acceptable?

[ ... ]

> @@ -283,5 +319,19 @@ int mana_smc_teardown_hwc(struct shm_channel *sc, bool reset_vf)
>  		return err;
>  	}
>  
> +	*setup_active = false;
> +
>  	return 0;
>  }

[Severity: Medium]
Only a reply with status 0 clears setup_active. Every other DESTROY_HWC
outcome is treated as "the PF still owns the HWC DMA":

  - an explicit PF NAK, where hdr.status != 0 makes mana_smc_read_response()
    return -EPROTO after the aperture is handed back to the VF
  - a malformed reply
  - a timeout

Teardown always passes reset_vf=false, so mana_smc_poll_register() never
accepts SHMEM_VF_RESET_STATE:

    if (reset && last_dword == SHMEM_VF_RESET_STATE)
        return 0;
    if (!(last_dword & BIT(31)))
        return 0;
    ...
    return -ETIMEDOUT;

During a function reset, an aperture that reads all-ones has BIT(31) set.
It looks PF-owned and times out.

The reset-request flow exists for the case where the PF or HWC is
misbehaving. If the PF has reset and dropped the old HWC install, it may
NAK DESTROY or never answer it. Would the channel then be retained forever?

In that case mana_hwc_create_channel() refuses to issue a new
ESTABLISH_HWC:

    if (gd->driver_data) {
        mana_hwc_destroy_channel(gc);
        if (gd->driver_data)
            return -ETIMEDOUT;
    }

mana_gd_resume() then returns -ENOTRECOVERABLE, and mana_serv_reset() does
not escalate. A device that a rescan used to recover would stay stuck.

Should an explicit NAK, where the PF has returned the aperture, be handled
differently from a lost or unanswered request?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0%40linux.microsoft.com
