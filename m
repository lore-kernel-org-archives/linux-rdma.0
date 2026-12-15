Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364480;
	b=Cf0Hbe9HNvcYviYtU7dmV4CXfdvN2kBA6qaaCgP/y7ktCTynBv+LvdC6/OKn5yszYdCt
	 lCAqzciau3URn25tO2gxyY1kwOvs8NmMlRZmbBG578cb7h6ENvhvNSM3sHCu6T1zvVhAX
	 Crk1GJE3RHK/+pKM2/zE+wYnJ3FmcKfE/aR2E0vDDKOx3Z0pc7UMgxYM4t5LhWcy2HwcN
	 AJmtc41cvKi3NvIwCRho0cEOiqEeWlhZOcn7GmKBZ7J1ACKPs+5veVKvUE0cy5rBiDEcB
	 5QrIvW2yjkuFTPqKjyFG855KPIwfwzVKHu3xfrPxyvDE4UXeKtHHe5dBAQT3PSXhOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SE+jhCzY/LU8Q4NrkBdxFQQcI9EazqLTEiA0wssWdBc=;
	b=4ZWyQro0Ec1hi3gVZ5uRNPPL60+EXnL2eQG4sDHO97hoPEr5KbnfQgOrJUAfXVMysCCk
	 XiWIbRCWOzttagkZlPy2GqwnUFQB/nPOi/q6njcNmXDY3h0QndnFU2hxwPvfsH5IzPoB6
	 CggL/LOkI6Bxgk/FIBsoPwMlnVbDHsAtoepa7kdXibEpw8pVf98QAYhJBnA1wsrFsCMAn
	 n0uDW+0/vNt7VubN0YOh9mFu3TKQWZmkQx0o1CmZAK8EljdWz6nV0Ry/4Oql0Ba71w9wi
	 y3D0E9m+Pp+Xt2Z5dDLqVtqFzjhaQETlfN0mXtJh7UeSH37zgFKfjNRsh+L3xq5BFYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tta+vieP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4B71606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:54:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tta+vieP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6626C1F01564;
	Tue, 15 Dec 2026 19:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364479;
	bh=SE+jhCzY/LU8Q4NrkBdxFQQcI9EazqLTEiA0wssWdBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tta+viePqJiWBrJNdqrqZb+XcJ9I3aHwpwiPCNDNSqmeNYXV8waOk/B8slcCbphwh
	 dgEb+/dlCHS8BSvBgqWjlhjryP+4LPTv5hQnOn9m1ODSSRa6Dv/I3xbVcy1xILsIAb
	 y7f9xIIZ+iT9En6cYC/HlQYsJ5yk0EI95Vkz8S8GfhULSHCL6OMIyg8KbQ4gAA1De7
	 QrzYq9bxrS8ueonGdff9IozvTigbcKvFb7lz5x+LNi9DJVcq9X/yMBirU/hnz93SLQ
	 L266BN7wtpEbZp1O5iT56X4I1YiFLIvd0frcWxjNRBtl7kXMTgclUAbvVAz5QnuhbY
	 18XhkGMbiX/gQ==
Message-ID: <sashiko-outbox-271395@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 1/4] net/mlx5e: TC, add a chain for IPsec
 decrypted packets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214195423.1399212-2-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <20261214195423.1399212-2-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 19:54:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: eager postdecrypt FT exhausts 4M pool and adds
  idle RX hop
--

commit fc2097a7bdb490e6dca56a68fb5362e76e15cd44
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, add a chain for IPsec decrypted packets

This commit adds the postdecrypt_chain devlink driverinit parameter to
create a NIC-mode TC chain for IPsec decrypted packets and steers
decrypted RX traffic through it before TTC.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 707af8f014e87..06aaf15a6f910 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -168,6 +175,85 @@ struct mlx5_fs_chains *mlx5e_nic_chains(struct mlx5e=
_tc_table *tc)
>  	return tc->chains;
>  }
> =20

[ ... ]

> +static void mlx5e_tc_postdecrypt_init(struct mlx5e_priv *priv,
> +				      struct mlx5e_tc_table *tc)
> +{

[ ... ]

> +	chains =3D mlx5_chains_create(mdev, &attr);
> +	if (IS_ERR(chains))
> +		goto err;
> +
> +	t =3D mlx5_chains_get_table(chains, 0, 1, MLX5E_TC_FT_LEVEL);
> +	if (IS_ERR(t))
> +		goto err_table;
> +
> +	tc->postdecrypt.chains =3D chains;
> +	tc->postdecrypt.t =3D t;
> +	return;

[Severity: Medium]
Does eagerly calling mlx5_chains_get_table() during mlx5e_tc_nic_init()
exhaust the 4M-entry flow-table pool and demote the main NIC TC table?

With CONFIG_MLX5_TC_CT enabled, mlx5e_tc_nic_init() already takes three
of the four 4M-entry slots in FT_POOLS[0] (tc->post_act, ct_priv->ct,
and ct_priv->ct_nat).  Taking the last slot here when postdecrypt_chain
is non-zero demotes tc->t in mlx5e_add_offloaded_nic_rule() to 1M entries.

Permanently wiring tc->postdecrypt.t into ipsec_rx_decrypted_pkt_def_dest()
also sends every decrypted IPsec RX packet through an extra empty table
and miss rule before TTC when no postdecrypt filters exist.  Allocating
tc->postdecrypt.t lazily on first filter addition would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195423.1399=
212-1-acassen@corp.free.fr?part=3D1
