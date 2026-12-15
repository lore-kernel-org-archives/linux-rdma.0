Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364480;
	b=Rsjjr0y5OBArQ9HmbKR7cLT2PYAyRst2nJ5+nik2JDKyuRX2EtDZBezNg4s1dY0VroIC
	 o11tqQNPAmRAI34hcC1Lz+PaARynhipGV5JMX4Oq85u+ol+j2p5v2wD9SwKASV7lBNOKY
	 TPFU2pJPMg2EwBDGij5+zO389IUdrotvN2477gk+vVjWU2DBZIbGITYNQlZtG9D6QjgI9
	 n7s/KxUhyYR9rzTxdgeM9Je87GnzeIyMQ45FvcrEr72YweV7118XzEXWUoKJItSdTPc+f
	 QfQ5LWCLHZEC6HVYLDH4j6wii6QqcZ9iIig5uYAgfamCdrUH/++ykOCf7qM3TBthQcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364480;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/B5DWhsVYGmu7H3KvTGAQh3TJfZlCGCUJqYvuw5HEWI=;
	b=D/u+lRZjaiSbWnXntXky8DwG79QXcbso1e8SYF+vy7l1A87joRosvo43+yxdT2h2RLuG
	 lC5eCTj8CfAWkptSLYiOO5FChhgT+1fJ9GUR1MGijHp92eslFdiDzPO59/Ru7LN5G8Fm+
	 okrGBp+rHpMzTYFmpRvSawZpoumtkw9i0Nal9HttXKp4/jT14NYGyxgDDnnD27AXaEpAb
	 GIoQrDarL6/JGzxoX6fREIpdamQNShXMqq1ULHYWTlegDdInH48tVgBqNoU9kS6DSR/L5
	 6v5ptY6Yln2dzlqeET3vtM/cY8C6++dRE9tPk/Y/fbujFGquMiOAJB5Ea+Ycm9CA1IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJPs9hsr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D15606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 19:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RJPs9hsr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BEE1F00936;
	Tue, 15 Dec 2026 19:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797364480;
	bh=/B5DWhsVYGmu7H3KvTGAQh3TJfZlCGCUJqYvuw5HEWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RJPs9hsriPgum3+iQc2SNbCjwKr5WeldqjpKIoB+tJgcy2Faak0+uSRTU4ah4MOx9
	 tvK4yUK2uHv4CITz7gaeb1TAJI18BxhP5/Y/lWeGFlIty08wA4CXmJT+jz+KSBdRcf
	 qkgCY+0SEGdv353+BXl4rRv/Xgyg4cAa6pl+kwvibVjdrbwDDrY7bLC1dIyUykLRGN
	 QyE5jNDygkgp3bf+Brnh4bOscnXSfLQzcznf5NevL9ZHZJR94nAGu1MibzAA4LU+9V
	 JJ/syZheJLgSSX+hRgDH+oHt8CDRjTfzHbmdVSzfc3XI/kh7ozAc8VVcYER+9Cfaec
	 rKnsMLMs36YOw==
Message-ID: <sashiko-outbox-271396@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/4] net/mlx5e: TC, match IPsec decrypted
 packets in postdecrypt_chain
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214195423.1399212-3-acassen@corp.free.fr>
References: <20261214195423.1399212-1-acassen@corp.free.fr>
 <20261214195423.1399212-3-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 19:54:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: mlx5e_add_offloaded_nic_rule() creates tc->t for
  postdecrypt
--

commit e1706e41ac676187542c6140b9a911ac8947a90b
Author: Alexandre Cassen <acassen@corp.free.fr>

net/mlx5e: TC, match IPsec decrypted packets in postdecrypt_chain

This commit offloads ingress TC filters matching the postdecrypt_chain
index into the dedicated postdecrypt flow steering chains instance,
while rejecting goto actions and connection tracking on that chain.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c b/drivers/ne=
t/ethernet/mellanox/mlx5/core/en_tc.c
> index 06aaf15a6f910..395702bb751f3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tc.c

[ ... ]

> @@ -1400,7 +1459,7 @@ mlx5e_add_offloaded_nic_rule(struct mlx5e_priv *pri=
v,
>  	mutex_unlock(&tc->t_lock);
> =20
>  	if (attr->chain || attr->prio)
> -		ft =3D mlx5_chains_get_table(nic_chains,
> +		ft =3D mlx5_chains_get_table(attr_chains,
>  					   attr->chain, attr->prio,
>  					   MLX5E_TC_FT_LEVEL);
>  	else

[Severity: Medium]
Should mlx5e_add_offloaded_nic_rule() skip creating tc->t when
MLX5_ATTR_FLAG_POSTDECRYPT is set?

Right above mutex_unlock(&tc->t_lock), this function unconditionally
creates the pre-decrypt root table tc->t in nic_chains even though
postdecrypt_chain rules only use tc->postdecrypt.chains, and
mlx5e_tc_del_nic_flow() keeps tc->t alive while any filter is in tc->ht.

Creating tc->t adds a miss_modify_hdr rule that writes a non-zero chain
mapping ID into reg_b and forwards to tc->miss_t.  Every plain non-IPsec
RX packet then traverses both tables and hits mlx5e_cqe_regb_chain(),
forcing a per-packet mapping_find() lookup and memcpy for chain 0.

Guarding the tc->t creation on !(attr->flags & MLX5_ATTR_FLAG_POSTDECRYPT)
would avoid this RX overhead and prevent a tc->t creation failure from
failing postdecrypt_chain rule offload.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214195423.1399=
212-1-acassen@corp.free.fr?part=3D2
