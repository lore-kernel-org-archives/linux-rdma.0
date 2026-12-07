Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668952;
	b=5Fh/Z7vEMz5sIZ7dIjfQzcOw5S9/+9LFijMPaGrjQAEhQ4V5Wi3PY+nuRo08GcoaOR2K
	 FHkctiKdyvqqLz2ukTQ7uPWYUM3vCn9GzLHERJn2/4PDmyyfxqWeA5xYYexeK9oZT2mm8
	 CuqmEQx6nXz6DubRc87cmCPOFhtymW+iYjC+jTnQMEJvBgc68Xmafkks9Xo/B/CM8Ffg5
	 RJFzY3uurswYZZn1yXuIqO5Bstu9L421IA5Y9Dz/f8TE00Hq46mvHxmfs5b8M5Gq+tmwk
	 s/leVhNyW/c0uQJUIZ2YagpIRlCE1gSexVTgahRLBzKRMTz0Kie/5VB+L4TfG8/vbgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668952;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+yKe8YaIscet2Dwq+R8aKAVOnuufAEobRqtVwYroWFU=;
	b=4jRp4DQV4BLVI8ff7jZcOycfQC5MgjqI76zNaRLRi7Ot6FZVGcC5+fU9lyq0B2Qdpn8n
	 aja3GVwdqKtBs/GFI3Vzsyb2ii7iQqkw2qTCsaPCKRCYk3iYrpexO9F7cx5Sq5fhEfHof
	 QcbrFwAE9iGh5akTHgcPhInyFP+Db2XWKmx1+CXPDCuYv6ijjF0bzNA9qoLNpZHBaZnIn
	 BsNfh/ALyqHR0MhCbglUjux3AL3r9omRO810oxsyIQLQ597EDpUGyLLXdnCi9H+V1/8mR
	 avnkAnGvPqPCdkUK3kCSQ5TfDe2Tcg7FT7B1eaE6YftmabEPyBq/Umv3FWKTmyilsCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUWPgMiH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38F18606A31D
	for <linux-rdma@vger.kernel.org>; Mon,  7 Dec 2026 18:42:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kUWPgMiH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB1B31F0093B;
	Mon,  7 Dec 2026 18:42:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796668951;
	bh=+yKe8YaIscet2Dwq+R8aKAVOnuufAEobRqtVwYroWFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kUWPgMiH3tDSv7bb3RWqeJjmKeM8DlR53Z4NLo+SNAV7hkDqA7DG0Qivi8v8O2wx3
	 a9Gd1k+U3OKCEDZMyPbMh4qTmBJ0FjuTifi6+MscckDyHfJzLMMf5lfibMuuXSCa32
	 l1nsrVoV1TDIztvYgoS5AXDSHMnG9UU7rA3FEYZajVIVMXOyqmz+5U9ytubn2VD78B
	 0B/JEJfJ5/zV5N4N5muYmXTJkZWcOR8Li6sFVSjjupYz9ve863898shsNBCFiX8P6a
	 mSc6rxPq98IeQe0PswBF5rwYqw8X/HPajsou1ien3M2cJGm2Ncodau3my0hdygl8SE
	 DbHuosgyMVFKw==
Message-ID: <sashiko-outbox-254766@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx5: LAG, allocate an ldev for
 single-port SD functions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261206184052.890869-1-tariqt@nvidia.com>
References: <20261206184052.890869-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 18:42:31 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] RDMA/mlx5: single-port SD activates invalid LAG TX port
  affinity on QPs
- [Medium] net/mlx5: LAG registers dead FIB notifier and workqueue for
  single-port SD
- [Medium] net/mlx5: mlx5_lag_dev_alloc() can register bond notifier on
  1-port SD ldev
--

commit 04ad391fd376bf75d8e37bcdd71e7961c86c5850
Author: Shay Drory <shayd@nvidia.com>

net/mlx5: LAG, allocate an ldev for single-port SD functions

