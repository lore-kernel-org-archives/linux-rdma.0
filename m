Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798876417;
	b=5bh6ilFROmt8ZXO3txHGumCfpP4aQNQ/NJxZiV5fh4Y2mP8N/aMVGymYOUsTMxwX8k6h
	 9heTshvWe+JIbAystjt08MhzyGpOXSE1P0O6MnXmfd23xsw+NpS4TpB9pzRlVkvk53y44
	 kfZw4dBRSy2dFq6E8NEa9x9CpTyicxzsHKZ8P6eibVL53P5o4xJyo0Xm8xcoc1DCYNlVL
	 s15fEDXa0B5QbOdXjiPJ6KxslraIgAfzJygwoCv9dhtQOeYATczuwwH5l22UXITzJ+INY
	 mzvpGuaqqbQmdP1PTXnVwWXEPraDkPkp45JkhmSIs9Cj72LfGM3SEV3bneK0LfTHMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798876417;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0L+X9JANF6x3I2ubuQKscGKJfLkoEEKZJfGJVgvh9GI=;
	b=J8CY07JdRnMtlMJ+rMmEv+gCBKIY2DSXzIDYBCisE9aq7pJl426KvP8Z3Al3ShvfvujY
	 r5ymNsVrGoBXIxAeVxO+mvfuCEc3e9WZPbtJnZnnZxsPOUPa241fcSu9vI1wNraXeAYer
	 MsCnqFz8vXjtt/X30zm3KIJIfDel5m2S1F3++Wp4ntT7OQbfkSBTQbqqcAwsj13ZTUwnc
	 1gCa0sMTJtqBcA4syffG0jOkgxzl5SS9kwGwuQCQK0+kejtF7lvHJ4dyc7ij+Go1+ZoLJ
	 vmDJFLgEu4qpjzFhnC/cxhH22YIFUjWQTdpEnx5qp65ZKG0yFUxBpblJCqygeSEctdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PusQq/sq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4A606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 07:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PusQq/sq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BACC1F000C4;
	Sat,  2 Jan 2027 07:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798876416;
	bh=0L+X9JANF6x3I2ubuQKscGKJfLkoEEKZJfGJVgvh9GI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PusQq/sq5CUc9152KLOIxrNwaRfaUaL2JBUcHI4KdsUku/leEHpDip7ur49fnpWnu
	 R8aVltgpG7/xVDuwtHIzM1khUa2i952AG4sTzH+ehu3GVlXhvn5Vbv4PDrafusi02K
	 qXuQ9swAZo1GMEvEPe/Tuw4b5kY+/ShXdya+rF3wKdy9B78mY9O6vHe9oxgNreTfbt
	 p41rR8nnbmhihUpS3Wa6bSTwXzRjbqMl6oa3tOTpGJIXv4L81xJK7+vpeRQdQIZ+gJ
	 ZxNE/0FO8qgJvyxWqGPOJdVoYDfmyIk6MEsqEClnfwD6hU3dEPlbZzJD1dg9tAc2q8
	 v5HbwWp5qrA2g==
Message-ID: <sashiko-outbox-295253@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: Zero mdev hardware resources on creation
 failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Li" <junlin_0118@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270102074502.3217324-1-junlin_0118@163.com>
References: <20270102074502.3217324-1-junlin_0118@163.com>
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
Date: Sat, 02 Jan 2027 07:53:36 +0000

> mlx5e_create_mdev_resources() frees res->bfregs and tears down the
> mkey, transport domain, and PD on failure, but leaves res->bfregs,
> res->num_bfregs, and the remaining fields of struct mlx5e_hw_objs
> populated.
>=20
> If mlx5e_create_mdev_resources() fails during _mlx5e_resume() (for
> example when mlx5e_create_tises() fails), the netdev remains detached
> with MLX5E_STATE_DESTROYING set. A subsequent _mlx5e_suspend() or
> _mlx5e_remove() then invokes mlx5e_destroy_mdev_resources(), which
> walks the freed res->bfregs array and calls kfree(res->bfregs) again,
> causing a use-after-free and double-free. In IPoIB, a stale non-zero
> res->pdn can also make mlx5_is_sub_interface() misclassify a later
> setup attempt.
>=20
> Clear *res with memset() on the error path, matching
> mlx5e_destroy_mdev_resources().
>=20
> Found by LLM-assisted static analysis.
> Compile-tested only on x86_64; not tested on real hardware.
>=20
> Fixes: 71fb4832d50b ("net/mlx5e: Use multiple TX doorbells")
> Signed-off-by: Junlin Li <junlin_0118@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102074502.3217=
324-1-junlin_0118@163.com?part=3D1
