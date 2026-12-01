Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796163039;
	b=AEm1q/I6gSA5+pjQx5zPCpVbuNyZ+eo6nSTVW4v3WfNhZy5qGsNil+3ENacGvWd90mRr
	 oWd1mwZuIJod6QDqv7MvvfwyNGIEkGfa/cy+62FpuN5d56ut7OuIkdMHxRIfvelIHjh97
	 QHEvDKDHfGzVhNml10LPN9GpirixVxaEUl7Xe4VFAmq7WdLteRHD79aU4VdPl4ipjZce5
	 VPtkVLGSN/uNxribZigWgXMUqel0/M+W3L6AefClXUaEMyrnKc4C3RvUuE6nTtjk+zKG4
	 2DQrIEr0lHkGOUSua9AkkzEH2nm6nAyXP+3A4z5P3s/fNQxl4EhrX7AaHk9kgheDPVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796163039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zh8pKBNm7QBunqnMNXzFtDQZnKCqjxc1GeqSLTp6KUY=;
	b=wI8hRKe3NUxrS9fryfCMoxLGWLWH1drImTpjKO9vFDOdrT88XQBmBmZteQzGWEjVHzH4
	 9EwgdxwygLJRLn4N8eF+rdug0/EChLRSqwWR6LGSWyjmyCWy3y1H+oAWRCToU1iNtZYod
	 p5Be2WA/OawyynkmRMAbcYp7mktBdOjIqploue8Ngj6o11dF/nLVCxC6UMMr7LWPGO+kM
	 j7MqsSCBcPWoAQ0B5ZFoSlRZgQKnSOLz1pq3HBphobZri0N5bMtuIZe+Gs7YqZBH1aboF
	 pzzAChGtYEcbw0+D9EJI1SGcNnoJCjF3Wm8RgLbt2Rps04zkpacvaJDDUab7LijSNzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgBcXxz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA87606A325
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 22:10:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FgBcXxz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667581F00898;
	Tue,  1 Dec 2026 22:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796163039;
	bh=zh8pKBNm7QBunqnMNXzFtDQZnKCqjxc1GeqSLTp6KUY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FgBcXxz6QHwjny8wh0avGN5GheByB+u1G3LWc8iIanr0LekXvZJKFYcBVgowxJ850
	 Mvoj3reH3qdm1wzP/Cnp6qS9+6EuFDyktnvb/Jl9OjV6r080T0pmcBze5PQ2b7/WKC
	 yyG6wbdPD0XOAMafKX/0rYirEBqJ6tqQoPUKlwQQwBz0Vw1PG5sQnxrGxS+2HFfb9D
	 fAVfNh5v0vWVqRhcpYfJYHP2+kQNe8y2ll7/aaoMBmx7X8M3oyF5xrrP7Ibq/41Zxb
	 Bd/ah1zHBQEPkw+eChQTfVpkHHKGyT48mBrb2M3K/0+WEKjJUvfstBR7w1B9ZfkxNC
	 CMczZM/P8OLkw==
Message-ID: <sashiko-outbox-244321@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/3] net/mlx5: support the enable_rdma devlink
 param in runtime cmode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
References: <cover.1796076486.git.metze@samba.org>
 <1541f82d368a2a364c6acf1fc1334c2a5307d8a3.1796076486.git.metze@samba.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 22:10:39 +0000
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
- [Medium] net/mlx5: is_ib_enabled() blocks RoCE LAG RDMA creation when
  disabled on dev0
- [Medium] net/mlx5: unlocked and misordered LAG checks in
  mlx5_devlink_enable_rdma_set()
- [Medium] net/mlx5: mlx5_devlink_enable_rdma_set() fails to reject
  multiport master
--

commit 40c38becdfb875eecd41d559b9c2709d9abe8e93
Author: Stefan Metzmacher <metze@samba.org>

net/mlx5: support the enable_rdma devlink param in runtime cmode

This commit adds runtime cmode support to the enable_rdma devlink
parameter so that a function's RDMA auxiliary device can be unplugged or
plugged without reloading the function or tearing down the netdev.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/dev.c b/drivers/net/=
ethernet/mellanox/mlx5/core/dev.c
> index df2e3ad01819f..a9aa12dabb70a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/dev.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/dev.c
> @@ -193,7 +193,7 @@ bool mlx5_rdma_supported(struct mlx5_core_dev *dev)
>  	return true;
>  }
> =20
> -static bool is_ib_enabled(struct mlx5_core_dev *dev)
> +bool mlx5_rdma_driverinit_enabled(struct mlx5_core_dev *dev)
>  {
>  	union devlink_param_value val;
>  	int err;
> @@ -204,6 +204,14 @@ static bool is_ib_enabled(struct mlx5_core_dev *dev)
>  	return err ? false : val.vbool;
>  }
> =20
> +static bool is_ib_enabled(struct mlx5_core_dev *dev)
> +{
> +	if (dev->priv.rdma_runtime_disabled)
> +		return false;
> +
> +	return mlx5_rdma_driverinit_enabled(dev);
> +}
> +

[Severity: Medium]
Does checking dev->priv.rdma_runtime_disabled unconditionally in
is_ib_enabled() prevent the RoCE LAG RDMA device from being created if
enable_rdma was runtime-disabled on the primary LAG function (dev0) before
bonding?

