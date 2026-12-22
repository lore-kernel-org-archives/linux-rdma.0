Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934135;
	b=ZW0DW2aifHVbznNinaiJK+Vkd5xQgSbjsXCSvfR1MjcBb9w0PmCls5K7R9MKA1dA1+oX
	 iNWRMNzqsAGcJZvzDOQrZXZ9wTW9IGsMBVTSWXnHvKg45CDGryITPEOUKP4VedKcnPOle
	 6O8UK/O7ugzkcgth5u0lDlGUJi1fnbaW/SKyqCAPj/bUD+Faw8DC1lkzmlJ8porBewTkQ
	 7n4A8InxrkjvlAy9foSw6xzhrjHVpOAziD3D6AS1FUDv3ocH/u1v7mwJg/088ShabMLZQ
	 RZJiT0UEShgHpEObOHYETO/AbdftwcjFvSzkaf0r6KZ05vB3CisOQ9ww1gY5fKEeWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934135;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TpZZnsC0s/mR6ANWAx1oMiz5GG2zNWDQPKv4E0X3dxg=;
	b=JNIwneyk8foWFNGqyDrN0hJb6kDgR4N1aIbY7lpElr2HSk3WHCDhYcB59I7WKkM4EtPZ
	 +vjSf54T5fyxN7y6bNXHSV645W3l/4AV6nz/4/xRsCPVbM/yUSCA30FOXfqQp7stxmhs8
	 F8p4yGtVFPaAY1R0LQYrMHjN1VY9ZJjSvBP8gZ1yxTSSUQgrFqgJmV5yKp4xqdauec0BV
	 bbDNaDeYjOThJ7GyrebW+e5SLSGhUd8k7+Pb0tH8hOIJP7ShTAouqPXkk33rfy0ZdUNFc
	 A3him3oQ8APegjqU8yucvbHx55jY2K41pOTUIRDJRk5FocFTlCUajRom8rPIe++QSzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8hfOKqp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B416D606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 10:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I8hfOKqp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9251F000D9;
	Tue, 22 Dec 2026 10:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934135;
	bh=TpZZnsC0s/mR6ANWAx1oMiz5GG2zNWDQPKv4E0X3dxg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=I8hfOKqpTuOJKjaoyNYdNi4BRXC+1JaI8TDjlksTLSp7n5VIeOYFgsE4HuGvqGwxN
	 z2NokPN7GOgMUedFiR2abmnQL+3V8w1xsfgOWCiNuKtclPu5gRTnNUnv3qn5PXlrEd
	 RHVq0ekAJ+C3L84mQkjNu2zae2MThtlXKhC5nxkk9KL+oPYrczc8uDTWWYss0nrZiF
	 qekGaMzHwSxiBWhsH+FEg+FlGcMHHry3yQOVfkkN4+vXk3HsDg7tyyoH+5pkuXpolh
	 L6jZGR0iOAXA9XBDSOmCVc/iu/GTKqnANaYZLo1An8hcbiNwYhtIg7yDcHBhdDV2Up
	 wf/uhdHYgr0SQ==
Message-ID: <sashiko-outbox-284115@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: SD, probe the primary's eth adev only
 once
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221100800.3192090-1-tariqt@nvidia.com>
References: <20261221100800.3192090-1-tariqt@nvidia.com>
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
Date: Tue, 22 Dec 2026 10:08:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5e: mlx5e_probe() skips resume when suspended SD
  primary has drvdata
--

commit a113856df4bdf5a91073b93ad9fa7323288d0e6d
Author: Shay Drory <shayd@nvidia.com>

net/mlx5: SD, probe the primary's eth adev only once

This commit skips calling _mlx5e_probe() in mlx5e_probe() when the
primary auxiliary device already has drvdata set, and clears drvdata in
_mlx5e_remove() and on _mlx5e_probe() failure.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/=
net/ethernet/mellanox/mlx5/core/en_main.c
> index 30f1eaba06a11..061e789c2ad61 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c

[ ... ]

> @@ -6992,9 +6993,11 @@ static int mlx5e_probe(struct auxiliary_device *ad=
ev,
> =20
>  	actual_adev =3D mlx5_sd_get_adev(mdev, adev, edev->idx);
>  	if (actual_adev) {
> -		err =3D _mlx5e_probe(actual_adev);
> -		if (err)
> -			goto sd_cleanup;
> +		if (!auxiliary_get_drvdata(actual_adev)) {
> +			err =3D _mlx5e_probe(actual_adev);
> +			if (err)
> +				goto sd_cleanup;
> +		}
>  		mlx5_sd_put_adev(actual_adev, adev);
>  	}
>  	return 0;

[Severity: Medium]
Can this leave a suspended SD netdev permanently detached?

_mlx5e_suspend() detaches the netdev and destroys mdev resources while
keeping drvdata set on the primary auxiliary device.  Consider a primary
suspend, secondary removal before it suspends (e.g. via PCI hot-remove),
primary resume, and secondary re-probe.

When the secondary re-probes, mlx5_sd_init() completes the SD group and
mlx5_sd_get_adev() returns the primary's actual_adev with drvdata still
non-NULL.  mlx5e_probe() then skips _mlx5e_probe() and returns 0,
leaving the netdev detached with destroyed mdev resources until reload.

Calling _mlx5e_resume(actual_adev) in the else branch would restore a
suspended netdev while staying a no-op for concurrent async probe, since
_mlx5e_resume() returns early when netif_device_present(netdev) is true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100800.3192=
090-1-tariqt@nvidia.com?part=3D1
