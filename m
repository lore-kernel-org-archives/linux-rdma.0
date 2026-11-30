Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796060667;
	b=YAMQiPYomtUFjBhQFFsMbEtxNYNY/OlntT93jaFxAMhlnB3ue6n+mEABdFH7it32TNV6
	 DKo1ncuXFQHBOf55uDxTUi6+CZIYML+Xl4mhu0IOAdTOBz1xkYU1eMBuRS+LB/tCMiNEr
	 BUvWl/xec18nmiXS6tC0kR95j6nvrcKbSirsGZOz8YSRW2FxWN01SCB+9Rz93+S46FJPh
	 nBRzNiUU35aUA8evBLWCSTS/w3r6mjQXunNRtlpyc9mj3qEEwN8wM+qrc+p9U0K/gEGCf
	 gieQAfNolzNyLuX1blDisSZNlviSoZdxCJvZzM/epx1KzBCFcieubTY+YqRIV0WOiAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796060667;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=szjInqmiwDe4lNMnKXo/zIeQZUJyxq+5dn1Sg4tuaXo=;
	b=K5RVP08aIMePCX3pCcJVPmeCNOT0FazfGUwMeQZKA8dcc2Asq6kXeHTUvtiFgUrLKJsz
	 EBeAjtkMayfgxWjgBov85Di4WA/4XheUiiolDWLqILiE2Wcn5TCCE8TWkYGdhdGMdFhrF
	 ju8pv6T2SLtNots6q3LLnSKEZ1Pce8mGW1vke/xeUeO+Ul/2HIReQR7Sm3PuAko8FQg+b
	 4tp4zVZ99ybhQDk9SQB2kWTSi4k6nZrANOQzKv5mz15cjIlrfi5RW0qQgFrcwy4rjyoXt
	 yTJ9SHn/LanXOwySweDtDj9mJhUxOMp/DQJoHIvgvuzdlmE7gq+fDelipzcaiyEcsxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQK9Oblx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15D43606A31C
	for <linux-rdma@vger.kernel.org>; Mon, 30 Nov 2026 17:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BQK9Oblx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82EC31F00897;
	Mon, 30 Nov 2026 17:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060666;
	bh=szjInqmiwDe4lNMnKXo/zIeQZUJyxq+5dn1Sg4tuaXo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BQK9OblxoaZSsGyM4UjBo1BxevEidaXWi2OC1jzf7O1uVrKgyCxiiE9SSy8If1Ewh
	 OLhHE5Y2l0Tflvt+UAUCJ8KvqpCkTFIEnekPSF7q1kLvsz3R1BZTgBpNA94EWLajdY
	 YoZ8jvy91VLrFdnrtXi6/KL3ZAcU2DY1v1dQ6HhWdX59dNViX3dEeEhQEnyJxE+SoX
	 mtPzmTIAbyTbS/24yLWIPyonjZCOaW9e/naKqgfxf5W46wupKw6uP6Oy5yowNld5T3
	 ZObt2ytaoH+9FW3ok1lx9tPJ71VLfUIMAK31hlkQCIw1UklnPZ6gWAsDP40Ecw2sDS
	 3JdOshXjWVUFQ==
Message-ID: <sashiko-outbox-241712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH V3 rdma-next 04/21] net/mlx5: Catch too low max number
 of EQs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yishai Hadas" <yishaih@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261129174146.34295-5-yishaih@nvidia.com>
References: <20261129174146.34295-1-yishaih@nvidia.com>
 <20261129174146.34295-5-yishaih@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 17:44:26 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] net/mlx5: divide-by-zero in alloc_rmap() when get_num_eqs()
  returns 0
--

commit e8727098c000c47151229e65962383ae8dc418d2
Author: Dragos Tatulea <dtatulea@nvidia.com>

net/mlx5: Catch too low max number of EQs

This commit checks for a negative return value from get_num_eqs() in
mlx5_eq_table_create() and returns -EINVAL before setting
eq_table->max_comp_eqs.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eq.c b/drivers/net/e=
thernet/mellanox/mlx5/core/eq.c
> index d11ec263d53c9..b34670eb037cf 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/eq.c
> @@ -1195,9 +1195,13 @@ static int get_num_eqs(struct mlx5_core_dev *dev)
>  int mlx5_eq_table_create(struct mlx5_core_dev *dev)
>  {
>  	struct mlx5_eq_table *eq_table =3D dev->priv.eq_table;
> -	int err;
> +	int err, num_eqs;
> +
> +	num_eqs =3D get_num_eqs(dev);
> +	if (num_eqs < 0)
> +		return -EINVAL;
> =20
> -	eq_table->max_comp_eqs =3D get_num_eqs(dev);
> +	eq_table->max_comp_eqs =3D num_eqs;
>  	err =3D create_async_eqs(dev);
>  	if (err) {
>  		mlx5_core_err(dev, "Failed to create async EQs\n");

[Severity: High]
Can allowing num_eqs =3D=3D 0 here trigger a divide-by-zero in alloc_rmap()=
 on
non-SF devices?

When firmware on a PF or VF reports max_dev_eqs =3D=3D MLX5_MAX_ASYNC_EQS,
get_num_eqs() returns 0.  In alloc_rmap(), only SFs return early:

drivers/net/ethernet/mellanox/mlx5/core/eq.c:alloc_rmap() {
	if (mlx5_core_is_sf(mdev))
		return 0;

	eq_table->rmap =3D alloc_irq_cpu_rmap(eq_table->max_comp_eqs);
	...
}

For a PF or VF, alloc_irq_cpu_rmap(0) -> alloc_cpu_rmap(0, GFP_KERNEL)
then executes cpu % size with size =3D=3D 0.  Even when alloc_rmap() returns
early, leaving eq_table->max_comp_eqs =3D=3D 0 makes mlx5_comp_vectors_max()
return 0, which also causes divide-by-zero faults in consumers such as
mlx5_ib (ib_cq_pool_get() divides by ib_dev.num_comp_vectors) and
mlx5_vfio_pci (mlx5vf_create_cq() divides by mlx5_comp_vectors_max()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129174146.3429=
5-1-yishaih@nvidia.com?part=3D4
