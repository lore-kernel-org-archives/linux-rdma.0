Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364481;
	b=eUSsGe4fduL1hXe1Z9RD5fJ97HUl/9eztL1LV7JqpQwy88W9LhiPmnOSACXjl651265T
	 EryQK2s420SbfXYTFvGKLcwVOqTgfXv2gP6c47QgKh30DYFrJHkaW+UnBI0tW0yRgJzV+
	 BQN7wovNcxT9HFffQBs0YkvuncdusJYOfFpTH8ZOxJ4yzD3UtP3yzco1UJOmNtePIx9yx
	 9TpuwR432P8MKqiP6VvE1i46n28UXnxy66ZR6dv5BBKTaJJCXLCnpP9Vr6kn3wpWnwjq6
	 tGx+Tqvxe1M7bcrXxHQywjM6QvmGiLDfVeHFkCYSWXuZDg7asPDrZqGnLkwCSyO4t2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Yjk54kXObh3LGxOk/VOtqdrjpK1RrKm6mBjDzSyxcds=;
	b=MgH930xvxY+r+V1z1cUaAIYMz/QH2vQHF5GJlH2N0PRaqi5dBoilB8ukb7NxxhoX7rwd
	 aApD8RsF68fJ1lX1QUnY//s1R2IzOBAlpMEKUREV24dma7ZHEWeRjcg2+gEk+/ocyp0cn
	 xCr8sdWDQmfYnMdTdbqeckE6QZvri+EKx3mNdHEXzda6wQ7iWELmC9Ci2wZ4FLBuE1XZC
	 xtSHpc7V5o6FTEVi96g67FK8lkGHtzuNgaxXrKQ3Dg/dkZG4LwN3cTrLycrNJyBLnmDiO
	 qB383dcX0Em3qH+eIJ/kDJJ4G2QL1n3xKnJjak7ro3DFxIc175CoNRHlrRGGFrU4YvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuNXD5Jk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A50CE606A32F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:54:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuNXD5Jk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D8C31F01564;
	Tue, 15 Dec 2026 19:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364481;
	bh=Yjk54kXObh3LGxOk/VOtqdrjpK1RrKm6mBjDzSyxcds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VuNXD5Jk2w8EiVQ1TKdj6C5pEQevKDLhcCENGL2Q0cirX2tduS2Nd+rWcDri8jcGl
	 KuJc77VBRHIZcHOblcxAWbMSSH9ScCt9HQv4ViEOptEuY6CErkla8IHZHHhV5ocFlM
	 hVBV0NLmbfdoFsmJ5twVJ21mcBlxKkCHLOEqWwQVF3T2tAnYhk/EF6t1RjwVA9W7wn
	 EC4gv8vMpNiiT4sCvCF7M1sLTEwIdmMdVmq5PJuvbTEFoQyDFfVIV0aT8k73it0AP3
	 i7ydP/pdWIDr7YzgYZwPvxJTM88Sw/x5YQzNir10ZTuJEu/zktB4VBA3YFPK6wcUWX
	 qL1m1RBbxRcjg==
Message-ID: <sashiko-outbox-271398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/4] net/mlx5e: TC, allow postdecrypt_chain
 with IPsec packet offload
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214195423.1399212-5-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <20261214195423.1399212-5-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 19:54:41 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/mlx5e: leak of esw->mode_user_count on suspend in
  _mlx5e_tc_del_flow()
- [Medium] net/mlx5e: spurious IPsec -EINVAL from esw->mode_lock trylock
  contention
--

commit 20e04d92afb59f9acffddc6d2676c299d0e2c5e5
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, allow postdecrypt_chain with IPsec packet offload

This commit splits the offload_block counters by offload class so that TC
filters in postdecrypt_chain can coexist with IPsec packet offload SAs and
policies.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index ea808987e0971..2683f6bc02151 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -5041,7 +5056,7 @@ int mlx5e_configure_flower(struct net_device *dev, =
struct mlx5e_priv *priv,
>  	if (!mlx5_esw_hold(priv->mdev))
>  		return -EBUSY;
> =20
> -	err =3D mlx5e_tc_block_accel_offload(dev, priv);
> +	err =3D mlx5e_tc_block_accel_offload(dev, priv, f);
>  	if (err)
>  		goto esw_release;

[Severity: Medium]
Can concurrent postdecrypt_chain TC filter installation and IPsec packet
offload creation spuriously fail due to esw->mode_lock trylock contention?

mlx5e_configure_flower() holds esw->mode_lock for reading across the blocki=
ng
firmware commands in mlx5e_tc_add_flow().  When the first IPsec packet offl=
oad
SA or policy is added concurrently, rx_get() or tx_get() calls
mlx5_eswitch_block_mode(mdev, true) -> mlx5_esw_try_lock(), which uses
down_write_trylock(&esw->mode_lock) and immediately returns -EINVAL:

CPU0                              CPU1
mlx5e_configure_flower()          mlx5e_accel_ipsec_fs_add_rule()
  mlx5_esw_hold()                   __mlx5e_accel_block_tc_offload()
    down_read_trylock(&mode_lock)   rx_get() / tx_get()
  mlx5e_tc_block_accel_offload()      mlx5_eswitch_block_mode(mdev, true)
  mlx5e_tc_add_flow()                   mlx5_esw_try_lock(esw)
                                          down_write_trylock(&mode_lock)
                                          <-- returns -EINVAL

Even though esw->user_count is 0 and both offloads are meant to coexist, the
IPsec SA or policy creation fails spuriously.  In the reverse order, a
concurrent mlx5e_configure_flower() fails mlx5_esw_hold() with -EBUSY while
mlx5_eswitch_block_mode() holds the write lock.

[ ... ]

> @@ -5133,7 +5148,7 @@ int mlx5e_delete_flower(struct net_device *dev, str=
uct mlx5e_priv *priv,
>  	trace_mlx5e_delete_flower(f);
>  	mlx5e_flow_put(priv, flow);
> =20
> -	mlx5e_tc_unblock_accel_offload(dev, priv);
> +	mlx5e_tc_unblock_accel_offload(dev, priv, f);
>  	mlx5_esw_put(priv->mdev, is_postdecrypt_chain_filter(priv, f));
>  	return 0;

[Severity: Medium]
Does PCI suspend leak esw->mode_user_count when a postdecrypt_chain filter =
is
offloaded?

During suspend, mlx5e_detach_netdev() -> mlx5e_tc_nic_cleanup() destroys
remaining flows via _mlx5e_tc_del_flow() without calling mlx5_esw_put().  On
resume, esw_create_legacy_table() and esw_offloads_steering_init() reset
esw->user_count to 0, but neither resets esw->mode_user_count.

Because tc->ht is recreated empty on resume, deleting the surviving TC filt=
er
later hits the missing-cookie error path in mlx5e_delete_flower() and skips
mlx5_esw_put().  The leaked esw->mode_user_count then permanently causes
mlx5_devlink_eswitch_mode_set() to fail with -EBUSY until driver unload or
reboot.  Resetting esw->mode_user_count alongside esw->user_count (or calli=
ng
mlx5_esw_put() in _mlx5e_tc_del_flow()) would avoid the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195423.1399=
212-1-acassen@corp.free.fr?part=3D4
