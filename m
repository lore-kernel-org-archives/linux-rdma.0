Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327100;
	b=E7oQh1/vYau0ooSfGQZq8HLufK+GBVjFHchvlE6mtb+uIx3daF2+oQt0EFyS+TL3xvvd
	 +CqUk3achkrJWn08KUQH02hRMO1gEiE7+lehAUU8SEndbA/mhLddZ2fqxK84uy5JYYHQt
	 47PPqDoVg5vmJbEHNe22U+Vn5bzm+BAZUHqfV8tPAXH1833bvpPgJs6rpVTtsz2I3z0RC
	 o+TFHH1INBsC7l66g9i4XLkTGMrBwGV3C1vj5CU4YqoxtRPjr0k34oBm6wJ6AtiIwRP29
	 8yUvicsrzVChzpIrK0tC8mZLm8KHo5hpwNNIHlWcWL6U4/Co+bDOmfgRjthZKcP4q7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327100;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UbaCsEmUV6YOMK9Lzi7cK/9Cas/bsHkjMZLYXYwaHBw=;
	b=Z+1VBWR6gVrJTiaW/tM9fNcxAi+nQJLh4QYgs0Gpa1pzFLhBDKiul/XTweE6qcYXym1g
	 eflUKcUP7iheZ85S3ofiQfb29OmvxKoSA59bo5qC5Ye1DXxlHCuSa8XymoUS+Xi0Pglf1
	 S8CeiZ9h/FN0ofXtmo12ZAeZEaoORnW1kN0RcPh7JMeU2yk/lUCVcZxtj1r31R9mJeV0J
	 iD6HXtBYCGIjrmNsvDg0uk+G3T9u/+dcTKIiRL/VaSpC0NOKnqxbxQjz/Ot6XbPA27+/L
	 tRCFdTEk6sZfgV4PJKPACjzwBUInnIsf2nJu79JwwNamHc0V+AssczP8pbRu24Tqm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbSuioGP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A8C606A322;
	Thu,  3 Dec 2026 19:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbSuioGP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1CB31F000C2;
	Thu,  3 Dec 2026 19:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327099;
	bh=UbaCsEmUV6YOMK9Lzi7cK/9Cas/bsHkjMZLYXYwaHBw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BbSuioGPMUl3xDY3XJB7snn+Y8eCupoOO/0E8P3H9wsnRMoJvtHo17Z+bPiI5D6iQ
	 A2apxN1ovkd0d8aMPXmisw3BF5QuxEGRGaIy5qmZEUzvp4GKX80zEatGTPUytGgqEB
	 NWaBv/8gKLe0KQgjYqzrarZFw4qSpygeYcQZn9bQoL5jVGN8zd1ZJt2/Auk0DCWWhk
	 q1UIaJSmlKECGHhMjnM9rAMXJIeIm40GMpSWLPccGRSTu3nPQgNukaGQvqwK7BGo1N
	 UPEheQsSdmAMQu/qBmsQcq5IelKIhOHGY4peEuDVEHbgXRUENXCgRBjck2NxB6Q/Hd
	 pwdmXyLDynLUw==
Subject: Re: [PATCH net] net/mlx5: Enter error state on surprise removal
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@mellanox.com,
 moshe@nvidia.com, parav@mellanox.com, saeedm@mellanox.com, saeedm@nvidia.com,
 udar@nvidia.com
Date: Thu, 03 Dec 2026 19:44:58 +0000
Message-ID: <179632709835.3146.7657185898438703939@kernel.org>
In-Reply-To: <20261202194317.3593082-1-tariqt@nvidia.com>
References: <20261202194317.3593082-1-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 2 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] remove_one() now calls mlx5_health_enter_error_state_drained().
- [Medium] The patch only fixes the error-state entry on the PCI
  remove_one() path.
- [Medium] mlx5_health_enter_error_state_drained() (health.c) reads the
  fatal sensors only once, right after mlx5_drain_health_wq().

--

net/mlx5: Enter error state on surprise removal

