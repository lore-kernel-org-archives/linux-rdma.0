Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361158;
	b=fcLMcg165BoiYkZQKtUUHyoaNBPFL2OwRAtSPjnt+18cXSNZ1jIAGBje934iBF7eBSZ9
	 81RNRW0nsLba3+JbXJU8NuwDbJUaW7ENZVChG7HdyIxV8YBAa8caiIJx0DGLYj3/BYs7j
	 W2NFKLSBvAEdtewu3UV8+1vU1zj0XtBQPDGT1izC3I0ZKu3usFWRkXvOk41dr7BtU9ybJ
	 VMQTyozIOJrfcvDCnNccRzPF6fNVVO97zsvK3R2lH4Pgdq2Gpm8ZwucdoxY/UWxQ90w6r
	 1ZDbflkZw4k86GdkPU9AH6mETi/LzIFHVUoXht8LrCynU1obfHJxiSjGNK6S6Pps49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361158;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QgngckOcYK7Fh3RbtokE1ZDLM0CswA4Zab76ST5alpU=;
	b=jgLX+/5sfWNuusjf78iJCp3tfEboQF1htjMsCcqGEmtvFuI9ZaqxinEuPFvIqJ/HXK93
	 pAIhU7WXL2sPwflHyo7pzHOi0DVHHeCIA3nH9/J1p2Z2XfmdM1QZw+m7eMkNKn6lj6pNf
	 3puclt+uEVUbMMUxmFBRu/YPl53mf+SgDJySZaEbGRDjwZecZuw7YQ+ezfuklYS8Z4Muu
	 i+GIUpkvAA06i029kTYD4TEM6xLtMkHpeQDrFYz9UBZ4orgsbuqAbWeVx309WEKG9y5oP
	 AzgBp8QzDaEd39xbbuAFxbK2y2Z7FT4uRFI6V3Hqyr66QEuK5HMLj7d+HFvX5+/ualg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iA/VTPrh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2891606A31D
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iA/VTPrh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 560CC1F01564;
	Tue, 15 Dec 2026 18:59:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361158;
	bh=QgngckOcYK7Fh3RbtokE1ZDLM0CswA4Zab76ST5alpU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iA/VTPrhNsLVz8jwZHgU2NIDtbFYalmpNpddXyOvc2C8WnGubygGQgOMZK8WBnEeN
	 x7rwX3sGWH4LXW6I+gt1Yy7mP10t8fuDntzba9J1hcSbBabJRYZFS7sU/u14vI47To
	 cDW3xoZMvkMj5gM+/EnojuJZU7znmRAzsxT9rvdtpealIKeUUMqw9dOCoa0mbIzkzG
	 iXTIovz+MFSR+p3oKuR3qNUZYYYyR5tMe8u/VCNM8xeVduvGLYqwZD8GxqIbf54QIM
	 VlUw3VtnJ5QjfNvSJS6sIysXjDtsII85jZLuO4MXcbllzhPiwHis1xwrWtBA2n4fSP
	 LyrZz7rB32jAQ==
Message-ID: <sashiko-outbox-271297@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/4] net/mlx5: SD, set up the group from
 mlx5_load()/mlx5_unload()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214185738.523873-3-tariqt@nvidia.com>
References: <20261214185738.523873-1-tariqt@nvidia.com>
 <20261214185738.523873-3-tariqt@nvidia.com>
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
Date: Tue, 15 Dec 2026 18:59:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] net/mlx5: UAF and unbalanced rwsem unlock in SD init/cleanup vs
  MPESW
- [Medium] net/mlx5: mlx5_sd_is_supported() misses eth enabled/supported
  checks
--

commit 77558ce1e402709059fa8230c7ac83c73f401cdf
Author: Shay Drory <shayd@nvidia.com>

net/mlx5: SD, set up the group from mlx5_load()/mlx5_unload()

This commit moves Socket-Direct group initialization and cleanup from the
mlx5e auxiliary driver probe/remove/suspend/resume paths into mlx5_load()
and mlx5_unload(), and builds lib/sd.o unconditionally in mlx5_core.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c b/drivers/n=
et/ethernet/mellanox/mlx5/core/lib/sd.c
> index 39cd0777adb1c..37e2a05fac23c 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lib/sd.c
> @@ -252,6 +252,9 @@ static int sd_init(struct mlx5_core_dev *dev)
>  	if (!mlx5_core_is_pf(dev))
>  		return 0;
> =20
> +	if (!mlx5_core_is_eth_enabled(dev) || !mlx5_eth_supported(dev))
> +		return 0;
> +
>  	err =3D mlx5_query_nic_vport_sd_group(dev, &sd_group, &group_size);
>  	if (err)
>  		return err;

