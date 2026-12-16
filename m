Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447470;
	b=MCjPUzRQLjHhUI4DYRVZoy00GjVzM2AVdh4mjWwJlQLl9iQvmuxCd0MtpxIyeosRhTWo
	 nvRdSN3NLpozMSx9KPANv3OccyEsd5NiteE9SqNcmulL9Fsbq1vFZ7XiDZZLvVs7VM38n
	 oQ5HY7+2V4y9ApwjK/Y9eqb1ZkyMNb3pl97XD4nSi2sP0+WB2f+YvRiypNKb8KATcL9FO
	 +HgOc756YfgucTQ633hz4cG5riSuevLst4Rq1IueJy3BfK9OW1NblI9Mdteg+P+NiYrGU
	 oeVy5BGhYOqcURwSJtZa50tPfG9+QarIiogIia+35Emc7RSYFbgF4985GObIZOQcYcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447470;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=FCM7CvVzJZGxBc3w/lBA563MUXpQJQManJBb93MmWCw=;
	b=RB3s2QoxlFrW0F50V8BvPGPhd3O8Qn1fZy77bMI6mxwdPPobaOhf+vbZhob1JDsS9PQO
	 HxE+m6xgPUv/kA5gvBpR4Fpm+LJUsLzx1EyVCP7pRbvTp2XUwY0jvTMws+OmVIEBwN/k3
	 DrLVRZTtH918S7eAf3IV1UOaGdBJjvvwCDvlTcr9CeDzqAM74TfA+IdWnX59z/G72svTa
	 wChPI0I7G87nBtzjn/4Cc/eCSjCWDh0fGWHCwjYHqjwMOKXL7W0MHLOKjiKBvHb60oFX1
	 QLFxCyASAt/efC/3ieSUy5qNnyeC1ltDKdcU+p1Mlry6nQbUcKVCQNOInbk3ZtqqzVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox4oFD+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A27606A333;
	Wed, 16 Dec 2026 18:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ox4oFD+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6487D1F00936;
	Wed, 16 Dec 2026 18:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447470;
	bh=FCM7CvVzJZGxBc3w/lBA563MUXpQJQManJBb93MmWCw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ox4oFD+r25arJXp7sB6p+BK9YJMwmMRSZuoFTfVGr7LbvxLaO93wXzk5K1pvAXxC6
	 UvVDaC2gjNmbypPpV67LrFvPVKz5fUxf8jIskpvOM1xDfyWOJWz+XZUcwDCNStMLyW
	 uFC4ILlDBmcdd8ZYR5m1gh0OLwDJdLlScx7aqx57Td1IKSiXYW8kykQTt7oThzRMSq
	 3QzKKdcRmODH8RixQB4GbkglM5qM8UAk7Zm6//5yV9EGzgt+AtCsqU51W9oU3N9QyZ
	 FB+ihBxYvitbiwXiTBGORzMybXnbkjt5uvjPRel6UxK7WWVJCie2dc6fPWXAYxAUAi
	 bwgGnTl83R2Yw==
Subject: Re: [PATCH net-next 2/4] net/mlx5: SD, set up the group from
 mlx5_load()/mlx5_unload()
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com
Date: Wed, 16 Dec 2026 18:57:48 +0000
Message-ID: <179744746892.3136.16289035603757198573@kernel.org>
In-Reply-To: <20261214185738.523873-3-tariqt@nvidia.com>
References: <20261214185738.523873-3-tariqt@nvidia.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] Moving mlx5_sd_init()/mlx5_sd_cleanup() into
  mlx5_load()/mlx5_unload() drops the serialization that the LAG MPESW…
- [Medium] In mlx5_load()
  (drivers/net/ethernet/mellanox/mlx5/core/main.c:1335-1339), any…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the patch
  keeps the same assumption in mlx5e_remove(): a NULL actual_adev is…

--

net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()

