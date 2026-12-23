Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010875;
	b=vnf7XqO1jM/Tx5kR0ZBjJwMqhryZQ/X/ns5p7JHH9bDRjez7PCq6uy+r9rlPFKR1dAw6
	 WZaaBvfVl6s8u2S+YUlFEGfcBC/aTbaWT6nHzUfkQMQGdGAYw+fkxZEm6MEL74WJO4+rd
	 QSOEdiZNZzdcX9xFBHCousLpMzrAzbwFPe4FzmuQYFtsWbOnBOtj+/m8L5LSvTAd4P1f1
	 MB/MP5z+SmVmvKZwevHhlGbQAUlfialooJre3cYG0vChfcQaXS4faOneCh7+vgCI9DhmD
	 c3KVJ+O3vwYMAN2rknvTlYpiKoYxXEZcr9MokQjJ/94n2ei0+V8GvHHfAPHWm0b81tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010875;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1K3Dq3Y/0BqGCwT1mTGUhQ5/FtH/EQh/tXKcaY9oMHY=;
	b=wZ1bACZOsKHqo+zhzKXf/m2HUFVMQVKdv3EkHLjtA4QwMOHs1hAepcHBP9XJak8G5UKl
	 k+DUWYrIGlNGT663PucFc7cKrl/zP2K1rZEy3hgGn4UEkPRzf+MUaLKnfMgHbBsUWoP18
	 /g97uAWAstSrlKUnjexECIZ4+nNAcTYQ50eMqJSNs+2MWUhU+9VCsNKSKiipDU2+rubfC
	 2A0DInlojTtIGeIuY2g5AtcvQbvXQMsR95e7AVjeBuEsbI619rVDek4GM2XLZwMBtz1Eg
	 2IsKrY0fx19yZXYHcy/soAeiIV8p92ko5NMPVTvkhnrRkfuVRhb0WudjVjA5I/24VyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9TrUrj6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 761BF606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 07:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9TrUrj6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB81E1F000D9;
	Wed, 23 Dec 2026 07:27:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798010875;
	bh=1K3Dq3Y/0BqGCwT1mTGUhQ5/FtH/EQh/tXKcaY9oMHY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9TrUrj62wjHg4CochuD+xrh46CCibY7ct0X9pCqfGqOyBIrMu9Y/74wJQfcuQ3z9
	 KpekOasBcvwmv5wX6G31l2CA0mgW+JgfRi+ZIdPDDbyTgWnPSxX5TXv+2inDJQksGH
	 vUJZqPBu5GlVHU8G4+prR0xJhRUE9qQTwL7eGOwQQGaXnlYhSFW1uDHO3QZ4GrD2u0
	 GS/cxXvi/sjlUn0FxPsMpSncRAh4jpLW3I+0q3fPdaiYWc5ORSCapP00PQ0GwKo5Qs
	 aJkpslJEQdx5n7ogmsIx062cH7AEpXFGwulNfNMcIn3DPBKODX80DPWaiHddK4tZCF
	 WsSQOUXeDFGNA==
Message-ID: <sashiko-outbox-285726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] net/mlx5: SF, drain fw_reset before teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keqin Zhang" <2024302183046@whu.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <179792445089.243262.111644908968744070@whu.edu.cn>
References: <179792445089.243262.111644908968744070@whu.edu.cn>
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
Date: Wed, 23 Dec 2026 07:27:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5: use-after-free in mlx5_drain_fw_reset() on SF
  teardown
--

commit 8f98bc01261e700f1be544d2fd8bd625173ea4cb
Author: Keqin Zhang <2024302183046@whu.edu.cn>

net/mlx5: SF, drain fw_reset before teardown

This commit adds mlx5_drain_fw_reset() calls before mlx5_drain_health_wq()
in mlx5_sf_dev_remove() and mlx5_sf_dev_shutdown().

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c b/dr=
ivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> index 4391ef0bab5df..59bb04f62739f 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/driver.c

[ ... ]

> @@ -96,6 +97,7 @@ static void mlx5_sf_dev_remove(struct auxiliary_device =
*adev)
> =20
>  	devlink =3D priv_to_devlink(mdev);
>  	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);
>  	mlx5_drain_health_wq(mdev);
>  	if (mlx5_dev_is_lightweight(mdev))
>  		mlx5_uninit_one_light(mdev);
> @@ -112,6 +114,7 @@ static void mlx5_sf_dev_shutdown(struct auxiliary_dev=
ice *adev)
>  	struct mlx5_core_dev *mdev =3D sf_dev->mdev;
> =20
>  	set_bit(MLX5_BREAK_FW_WAIT, &mdev->intf_state);
> +	mlx5_drain_fw_reset(mdev);
>  	mlx5_drain_health_wq(mdev);
>  	mlx5_unload_one(mdev, false);
>  }

[Severity: Medium]
Can these mlx5_drain_fw_reset() calls trigger a use-after-free on
mdev->priv.fw_reset?

When a lightweight SF reloads via devlink, mlx5_devlink_reload_up() calls
mlx5_init_one_devl_locked() -> mlx5_fw_reset_init(), setting
dev->priv.fw_reset.  If a later step fails, the SF stays bound while
mlx5_fw_reset_cleanup() frees fw_reset without clearing the pointer.

On later removal or shutdown, mlx5_drain_fw_reset() dereferences that
dangling pointer, writing to fw_reset->reset_flags and calling
cancel_work_sync() on freed slab memory, which can corrupt the heap or
crash the kernel.

Clearing dev->priv.fw_reset to NULL when freeing it in
mlx5_fw_reset_init() and mlx5_fw_reset_cleanup() would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179792445089.243262=
.111644908968744070@whu.edu.cn?part=3D1