[Severity: Medium]
Should mlx5_sd_is_supported() also check mlx5_core_is_eth_enabled() and
mlx5_eth_supported()?

With the CONFIG_MLX5_CORE_EN stub removed from lib/sd.h,
mlx5_sd_is_supported() now runs even when CONFIG_MLX5_CORE_EN=3Dn (as well
as when enable_eth is disabled via devlink) and returns true on an
SD-capable PF even though sd_init() skips SD setup.  As a result,
mlx5_lag_dev_alloc() skips registering ldev->nb, which breaks regular LAG
netdev tracking for peer ports on a multi-port HCA if this PF allocates
the shared mlx5_lag.

mlx5_lag_sd_single_port_supported() also returns true in this case,
allocating an unused mlx5_lag instance on single-port SD PFs.

[ ... ]

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net=
/ethernet/mellanox/mlx5/core/main.c
> index 6e9c4fb2f85d9..cc334dba4d6dc 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c

[ ... ]

> @@ -1331,6 +1332,12 @@ static int mlx5_load(struct mlx5_core_dev *dev)
>  		goto err_sriov;
>  	}
> =20
> +	err =3D mlx5_sd_init(dev);
> +	if (err) {
> +		mlx5_core_err(dev, "SD init failed %d\n", err);
> +		goto err_sd;
> +	}
> +
>  	mlx5_sf_dev_table_create(dev);
> =20
>  	err =3D mlx5_devlink_traps_register(priv_to_devlink(dev));
> @@ -1347,6 +1354,8 @@ static int mlx5_load(struct mlx5_core_dev *dev)
>  	mlx5_devlink_traps_unregister(priv_to_devlink(dev));
>  err_traps_reg:
>  	mlx5_sf_dev_table_destroy(dev);
> +	mlx5_sd_cleanup(dev);
> +err_sd:
>  	mlx5_sriov_detach(dev);
>  err_sriov:
>  	mlx5_lag_remove_mdev(dev);
> @@ -1379,6 +1388,7 @@ static void mlx5_unload(struct mlx5_core_dev *dev)
>  	mlx5_devlink_traps_unregister(priv_to_devlink(dev));
>  	mlx5_vhca_event_stop(dev);
>  	mlx5_sf_dev_table_destroy(dev);
> +	mlx5_sd_cleanup(dev);
>  	mlx5_sriov_detach(dev);
>  	mlx5_lag_remove_mdev(dev);
>  	mlx5_ec_cleanup(dev);

[Severity: High]
Can moving mlx5_sd_init() and mlx5_sd_cleanup() out from under
hca_devcom_comp race with mlx5_mpesw_sd_devcoms_lock() and cause a
use-after-free on sd->devcom?

Previously, mlx5_sd_init() and mlx5_sd_cleanup() ran from mlx5e while
mlx5_register_device() and mlx5_unregister_device() held
hca_devcom_comp.  Now mlx5_unload() runs mlx5_sd_cleanup() without
hca_devcom_comp while dev is still published in ldev->fns, allowing a
concurrent mlx5_mpesw_work() on a peer port to race with teardown:

CPU0 (PF0 unload)                 CPU1 (ldev->wq)
mlx5_unload(PF0)
  mlx5_sd_cleanup(PF0)
                                  mlx5_mpesw_work()
                                    mlx5_devcom_comp_lock(hca_devcom)
                                    mlx5_mpesw_sd_devcoms_lock(ldev)
                                      sd_devcom =3D mlx5_sd_get_devcom(PF0)
    mlx5_devcom_comp_unlock(...)
    sd_unregister(PF0)
      devcom_free_comp_dev()
        kfree(devcom)
        kref_put(&comp->ref, ...)
    sd_cleanup(PF0)
      kfree(sd)
                                      mlx5_devcom_comp_lock(sd_devcom)
                                        down_write(&devcom->comp->sem)
                                          <-- use-after-free

The same race happens in reverse during mlx5_load(): PF0 is already in
ldev->fns with PF0->sd =3D=3D NULL when mlx5_mpesw_sd_devcoms_lock() skips
it, and if sd_register() installs sd->devcom before
mlx5_mpesw_sd_devcoms_unlock() runs, unlock calls up_write() on an
rw_semaphore it never acquired.

Holding hca_devcom_comp around mlx5_sd_init() and mlx5_sd_cleanup() (or
keeping SD setup outside the ldev->fns lifetime window) would avoid both
races.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214185738.5238=
73-1-tariqt@nvidia.com?part=3D2