This patch moves SD group setup and teardown out of the mlx5e
probe/resume/suspend/remove callbacks and into mlx5_load()/mlx5_unload().
The group now follows the core device lifetime, and mlx5e only tracks its
own eth binding. An SD init error now fails mlx5_load() instead of only the
eth auxiliary device probe.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> index 213f15d285327..9cb108abffeba 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c

[ ... ]

> @@ -7151,7 +7143,6 @@ static void mlx5e_remove(struct auxiliary_device *adev)
>  		_mlx5e_remove(actual_adev);
>  
>  	mlx5_sd_eth_unbind(mdev);
> -	mlx5_sd_cleanup(mdev);
>  	if (actual_adev)
>  		mlx5_sd_put_adev(actual_adev, adev);
>  }

[Severity: High]
This isn't a bug introduced by this patch, but mlx5e_remove() still treats
a NULL return from mlx5_sd_get_adev() as "nothing to tear down". Can this
leak the primary's registered netdev?

Take a combined group with primary P and secondary S. S goes through PCI PM
suspend, which is the only caller that passes suspend=true:

mlx5_suspend(S)
  mlx5_unload_one(S, true)
    mlx5_detach_device(S)
      mlx5e_suspend(S adev)
        mlx5_sd_get_adev() redirects to P's adev
        _mlx5e_suspend(P adev, false)
          mlx5e_detach_netdev(priv)   <- P's netdev stays registered
    mlx5_unload(S)
      mlx5_sd_cleanup(S)              <- SD devcom marked not ready

Suppose S's resume in mlx5_load_one() then fails. With this patch, that
failure can also come from mlx5_sd_init(). The group stays not ready, and a
later removal of P goes:

mlx5_uninit_one(P)
  mlx5_unregister_device(P)
    mlx5e_remove(P adev)
      mlx5_sd_get_adev(P)
        mlx5_sd_eth_ready(P)
          mlx5_sd_get_primary(P) returns NULL
        returns NULL

In that case _mlx5e_remove() is skipped. For P, unregister_netdev(),
profile->cleanup(), mlx5e_destroy_netdev(), mlx5e_devlink_port_unregister()
and mlx5e_destroy_devlink() never run.

Would P's netdev then stay registered after P's mlx5_core_dev is freed?
After rmmod, its netdev_ops would also point into unloaded module text.

Before this patch, mlx5e_suspend() called mlx5_sd_cleanup() itself, and
mlx5e_remove() had the same NULL handling.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
> index 6e9c4fb2f85d9..cc334dba4d6dc 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c

[ ... ]

> @@ -1331,6 +1332,12 @@ static int mlx5_load(struct mlx5_core_dev *dev)
>  		goto err_sriov;
>  	}
>  
> +	err = mlx5_sd_init(dev);
> +	if (err) {
> +		mlx5_core_err(dev, "SD init failed %d\n", err);
> +		goto err_sd;
> +	}
> +

[Severity: Medium]
The commit message says:

    SD init fails only on a FW command or a memory allocation error, which
    the other mlx5_load() steps treat as fatal as well.

Is that accurate? Some of the failure sources here don't fit that
description.

mlx5_init_once() treats a devcom registration failure as non-fatal:

    dev->priv.devc = mlx5_devcom_register_device(dev);
    if (!dev->priv.devc)
        mlx5_core_warn(dev, "failed to register devcom device\n");

With devc left NULL, sd_register() returns:

    if (!devcom)
        return -EINVAL;

On an SD-capable PF, wouldn't a single tolerated allocation failure at init
then make every later mlx5_load() fail?

mlx5_sd_init() also sends FW commands to peer functions:

- When the loading PF is the last to register, it calls
  sd_cmd_set_primary(primary, ...) and sd_cmd_set_secondary(pos, ...) on
  other PFs.
- During sd_register(), the devcom handlers sd_handle_fw_silent_check() and
  sd_handle_primary_set() call mlx5_fs_cmd_query_l2table_silent() on peers.
