Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798194504;
	b=r/KVQi5+gj+H9AADO4Sx1yW04rQd64EMdZBmOIQZVwHp9SaGnXuft+e99Kw9Lg3YuY/u
	 SPQdqSWyJPokeesv2cctrrmsl++k8WhQ3bznZFfrGpCBTOkHYy50i6AQjfIvTfOcICgSD
	 d1TWjtnGbvUjujRXcRPgfNszaeIfgTpdBo4uRrHYXv7HpY0aQ5P/Jke9ScTBr0JljcILi
	 H6lHDG4pxpZQHoNPwezjTrrqsLo4QUnmKAEJhhySAQAothtPz3n8OK0sm/pPjnaojEhu/
	 ENF3SSHcMg5hyXOXf7JOyPL2jXQG1WqwUgU1nNlMMWfQnvpk7H9eNLNLDkvBiBOLwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798194504;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=nay9/P9FiJgtwCO3E65UHYOz4wkZ2vV3CNzo3UypjTc=;
	b=AG9oMUguXZepj57/osdh2A+cr2cvs+FMtMLREpI73qgtdQ/C3F17rUDd98Mp5lrOTCPK
	 wnFWHX/A42TwCuj910MDDadiMJL5wveGeIk0EhxWpjwrcJwUQSgufAEYDZpHRJOlGWI3A
	 eQN8wvhuglKeAcLP0WpHhdRNU3vYl5K0Yw5OZBVHVoC+UmYHJeF3eM3cuwtokXpDadDjS
	 bQZ4ehN5unSzP1S8dWJNNKTegKTKItORhQarD1nobOmItq897xZkAxDve2lTPCciHPIbl
	 lQE+RYaro+CjNUiizKaY6EEhQ0d+f1Zvd+ERnV8xBTF437N+wnDNbKN7LjB6CiM2yAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtN4R+J9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C16A5606A31A;
	Fri, 25 Dec 2026 10:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtN4R+J9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38991F000D9;
	Fri, 25 Dec 2026 10:28:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798194504;
	bh=nay9/P9FiJgtwCO3E65UHYOz4wkZ2vV3CNzo3UypjTc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XtN4R+J91088FZ8kE80zd0GZ4g2x5ICEG73mZ5UROX7wqiKE9lsGXa2UmYp5dRQu1
	 I3JNZEDaQBrZIZbFAGVleySaGq21gxx/jxs5qqzqtd/sJMxEGMAPp98oX2o71sI6LO
	 espGNdK/oYslaUU873irkIYUVz2uC6083rix6mxWGZz47s3TBTjgr/W9FgnuvLgZBA
	 ewCeBNyaTxSQtr48nuGOO/TO3alpocsqT+dguaOl74FgN+3hqXfgpCdVdGFvb6HAGZ
	 L3S2/nKf8NWP3gFIAs2sU1RZj/tA99Y8ecaJArrw0g60DQAuf+I2cGmzQ+WCDTVpzr
	 1zZgx/WvmwmPg==
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
From: netdev-bot+sashiko@kernel.org
To: 2024302183046@whu.edu.cn
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Fri, 25 Dec 2026 10:28:23 +0000
Message-ID: <179819450347.179043.8424749503718818936@kernel.org>
In-Reply-To: <179792445089.243262.111644908968744070@whu.edu.cn>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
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

Critical: 0 · High: 2 (1) · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] On a lightweight SF, the newly added mlx5_drain_fw_reset() call
  in mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown() can write to a…
- [High] The fix depends on mlx5_drain_fw_reset() leaving fw_reset->wq
  empty before mlx5_uninit_one() takes devl_lock and intf_state_mutex…
- [Low] The commit message presents a concrete deadlock and adds Cc:
  stable.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but
  mlx5_drain_fw_reset(), now also used by the SF remove path, does not…

--

net/mlx5: SF, drain fw_reset before teardown

This patch adds mlx5_drain_fw_reset() calls to mlx5_sf_dev_remove() and
mlx5_sf_dev_shutdown(), before mlx5_drain_health_wq(). This matches the PCI
remove_one() and shutdown() paths. The goal is to avoid a deadlock between
fw_reset work items and destroy_workqueue(fw_reset->wq) during SF teardown.

