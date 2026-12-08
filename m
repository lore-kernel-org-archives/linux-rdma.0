Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762321;
	b=TKN1gk5MLqW0fODxupz0+Q/BlS1EKZh1JguNXj6CfHfvb+vCSCMKrCmpDw4afAOy5bvK
	 GpZJysV9ODQ46u5TsR2X6dTxQ0pQOuVT0XrqYMntYSEReKX3ie0NHGE6PG7NUd24hYeCb
	 pEx5+CvUPe5iAMZTXkntorg5HioOyck+ZJLTq+4RKNccswTpFevq3uk19hB2SEMLjEZZl
	 n4vm6hzQ+ph2JpYrIMML2RWTrKDxl6soejCdqBAfCVqPnC5mZERbb/8aQkTMqfX7VHj5D
	 RdK1PiMlhPdQTonH3KtsrgcaqJ7fyBYqheP822tMEsA3q9Nt49s7bIOpoIkxwMwlJTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762321;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MLHmi86Y4TQzybH0JjVbt+0PBlpHGwBZm2Ln/d5GjlE=;
	b=WJONBE1LSUOngLHoj3BRgD/pRAKvqV4uj9/NqaYF3583XNBIrJWdycJe1PYgDJSvQSwD
	 KcUVA2RayYUD9+gEOKnJLgPAdZrJbAcEjkjCCyFu+ErrP8oNTW0nkcrgmy/Ul5iEXJrK3
	 /YwLDBgp8gjfLitrnrt4Ds/RSF/8h8FiyLRdELHXE6HMrP4JcJHpWYS7Iy+O8Pmap6FX0
	 DdFzAuP6WWaNmMWvBz8S/Lx8+bFD3FrTrVtLOASE6zxKKGjUBt2GK7BRCU2R+L2vp7TFD
	 fJ2dF56N8/PxgnWHqBfmtx8Gz+RGF5MIHYuur6Wg5rYRrH6OldEjEDUZgZbvE8+AqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtotLK19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0A3606A33C
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LtotLK19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 200FC1F00A11;
	Tue,  8 Dec 2026 20:38:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762321;
	bh=MLHmi86Y4TQzybH0JjVbt+0PBlpHGwBZm2Ln/d5GjlE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LtotLK19cd00uGql75C7IGVOqSAMAf9B8AC0Ts4F6AqApGHuRGdsqb2IMvffjg4BA
	 qmOKQEa1kL1Jq4XrNy8PCdUQZgIBG/QRrAf/3cZz1WiPzswmgyH0h5Uat7ObhvQGHD
	 6WAFAYYnQ8aGinDOqwqZI3+p5Jfg4eInvnbBMCb9yRjcZTLmfTogRkL6Itasq9shIX
	 RzUF3zmvgdW7c+y4SPaEnZRIb4tdV2xuTp1V2S3g+0lJCNykCJacf8Om4HD+YSg4St
	 u7z/o5XvoSGBP8+RHihXvlFNkw8CzSJtVPq9PDQg4dJPgEcBRJRijyuKkQof+w/1yf
	 05haX59aYSIwg==
Message-ID: <sashiko-outbox-257435@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 4/7] net/mlx5e: psp: Decapsulate RX PSP
 packets in HW
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-5-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
 <20261207203614.1309090-5-tariqt@nvidia.com>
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
Date: Tue, 08 Dec 2026 20:38:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/mlx5e: accel_psp_fs_rx_decap_ft_create() omits autogroup
  max_num_groups
--

commit 65e67a724e9187157695435b5a977ff27c0afe5b
Author: Cosmin Ratiu <cratiu@nvidia.com>

net/mlx5e: psp: Decapsulate RX PSP packets in HW

This commit adds a hardware RX decapsulation flow steering table for PSP
packets without header extensions and makes LRO mutually exclusive with
PSP when hardware decap is supported.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c b/dri=
vers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
> index 0999755b3d92c..01cbffc46550a 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/psp.c

[ ... ]

> +static
> +int accel_psp_fs_rx_decap_ft_create(struct mlx5e_psp_fs *fs,
> +				    struct mlx5e_psp_rx_decap_table *decap)
> +{
> +	struct mlx5_pkt_reformat_params reformat_params =3D {};
> +	struct mlx5_flow_table_attr ft_attr =3D {};
> +	struct mlx5_flow_destination dest =3D {};
> +	struct mlx5_core_dev *mdev =3D fs->mdev;
> +	struct mlx5_pkt_reformat *reformat;
> +	struct mlx5_flow_handle *rule;
> +	struct mlx5_flow_spec *spec;
> +	int i, err =3D 0;
> +
> +	spec =3D kvzalloc_obj(*spec);
> +	if (!spec)
> +		return -ENOMEM;
> +
> +	/* Create FT */
> +	ft_attr.max_fte =3D 1 + 2 * MLX5E_PSP_NUM_SUPPORTED_VERSIONS;
> +	ft_attr.level =3D MLX5E_ACCEL_FS_PSP_DECAP_FT_LEVEL;
> +	ft_attr.prio =3D MLX5E_NIC_PRIO;
> +	ft_attr.flags =3D MLX5_FLOW_TABLE_TUNNEL_EN_REFORMAT;
> +	ft_attr.autogroup.num_reserved_entries =3D 1;
> +	err =3D accel_psp_fs_create_ft(fs, &ft_attr, &decap->ft);

[Severity: Low]
Should ft_attr.autogroup.max_num_groups be set to 2 here?

Leaving it at 0 leaves ft->autogroup.required_groups at 0 in
mlx5_create_auto_grouped_flow_table(), so alloc_auto_flow_group() falls back
to group_size =3D 1.

As a result, each rule creates a separate 1-entry flow group with duplicate
match criteria instead of sharing two groups (decap and no-decap).  This
adds extra firmware commands and extra flow-group lookups on the RX path
(for example, two lookups instead of one for AES-GCM-256 decapped packets).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com?part=3D4