- sd_cmd_set_primary() returns -EOPNOTSUPP if the primary has no egress
  namespace.

Suppose a peer is in internal error state and has not been unloaded yet.
Could mlx5_internal_err_ret_value() return -ENOLINK for the peer's command
and fail mlx5_load() on a healthy PF? A FW fatal error is usually seen by
all PFs of the NIC, and each one recovers independently.

This error path runs at probe and also in devlink reload, FW reset and
health recovery through mlx5_load_one_devl_locked(). There, a load failure
leaves the device in internal error state and takes down RDMA, the SFs and
the other auxiliary devices. Before this patch, in the suspend=false paths,
only the eth aux bind failed, because add_adev() doesn't propagate probe
errors.

Several other mlx5_load() steps are not fatal on FW or allocation errors:
mlx5_fw_tracer_init(), mlx5_rsc_dump_init(), mlx5_sf_dev_table_create()
and mlx5_lag_add_mdev(). The comment above sd_lag_init() also describes SD
LAG integration as optional.

Should an SD init failure be non-fatal for mlx5_load()? If not, could the
commit message describe these cases?

[ ... ]

> @@ -1379,6 +1388,7 @@ static void mlx5_unload(struct mlx5_core_dev *dev)
>  	mlx5_devlink_traps_unregister(priv_to_devlink(dev));
>  	mlx5_vhca_event_stop(dev);
>  	mlx5_sf_dev_table_destroy(dev);
> +	mlx5_sd_cleanup(dev);
>  	mlx5_sriov_detach(dev);
>  	mlx5_lag_remove_mdev(dev);
>  	mlx5_ec_cleanup(dev);

[Severity: High]
Does moving mlx5_sd_init()/mlx5_sd_cleanup() here drop the serialization
the LAG MPESW code relied on?

Before this patch, the core-driven calls came from mlx5e
probe/resume/suspend/remove. Those run inside mlx5_register_device(),
mlx5_attach_device(), mlx5_detach_device() and mlx5_unregister_device(),
and all four hold dev->priv.hca_devcom_comp. mlx5_mpesw_work() takes that
same component:

    mlx5_devcom_comp_lock(devcom);
    mlx5_mpesw_sd_devcoms_lock(ldev);
    mutex_lock(&ldev->lock);

mlx5_mpesw_sd_devcoms_lock() and mlx5_mpesw_sd_devcoms_unlock() walk the
ldev port fns without ldev->lock. Each loop calls mlx5_sd_get_devcom()
again:

    mlx5_ldev_for_each(i, 0, ldev) {
        sd_devcom = mlx5_sd_get_devcom(mlx5_lag_fn(ldev, i)->dev);
        if (sd_devcom)
            mlx5_devcom_comp_lock(sd_devcom);
    }

With this patch, mlx5_load() calls mlx5_lag_add_mdev() before
mlx5_sd_init(), and mlx5_unload() calls mlx5_sd_cleanup() before
mlx5_lag_remove_mdev(). Neither path holds hca_devcom_comp.

During setup, the lock loop can see PF_A's sd as NULL, and PF_A's
mlx5_sd_init() can then set sd->devcom. Would the unlock loop then release
a devcom rwsem the worker never took? It could even be one PF_A holds
inside sd_register().

During teardown, the worker can read PF_A's sd->devcom just before PF_A's
mlx5_sd_cleanup() frees it in sd_unregister()/sd_cleanup(). Could the
worker's lock call then touch freed memory? And if the unlock loop sees sd
as NULL, would the SD group rwsem stay held and hang the other members?

This looks reachable from the devlink esw_multiport param or an eswitch
mode change on PF_B. Either one runs mlx5_devlink_esw_multiport_set() ->
mlx5_lag_mpesw_enable()/disable() -> mpesw work. That can race with a
devlink reload, PCI probe/remove or health recovery of PF_A, which hold a
different devlink lock.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214185738.523873-1-tariqt%40nvidia.com