Although the commit message and documentation state that a RoCE LAG
activated later is not affected by the runtime value of its functions, RoCE
LAG creates its bonded RDMA auxiliary device using MLX5_INTERFACE_PROTOCOL_=
IB
on dev0 via mlx5_do_bond() -> mlx5_lag_rescan_dev_locked(ldev, dev0, true)
-> mlx5_rescan_drivers_locked(dev0) -> add_drivers(dev0).  When
dev0->priv.rdma_runtime_disabled is true, is_ib_enabled(dev0) returns false
and add_drivers(dev0) skips creating the RoCE LAG RDMA device, while
mlx5_do_bond() still calls mlx5_nic_vport_enable_roce() on the secondary
function's NIC vport so incoming RoCEv2 packets on the secondary port are
consumed by the NIC with no mlx5_ib driver bound:

drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c:mlx5_do_bond() {
    ...
			if (roce_lag) {
				struct mlx5_core_dev *dev;

				mlx5_lag_rescan_dev_locked(ldev, dev0, true);
				mlx5_ldev_for_each(i, 0, ldev) {
					if (i =3D=3D idx)
						continue;
					dev =3D mlx5_lag_fn(ldev, i)->dev;
					if (mlx5_get_roce_state(dev))
						mlx5_nic_vport_enable_roce(dev);
				}
			}
    ...
}

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c b/drivers/=
net/ethernet/mellanox/mlx5/core/devlink.c
> index 30a97e48dda7b..94bab50cf22c6 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/devlink.c
[ ... ]
> @@ -793,9 +796,72 @@ static int mlx5_devlink_enable_rdma_validate(struct =
devlink *devlink, u32 id,
>  	return 0;
>  }
[ ... ]
> +static int mlx5_devlink_enable_rdma_set(struct devlink *devlink, u32 id,
> +					struct devlink_param_gset_ctx *ctx,
> +					struct netlink_ext_ack *extack)
> +{
> +	struct mlx5_core_dev *dev =3D devlink_priv(devlink);
> +	bool disable =3D !ctx->val.vbool;
> +	int err;
> +
> +	if (!disable && !mlx5_rdma_driverinit_enabled(dev)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "RDMA is disabled in driverinit cmode, enable it there and reload=
");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (dev->priv.rdma_runtime_disabled =3D=3D disable)
> +		return 0;
> +	if (!mlx5_rdma_supported(dev)) {
> +		NL_SET_ERR_MSG_MOD(extack,
> +				   "RDMA can't be changed at runtime in switchdev or multiport mode"=
);
> +		return -EOPNOTSUPP;
> +	}

[Severity: Medium]
Does relying on !mlx5_rdma_supported(dev) fail to reject multiport master
devices?

is_mp_supported(dev) only checks mlx5_core_is_mp_slave(dev), and
is_ib_rep_supported(dev) returns false when mlx5_core_mp_enabled(dev) is
true, so mlx5_rdma_supported(dev) returns true on a multiport master
(mlx5_core_is_mp_master(dev)) and allows runtime cmode to unplug the shared
multiport master RDMA device.  In addition, when setting enable_rdma to
true while !mlx5_rdma_supported(dev), mlx5_devlink_enable_rdma_validate()
runs before mlx5_devlink_enable_rdma_set() and returns -EOPNOTSUPP without
setting extack.

> +	if (mlx5_lag_is_active(dev)) {
> +		NL_SET_ERR_MSG_MOD(extack, "RDMA can't be changed at runtime while LAG=
 is active");
> +		return -EBUSY;
> +	}
> +
> +	mlx5_devcom_comp_lock(dev->priv.hca_devcom_comp);

[Severity: Medium]
Can checking mlx5_rdma_supported(dev) and mlx5_lag_is_active(dev) before
acquiring dev->priv.hca_devcom_comp race with asynchronous LAG activation,
and does checking !mlx5_rdma_supported(dev) before mlx5_lag_is_active(dev)
return the wrong error on secondary LAG ports?

mlx5_do_bond_work() runs on ldev->wq without devl_lock and serializes LAG
state transitions and MLX5_PRIV_FLAGS_DISABLE_IB_ADEV updates with
hca_devcom_comp:

CPU0                                  CPU1 (ldev->wq)
mlx5_devlink_enable_rdma_set()
  mlx5_lag_is_active(dev0) -> false
                                      mlx5_do_bond_work()
                                        mlx5_devcom_comp_trylock(...)
                                        mlx5_do_bond()
                                          mlx5_activate_lag()
                                          mlx5_lag_rescan_dev_locked(dev0)
                                        mlx5_devcom_comp_unlock(...)
  mlx5_devcom_comp_lock(...)
  dev0->priv.rdma_runtime_disabled =3D true
  mlx5_rescan_drivers_locked(dev0)
    delete_drivers(dev0)              <-- unplugs active RoCE LAG RDMA dev

Also, while LAG is active, MLX5_PRIV_FLAGS_DISABLE_IB_ADEV is set on
non-primary LAG functions (and on all functions in Shared-FDB LAG), causing
mlx5_rdma_supported(dev) to return false.  Because !mlx5_rdma_supported(dev)
is checked before mlx5_lag_is_active(dev), changing enable_rdma at runtime
on a non-primary LAG port while LAG is active fails with -EOPNOTSUPP and the
switchdev/multiport extack message instead of -EBUSY.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796076486.gi=
t.metze@samba.org?part=3D2