> If a firmware reset work item such as
> mlx5_sync_reset_reload_work() is running or queued on fw_reset->wq, it
> attempts to acquire mdev->intf_state_mutex (via mlx5_enter_error_state())
> and devl_lock(), deadlocking with destroy_workqueue(fw_reset->wq).

[Severity: Low]

Under what conditions does an SF get these work items queued?

fw_reset is only allocated when firmware exposes MFRL:

mlx5_fw_reset_init() {
	...
	if (!MLX5_CAP_MCAM_REG(dev, mfrl))
		return 0;
	...
}

So the deadlock depends on firmware exposing MFRL and
PCI_SYNC_FOR_FW_UPDATE events to SF functions.

The sync reset handlers also act on dev->pdev. For an SF that is the parent
PF's pci_dev, because mlx5_sf_dev_probe() sets
mdev->pdev = sf_dev->parent_mdev->pdev. For example:

mlx5_sync_reset_now_event() {
	...
	err = mlx5_sync_pci_reset(dev, fw_reset->reset_method);
	...
}

fw_live_patch_work is the item most likely to reach an SF, and
mlx5_fw_live_patch_event() takes neither intf_state_mutex nor devl_lock.

This is tagged for stable, and the note below the cut line says it was found
by reading the code. Could the commit message state the firmware or
configuration where an SF receives reset_reload/now/unload work? If that
isn't known, could it describe the change as a consistency fix that matches
remove_one() and shutdown()?

The change isn't purely a no-op either; see the lightweight SF comment
below.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> index 4391ef0bab5df..59bb04f62739f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c

[ ... ]

> @@ -96,6 +97,7 @@ static void mlx5_sf_dev_remove(struct auxiliary_device *adev)
>  
>  	devlink = priv_to_devlink(mdev);
>  	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);

[Severity: High]

Can this call touch an already freed dev->priv.fw_reset on a lightweight
SF?

Local SFs are probed through mlx5_init_one_light(), which never allocates
fw_reset. A devlink reload (DRIVER_REINIT) of such an SF goes:

mlx5_devlink_reload_up()
  mlx5_init_one_devl_locked()
    mlx5_init_once()
      mlx5_fw_reset_init()
        dev->priv.fw_reset = fw_reset;

A later step can fail: a later mlx5_init_once() step, mlx5_load(),
mlx5_register_device(), or devl_params_register() inside
mlx5_fw_reset_init() itself. On those error paths the struct is freed but
the pointer is not cleared:

mlx5_fw_reset_cleanup() {
	...
	destroy_workqueue(fw_reset->wq);
	kfree(dev->priv.fw_reset);
}

mlx5_fw_reset_init() {
	...
	if (err) {
		destroy_workqueue(fw_reset->wq);
		kfree(fw_reset);
		return err;
	}
	...
}

In that case the SF also stays lightweight.
MLX5_PRIV_FLAGS_DISABLE_ALL_ADEV is only cleared by mlx5_register_device(),
which isn't reached when mlx5_load() fails. On the err_register path,
mlx5_unregister_device() sets the flag again. The failed reload doesn't
unbind the auxiliary device.

On a later remove or shutdown, mlx5_drain_fw_reset() gets past its NULL
check. It then runs set_bit(), six cancel_work_sync() calls, and possibly
mlx5_sync_reset_clear_reset_requested(), all on freed memory. Before this
patch, the lightweight branch through mlx5_uninit_one_light() never touched
fw_reset.

The new call in mlx5_sf_dev_shutdown() has the same problem.

Would it work to set dev->priv.fw_reset = NULL in mlx5_fw_reset_cleanup()
and in the mlx5_fw_reset_init() error path? Another option is to drain only
on the non-lightweight branch.

A related read of the same stale pointer already exists on a retried
reload, through mlx5_devlink_reload_down() -> mlx5_fw_reset_in_progress().

[Severity: High]

Does mlx5_drain_fw_reset() really leave fw_reset->wq empty before
mlx5_uninit_one() takes devl_lock and intf_state_mutex and reaches
destroy_workqueue()?

The sync reset poll timer checks the flag and then queues the reload work.
Nothing serializes the two steps:

