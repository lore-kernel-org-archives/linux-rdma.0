Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434325;
	b=qaTQZyWK81eLorrBAewB3fQ872rMvDUYkH8M8/tzR7vjN2a6C1a0neXwweMDe7ztINGx
	 Ep/98ZU/U24u7M/ZUl//UhRFI6Y7zBeVCQvBSCqgePQdYTuFx0urY1XW3MQbpTGSWZw8S
	 V75xR8Md3ymQ0NsagcYsmguKHyT1dF2hW9yYkZMMXqISHsOHi/S54+3uA2EEmldCghzX7
	 HSZwIH2A1LuKDnitjJx6v74gMkm1hD1u1/Mnql9QL0lbC6sS2LdrjTbsmZ9y29l5seSfX
	 1nsIh6QS5yPRH9mVW3A+cPyi/fSSnLBb6YGJs1WEI4kyFOW2g0EjEcC9MsfBSaQG/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ERHfHyZG1s60u8Bef6MnZl0HzwHGQR7dmvYeLhJlDcg=;
	b=Ft/5fxR9acYshXjlJ6Zk5zrOsOOKEl3xhtf9BRmaWb7V1d4HNc82PuduCZZnVlzR5q4l
	 NMvnyjzA9DeEo3Va/cw8TNH4ahdbZDEPCXNm2GMlOPYZ3s8XwK1wjEIKB4/CMB60L1wku
	 6fb7ZXrMncmuEWMmyFmXg0fowYCI3RxlMICayJAdkQB5xP2af/YacmySujT9YCJMEYKE7
	 DeuVj1YfNT0S03J25ioc1/i6boSqW9zGMAXS5dVsLPhXLcDEZZVwpQs/OR6Ppu2QmrTKn
	 nJtinltJPKVXYxZcM7WXBTgdDjcjArkxVvFy+xxt3GYG4iq15eCQ/0/joibkNot6T7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3Uz+VRB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13E28606A33C
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3Uz+VRB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95DC91F01569;
	Wed, 16 Dec 2026 15:18:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434324;
	bh=ERHfHyZG1s60u8Bef6MnZl0HzwHGQR7dmvYeLhJlDcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K3Uz+VRBOmBVs7Vx6QvTDTJ4U2Qj5bU3CEc/PJbf0V2i8HbiEli6m+7/z0DxAeOib
	 3QYdynoCbclRJZOhZHIRhSJsRoDx+nvHL+6+5ODfpqO2/l1hDKaC6lp57BRzb0ziu2
	 +zB0xtrTI66guiPHJohyDlyNVjI25FU+9Jm51J9AtnZcliGgzLrKBpW9+FDCxEtUys
	 NOGwzIOMO2OttSfGBGEs9bR+bIG3PLCdT+De42PAYx+Dpy9fmvrT1EV28Kobd71Jko
	 ELBhLHbm4iBohJwkUfNFRGo/jUGp7iqYEpQ1UultE1zZyGOWBCJUKUNDX0qqRJrJhe
	 ByyNIBmitu0xg==
Message-ID: <sashiko-outbox-273289@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net RESEND 2/3] net/mlx5e: IPoIB, compare real rx queues
 when creating a PKEY child
Reply-To: sashiko-reviews@lists.linux.dev
To: "Etienne AUJAMES" <eaujames@ddn.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
 <50727c88c992dd1879d2e421b6084977915d44eb.1797345886.git.eaujames@ddn.com>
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
Date: Wed, 16 Dec 2026 15:18:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/mlx5e: default netlink IPoIB PKEY child creation fails with
  -EINVAL
--

commit 6d18784581363ed4ee8dd8904b4152b6e6278607
Author: Etienne AUJAMES <eaujames@ddn.com>

net/mlx5e: IPoIB, compare real rx queues when creating a PKEY child

This commit changes mlx5i_pkey_dev_init() to check dev->real_num_rx_queues
instead of dev->num_rx_queues against parent_dev->real_num_rx_queues when
creating a PKEY child interface.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b=
/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> index 4a7ec23292cb7..f0a0ef732e9c5 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> @@ -172,10 +172,10 @@ static int mlx5i_pkey_dev_init(struct net_device *d=
ev)
>  		return -EINVAL;
>  	}
> =20
> -	if (dev->num_rx_queues < parent_dev->real_num_rx_queues) {
> +	if (dev->real_num_rx_queues < parent_dev->real_num_rx_queues) {
>  		mlx5_core_warn(priv->mdev,
>  			       "failed to create child device with rx queues [%d] less than p=
arent's [%d]\n",
> -			       dev->num_rx_queues,
> +			       dev->real_num_rx_queues,
>  			       parent_dev->real_num_rx_queues);
>  		mlx5i_parent_put(dev);
>  		return -EINVAL;

[Severity: High]
Does this break default netlink PKEY child creation (such as ip link add
type ipoib) with -EINVAL on devices that advertise ts_cqe_to_dest_cqn?

When a PKEY child is created via netlink with default queue counts,
ipoib_get_max_num_queues() sets both num_rx_queues and num_tx_queues to
min(num_possible_cpus(), 128).  The parent allocates 8 * nch TX queues in
mlx5_rdma_rn_get_params(), so its real_num_rx_queues reaches that full coun=
t.

For the child, mlx5e_calc_max_nch() deducts QoS and PTP TX queues without
checking mlx5e_profile_feature_cap() like mlx5e_get_max_num_txqs() does:

drivers/net/ethernet/mellanox/mlx5/core/en_main.c:mlx5e_calc_max_nch() {
	...
	tmp =3D netdev->num_tx_queues;
	if (mlx5_qos_is_supported(mdev))
		tmp -=3D mlx5e_qos_max_leaf_nodes(mdev);
	if (MLX5_CAP_GEN(mdev, ts_cqe_to_dest_cqn))
		tmp -=3D profile->max_tc;
	tmp =3D tmp / profile->max_tc;
	max_nch =3D min_t(unsigned int, max_nch, tmp);
	...
}

Because mlx5i_pkey_nic_profile enables neither QOS_HTB nor PTP_TX, those
deductions shrink the child's max_nch and dev->real_num_rx_queues below
parent_dev->real_num_rx_queues, causing this check to reject child creation
with -EINVAL.

Gating the QoS and PTP deductions in mlx5e_calc_max_nch() on
mlx5e_profile_feature_cap() would avoid the regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797345886.gi=
t.eaujames@ddn.com?part=3D2