On PCI surprise removal, remove_one() now checks the fatal sensors after
it drains the health work. If the device is dead and the interface is
up, it puts the device in error state, so already-posted work such as
IPoIB multicast leave MADs can complete. A new helper does this:
mlx5_health_enter_error_state_drained(). It skips the "previous error is
still being handled" check of mlx5_enter_error_state().

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/health.c b/drivers/net/ethernet/mellanox/mlx5/core/health.c
> index aeeb136f5ebc7..622c9e0f065d9 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/health.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/health.c
> @@ -224,6 +224,18 @@ void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force)
>  	mutex_unlock(&dev->intf_state_mutex);
>  }
>  
> +/* Caller must drain the fw_reset and health work before calling this */
> +void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev)
> +{
> +	if (!mlx5_health_check_fatal_sensors(dev))
> +		return;

[Severity: Medium]

This sensor check runs only once, right after mlx5_drain_health_wq(). What
happens if the device or firmware goes fatal after this check but before
the IB device is unregistered?

mlx5_drain_health_wq() sets MLX5_DROP_HEALTH_WORK and cancels the works,
but the health poll timer stays armed. Only mlx5_stop_health_poll() in
mlx5_function_disable() stops it, and that runs at the end of
mlx5_uninit_one(). By then mlx5_sriov_disable() and
mlx5_unregister_device() have already removed the IB device.

If the failure happens in that window:

poll_health()
    dev->state = MLX5_DEVICE_STATE_INTERNAL_ERROR;
    mlx5_trigger_health_work(dev);

mlx5_fw_fatal_reporter_err_work()
    if (test_bit(MLX5_DROP_HEALTH_WORK, &health->flags)) {
        mlx5_core_err(dev, "health works are not permitted at this stage\n");
        mutex_unlock(&dev->intf_state_mutex);
        return;
    }

In that case mlx5_cmd_flush() never runs, and mlx5_ib never receives
MLX5_DEV_EVENT_SYS_ERROR.

The commit message says "once the health work is drained, nobody else
will handle an error that poll_health() already marked". Wouldn't the
same reasoning also apply to errors that poll_health() marks after this
check?

pciehp surprise removal is covered here, because
pciehp_unconfigure_device() calls pci_dev_set_disconnected() before the
device is removed. Two windows remain:

  - a device or FW failure during an orderly unbind
  - a surprise removal that races an orderly remove already in progress

> +
> +	mutex_lock(&dev->intf_state_mutex);
> +	if (test_bit(MLX5_INTERFACE_STATE_UP, &dev->intf_state))
> +		enter_error_state(dev, false);

[Severity: High]

Could this lead to a use-after-free of struct mlx5_ib_dev?

enter_error_state() does:

    mlx5_notifier_call_chain(dev->priv.events, MLX5_DEV_EVENT_SYS_ERROR, (void *)1);

The mlx5_ib listener does not handle the event inline.
mlx5_ib_sys_error_event() in drivers/infiniband/hw/mlx5/main.c defers it
to a work item:

    work->dev = container_of(nb, struct mlx5_ib_dev, sys_error_events);
    ...
    queue_work(mlx5_ib_event_wq, &work->work);

It takes no reference on the ibdev.

Right after this, on the same thread, remove_one() continues into:

remove_one()
  mlx5_uninit_one()
    mlx5_unregister_device()
      del_adev()
        mlx5r_remove()
          __mlx5_ib_remove()
            mlx5_ib_stage_sys_error_notifier_cleanup()
              mlx5_notifier_unregister()
            kfree(dev->port);
            ib_dealloc_device(&dev->ib_dev);

Nothing in this sequence flushes or cancels mlx5_ib_event_wq. It looks
like the queue is only destroyed at module exit.

Suppose mlx5_ib_handle_sys_error_event() has not run yet when
ib_dealloc_device() frees the device. It would then run on freed memory:

    struct mlx5_ib_dev *ibdev = work->dev;
    ...
    mlx5_ib_handle_internal_error(ibdev);
    ...
    ibdev->ib_active = false;

That includes walking the QP/CQ lists. The window is a backlogged ordered
workqueue, or a delay in creating workers under memory pressure.

The missing flush in mlx5_ib is older. It can also be reached from
mlx5_pci_err_detected() and from the fatal work unload path. This patch,
though, sends SYS_ERROR right before synchronous IB teardown on every
surprise removal, and the fix depends on that async handoff.

Should the mlx5_ib teardown flush mlx5_ib_event_wq, or cancel the pending
sys_error work, before it frees the device?

> +	mutex_unlock(&dev->intf_state_mutex);
> +}

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
> index 0439fcfb9ce57..567df9d8eb524 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
> @@ -2014,6 +2014,7 @@ static void remove_one(struct pci_dev *pdev)
>  	set_bit(MLX5_BREAK_FW_WAIT, &dev->intf_state);
>  	mlx5_drain_fw_reset(dev);
>  	mlx5_drain_health_wq(dev);
> +	mlx5_health_enter_error_state_drained(dev);

[Severity: Medium]

This fixes remove_one(). Are there other drain-then-teardown paths that
leave the device in the same drained but never-errored state?

mlx5_sf_dev_remove() in sf/dev/driver.c does:

    set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
    mlx5_drain_health_wq(mdev);
    if (mlx5_dev_is_lightweight(mdev))
        mlx5_uninit_one_light(mdev);
    else
        mlx5_uninit_one(mdev);

mlx5_sf_dev_shutdown() also drains the health work and then calls
mlx5_unload_one().

SF mdevs share the parent PF BAR, and mdev->pdev is the parent pdev, so
they are dead too after a PF surprise removal. They are removed from
inside the PF teardown:

remove_one()
  mlx5_uninit_one()
    mlx5_unload()
      mlx5_sf_dev_table_destroy()
        ...
          mlx5_sf_dev_remove()

The SYS_ERROR raised for the PF goes only to the PF's own notifier chain.
So the SF's mlx5_ib device never receives it, and mlx5_cmd_flush() never
runs for the SF.

The PCI shutdown() callback in main.c follows a similar pattern:

    mlx5_drain_fw_reset(dev);
    mlx5_drain_health_wq(dev);
    err = mlx5_try_fast_unload(dev);
    if (err)
        mlx5_unload_one(dev, false);

If poll_health() has already set MLX5_DEVICE_STATE_INTERNAL_ERROR,
mlx5_try_fast_unload() returns early:

    if (dev->state == MLX5_DEVICE_STATE_INTERNAL_ERROR) {
        mlx5_core_dbg(dev, "Device in internal error state, giving up\n");
        return -EAGAIN;
    }

That return comes before its own mlx5_enter_error_state(dev, true).
mlx5_unload_one() then removes the IB aux device with no cmd flush and no
SYS_ERROR first.

Should these paths call mlx5_health_enter_error_state_drained() too?

>  	mlx5_sriov_disable(pdev, false);
>  	mlx5_uninit_one(dev);
>  	mlx5_shd_uninit(dev);

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202194317.3593082-1-tariqt%40nvidia.com