poll_sync_reset() {
	...
	if (fatal_error) {
		mlx5_core_warn(dev, "Got Device Reset\n");
		if (!test_bit(MLX5_FW_RESET_FLAGS_DROP_NEW_REQUESTS, &fw_reset->reset_flags))
			queue_work(fw_reset->wq, &fw_reset->reset_reload_work);
	...
}

mlx5_drain_fw_reset() cancels reset_reload_work before the timer is
stopped. The timer is only stopped later, through
mlx5_sync_reset_clear_reset_requested() -> mlx5_stop_sync_reset_poll().

A possible interleaving:

timer (poll_sync_reset)            remove (mlx5_sf_dev_remove)
test_bit(DROP_NEW_REQUESTS) == 0
                                   set_bit(DROP_NEW_REQUESTS)
                                   cancel_work_sync(&reset_reload_work)
                                     returns, nothing queued yet
queue_work(reset_reload_work)
                                   timer_delete_sync(&fw_reset->timer)
                                   mlx5_uninit_one()
                                     devl_lock()
                                     mutex_lock(&dev->intf_state_mutex)
                                     mlx5_cleanup_once()
                                       mlx5_fw_reset_cleanup()
                                         destroy_workqueue()

The late mlx5_sync_reset_reload_work() ignores the -EALREADY from
mlx5_sync_reset_clear_reset_requested(). It then blocks on intf_state_mutex
in mlx5_enter_error_state(). If it gets past that, it blocks on devl_lock
through mlx5_fw_reset_complete_reload() -> mlx5_sync_reset_unload_flow() ->
mlx5_unload_one().

Isn't this the same deadlock the commit message describes?

fw_reset_event_notifier() has the same test-then-queue window on
DROP_NEW_REQUESTS for reset_now_work and reset_unload_work.

Would it help to stop the poll timer before
cancel_work_sync(&reset_reload_work), or to cancel the reload work again
after the timer is stopped? The PCI remove_one() path shares this helper
and has the same window.

>  	mlx5_drain_health_wq(mdev);
>  	if (mlx5_dev_is_lightweight(mdev))
>  		mlx5_uninit_one_light(mdev);
> @@ -112,6 +114,7 @@ static void mlx5_sf_dev_shutdown(struct auxiliary_device *adev)
>  	struct mlx5_core_dev *mdev = sf_dev->mdev;
>  
>  	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);

[Severity: High]

This is a pre-existing issue and was not introduced by this patch. Now that
the SF paths also depend on mlx5_drain_fw_reset(), does it stop every async
fw_reset user before mlx5_fw_reset_cleanup() frees the struct?

reset_timeout_work runs on system_wq through schedule_delayed_work(). Its
only cancel is non-sync:

mlx5_sync_reset_clear_reset_requested() {
	...
	if (current_work() != &fw_reset->reset_timeout_work.work)
		cancel_delayed_work(&fw_reset->reset_timeout_work);
	...
}

destroy_workqueue(fw_reset->wq) doesn't flush system_wq. If
mlx5_sync_reset_timeout_work() wins test_and_clear_bit(RESET_REQUESTED),
the drain skips its clear step and doesn't wait for the timeout work. The
timeout work can then call mlx5_start_health_poll() after
mlx5_drain_health_wq() has run. Later it does:

	clear_bit(MLX5_FW_RESET_FLAGS_RESET_IN_PROGRESS, &fw_reset->reset_flags);

and that can happen after kfree(fw_reset).

There is also fw_reset_event_notifier(), which stays registered until
mlx5_fw_reset_events_stop() in mlx5_unload(). It tests DROP_NEW_REQUESTS
without a lock before calling queue_work().

A reset_request_work queued just after the drain's cancel_work_sync() can
win devl_trylock() before mlx5_uninit_one() takes devl_lock, and then runs:

mlx5_sync_reset_request_event()
  mlx5_sync_reset_set_reset_requested()
    mlx5_stop_health_poll(dev, true);
    mlx5_start_sync_reset_poll(dev);
      add_timer(&fw_reset->timer);

mlx5_fw_reset_cleanup() has no timer_delete_sync() or timer_shutdown_sync()
for fw_reset->timer. poll_sync_reset() keeps re-arming itself with
mod_timer() as long as no fatal error is seen.

Can this leave a live timer_list inside the freed struct mlx5_fw_reset?

The PCI remove_one() path is affected as well.

>  	mlx5_drain_health_wq(mdev);
>  	mlx5_unload_one(mdev, false);
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179792445089.243262.111644908968744070%40whu.edu.cn