This commit allows single-port Socket-Direct (SD) LAG master functions to
allocate a LAG device so they can build a software shared FDB, and rejects
MPESW when an ldev has fewer than two ports.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/=
net/ethernet/mellanox/mlx5/core/lag/lag.c
> index 2cd2319f93189..131e1fa3c85cd 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> @@ -2549,11 +2549,20 @@ void mlx5_lag_remove_mdev(struct mlx5_core_dev *d=
ev)
>  	mlx5_ldev_put(ldev);
>  }
> =20
> +static bool mlx5_lag_sd_single_port_supported(struct mlx5_core_dev *dev)
> +{
> +	return MLX5_CAP_GEN(dev, vport_group_manager) &&
> +	       MLX5_CAP_GEN(dev, lag_master) &&
> +	       MLX5_CAP_GEN(dev, num_lag_ports) =3D=3D 1 &&
> +	       mlx5_sd_is_supported(dev);
> +}

[Severity: High]
Does activating SD shared FDB on a single-port function cause mlx5_ib to
assign invalid LAG TX port affinity on QPs?

Once SD shared FDB activates, mlx5_lag_is_active() returns true and
mlx5_eth_lag_init() sets dev->lag_ports =3D 1 and dev->lag_active =3D true.
In drivers/infiniband/hw/mlx5/mlx5_ib.h:mlx5_ib_lag_should_assign_affinity(=
):

	if (dev->lag_active && mlx5_virt_lag_is_supported(dev->mdev))
		return 0;
	...
	return dev->lag_active ||
		(MLX5_CAP_GEN(dev->mdev, num_lag_ports) > 1 &&
		 MLX5_CAP_GEN(dev->mdev, lag_tx_port_affinity));

Because only virt LAG is excluded when dev->lag_active is true, single-port
SD devices return true here and bypass the num_lag_ports > 1 and
lag_tx_port_affinity capability checks.

Every QP RESET-to-INIT transition in __mlx5_ib_modify_qp() then sets
qpc.lag_tx_port_affinity =3D 1 (and raw packet QPs issue MLX5_CMD_OP_MODIFY=
_TIS
with lag_tx_port_affinity =3D 1), which can cause firmware QP/TIS modify
commands to fail when no hardware LAG exists.

Checking dev->lag_ports < 2 when dev->lag_active is true would cover both
virt LAG and single-port SD.

>  void mlx5_lag_add_mdev(struct mlx5_core_dev *dev)
>  {
>  	int err;
> =20
> -	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev))
> +	if (!mlx5_lag_is_supported(dev) && !mlx5_virt_lag_is_supported(dev) &&
> +	    !mlx5_lag_sd_single_port_supported(dev))
>  		return;

[Severity: Medium]
Does admitting single-port SD functions here register an unused FIB notifier
and workqueue in mlx5_lag_dev_alloc()?

mlx5_lag_dev_alloc() gates mlx5_lag_mp_init(ldev) only on !ldev->virt_lag.
For a single-port SD device, mlx5_lag_mp_init() allocates a permanently
unused mlx5_lag_mp workqueue and runs a synchronous full init_net FIB dump
at probe via register_fib_notifier().

Every subsequent IPv4 route change in init_net also runs XArray lookups in
mlx5_lag_fib_event() even though multipath LAG can never activate with fewer
than two ports.  Skipping mlx5_lag_mp_init() when ldev->ports < 2 or SD is
supported would avoid this overhead.

[Severity: Medium]
Can mlx5_lag_dev_alloc() still register the bonding netdev notifier on a
1-port SD ldev if its second mlx5_sd_is_supported() call fails?

mlx5_lag_dev_alloc() checks (!mlx5_sd_is_supported(dev) && !ldev->virt_lag)
without checking ldev->ports >=3D 2.  Because mlx5_sd_is_supported() calls
mlx5_query_nic_vport_sd_group() (kvzalloc() plus a FW command) and returns
false on error, an allocation or FW failure registers mlx5_lag_netdev_event.

If the single uplink is then enslaved into a Linux bond,
mlx5_handle_changeupper_event() and mlx5_lag_check_prereq() both pass again=
st
ldev->ports =3D=3D 1, and mlx5_do_bond() calls mlx5_lag_shared_fdb_create()=
 with
group_id 0 while SD shared FDB is active.

On failure, rollback calls mlx5_lag_add_devices_filter() for all devices and
re-enables IB auxiliary devices on the SD secondary; on success, it installs
a conflicting SRIOV shared FDB.  Guarding netdev notifier registration on
ldev->ports >=3D 2 would prevent 1-port bonding regardless of query failure=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206184052.8908=
69-1-tariqt@nvidia.com?part=3D1
