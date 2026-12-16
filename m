Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434325;
	b=U/3gHN1htZ5MTGtPVfIgTV+NBESxSE89gh26zrlV/NHp28RC8Z2E7FISVzKrVGyVuj6/
	 HKUZt7mkzLpxEKLau+PZ/82uIxuR9a1qgzP7Znv/Q4RKoavc/cVzyyIuIvXSEH2eVw/LB
	 gKQv8+C56tKR/3d1iF1uTGJQ/Y1MlfRvmr44ZMWAIBhq+iYbAQUkp1eLmfpDJITnipIM4
	 VsA3u3vMezr1MIW6wwl4PujLpo06YJCcjAL8Dx0fVB/nHn9oSBNQXHIbb2V6jKU31R8il
	 KjrnmmzZf5H9DKto+SQhxjXaEw6y4k2DQkQLrdPF3dM+tPmWfmuWvwcPtfBVtXZ1r6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=clCs48wA6y+cAyRACerSPve3cOsMoQ3guIOVX5Z2rMc=;
	b=KOaHPZccXdpdAD5srctpiIVXq1XZ+TCG4tuMwd5PuBW01q23TCNaZt0Jo/0z7n7ppZgI
	 niNStteL5APbGt6e90diDD6L7X044ZfE4LrEht4vlRv5IRh8wHr6IbtmljoLhBle5bdYl
	 lHSlpZQIaY772DbUkQvfM6caN6Y1cPO6Os9niyzvuLQPlDaNzn/YJFpd7AnPKf9+4Uc9q
	 4Ep+lCkUWcLkH37PMjHxQFThZK1xh8RLRKps38pJw9KvrpuvJzplt+PJ81q+bPvfj7WtU
	 bdEi/Cl3Pm72tp1uPfgXQXWjvL2sdiqIdvXA58xy4c3wEbVTNBBnxsgtFPZm+JgrHcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9d+xItQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74CC2606A326
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 15:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C9d+xItQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB141F01562;
	Wed, 16 Dec 2026 15:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797434325;
	bh=clCs48wA6y+cAyRACerSPve3cOsMoQ3guIOVX5Z2rMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C9d+xItQ/8iMSVzZUNxqLaOM7wdWvDfGiqQf3Z1GsEl2QzRuSZLaKKzuJFnK3skZj
	 IKQpI1Wu+Sx/gq/4oemP79KfJsIMYVUZgwxywM+PUVq6IR1rwEIOhyHuiXJ3zFp5wl
	 ngL+bc8/Ia+f/ydEVZzAxeZi8vc/735JcbDeKMqTGW3/60sRSrtNlaiET1FVZidBHP
	 hwgJVNulxe3GN7gseY93lxCOjA9Y57lqxZFMu4gE981Y7yjtX7s7pdkjxUdkGq9o9r
	 muIPYvNSuhQbUHat0ovUcM+tsLq8262Mnt4ekbUBmn8Pe7bbMvh79GGgCeRdg+u/40
	 Kjh77OQCU3c+A==
Message-ID: <sashiko-outbox-273290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net RESEND 3/3] net/mlx5e: IPoIB, open PKEY child with
 max_nch channels
Reply-To: sashiko-reviews@lists.linux.dev
To: "Etienne AUJAMES" <eaujames@ddn.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
References: <cover.1797345886.git.eaujames@ddn.com>
 <45d661ce65c1e303b805668fbf2afe55a4b867c9.1797345886.git.eaujames@ddn.com>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net/mlx5e: unconditional max_nch channels per PKEY child in
  mlx5i_pkey_init()
- [Medium] net/mlx5e: RTNL PKEY child creation still fails above 128
  parent channels
--

commit ce267747d936fd50b773f5ae932700d556abef3e
Author: Etienne AUJAMES <eaujames@ddn.com>

net/mlx5e: IPoIB, open PKEY child with max_nch channels

This commit sets PKEY child interfaces to open priv->max_nch channels in
mlx5i_pkey_init() so that the child has at least as many channels as the
parent interface.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c b=
/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> index f0a0ef732e9c5..3adf66c3d3371 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/ipoib/ipoib_vlan.c
> @@ -307,6 +307,9 @@ static int mlx5i_pkey_init(struct mlx5_core_dev *mdev,
>  	/* Use dummy rqs */
>  	priv->channels.params.log_rq_mtu_frames =3D MLX5E_PARAMS_MINIMUM_LOG_RQ=
_SIZE;
> =20
> +	/* make sure: child num_channels >=3D parent num_channels */
> +	priv->channels.params.num_channels =3D priv->max_nch;

[Severity: Medium]
Does setting priv->channels.params.num_channels to priv->max_nch
unconditionally over-allocate channels on hosts with more than 128 CPUs
and MSI-X vectors when the parent stays at its default 128 channels?

Every extra child channel allocates 3 HW CQs, 2 HW SQs, an unused dummy
RQ with page_pool buffers, and a persistent completion EQ and MSI-X IRQ
via mlx5_comp_eqn_get().  It also doubles per-channel synchronize_net()
expedited RCU IPIs under rtnl_lock() on open, close, and heavy flushes.

Since mlx5i_set_channels() already rejects parent channel changes while
ipriv->num_sub_interfaces > 0, could the child be sized to
parent_dev->real_num_rx_queues instead?

[Severity: Medium]
Will default rtnetlink PKEY child creation still fail with -EINVAL when
the parent is raised above 128 channels?

When userspace creates a child with ip link add without specifying
IFLA_NUM_RX_QUEUES and IFLA_NUM_TX_QUEUES, ipoib_get_max_num_queues()
caps netdev->num_rx_queues and netdev->num_tx_queues at 128.

mlx5e_calc_max_nch() then clamps priv->max_nch to netdev->num_rx_queues,
so mlx5i_pkey_dev_init() still rejects the child because
dev->real_num_rx_queues is below parent_dev->real_num_rx_queues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797345886.gi=
t.eaujames@ddn.com?part=3D3
