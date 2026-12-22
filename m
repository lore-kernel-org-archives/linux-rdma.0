Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934735;
	b=3nlMWu2N+yAJYem4e5sBLX9/x7PEcM7xR377q8frqKfmtpqxzjAv385wTI5TH5xmosi+
	 OvHyRVjz0zvCbQ/Ujyk2eBAdNA6NHbE+VDYQLoBp2VCdi6E2AheP5OmY9rUBvCbzfo1G4
	 pCQZNKAfblmEw179p9kv31zUMXLoj9DprxXFX9tz5oJ8vqfH/vuvC2GhTkW+qf6gCdCnH
	 /l4xYoMBMJIe7SEvOfrOYgNlhrn/8GGCd7NZotVrcI0Gakdv/1phb0izViwh6uLFb2vO0
	 1f2moJOk/9gd+2OsS0tgsUfrHQpznnTwnedt0nzX686hSKXXbVWjtW3AepgzroW4ALw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934735;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xHWeRsALhZzCvFMrYONNpszg5SzBIgbeejuHRugfa1w=;
	b=VSeacImTjX415l/ibdry22SfbDhBSdR6wxLSjge6JpttF809CAwqbW8HdMark59OF1Sq
	 UKi6W8D38EzD2WdPsZYs5rGKA15qZoj44714D6Q5imAlcrP83QJ5h4RpVNlpDAcOEtAKv
	 RTQ1YopczjcdPKMacx2FSHPlhPLXT6qqfzgDkh4AoRM8GbiotEZeVtY5YKfWrMp+HWAyC
	 fIakV5mjPdytdobFw8vUUjH5xcXnQu0xySxPa6CGOdViv6lVeZ7g99H+HdQ19TdK6RdzF
	 xPMrMKb2Bv7ZVdTx4xSFwzqviKfGih6NKNVBiP0ar0IKq3a+4q1h4WN3BApb4nwI8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBnjAgDK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309C3606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 10:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBnjAgDK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05051F000D9;
	Tue, 22 Dec 2026 10:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934735;
	bh=xHWeRsALhZzCvFMrYONNpszg5SzBIgbeejuHRugfa1w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FBnjAgDKHQ/d9a322PwuCOK10eTyOJoRHQetCOFnqzSME24xuE6+sT/PzoFy4bxTG
	 LdzU3wKcV/eiibXEW4Iku/sk4DPgciOI8iDLEDeyPmi9IQNLHrQCBF3Htz2ArfnQ2I
	 dzNa/Q4PIhnkGAh4DYqICClb+gsRYW9SlS/lRAY41/EqSKYQMXHdRiOq7yUAW37QDN
	 cubbudsNH1gN7+/ZzEP1TBlc1i6PJHJOiZYLgtv4Fi3AuPS7uIQk1ca3D0dGfQn8Vq
	 6CGOURfujYVD14qdvPMLP9DGuqcQns5lBJdEX0S3sJP4jpvh8RkTCfBy+Fsm5aEYgH
	 mcQLGMekdK6cA==
Message-ID: <sashiko-outbox-284122@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: LAG, MPESW, use all devices as peers for
 non-SD devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221101817.3204094-1-tariqt@nvidia.com>
References: <20261221101817.3204094-1-tariqt@nvidia.com>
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
Date: Tue, 22 Dec 2026 10:18:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net/mlx5: unsynchronized ldev->mode read in
  mlx5_lag_need_filter_all()
--

commit 52f9b6ff2438798050cc274f2a06f5a924e1be68
Author: Shay Drory <shayd@nvidia.com>

net/mlx5: LAG, MPESW, use all devices as peers for non-SD devices

This commit adds mlx5_lag_need_filter_all() so mlx5_lag_get_filter() returns
MLX5_LAG_FILTER_ALL for all LAG members in MPESW mode, allowing non-SD
devices to see SD secondaries as peers.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c b/drivers/=
net/ethernet/mellanox/mlx5/core/lag/lag.c
> index 9330aab24c02c..642e76c38e816 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/lag/lag.c
> @@ -459,9 +459,20 @@ int mlx5_lag_get_dev_index_by_seq(struct mlx5_lag *l=
dev, int seq)
>  	return -ENOENT;
>  }
> =20
> +static bool mlx5_lag_need_filter_all(struct mlx5_lag *ldev,
> +				     struct lag_func *pf)
> +{
> +	if (pf->group_id)
> +		return true;
> +	if (ldev->mode =3D=3D MLX5_LAG_MODE_MPESW)
> +		return true;
> +	return false;
> +}

[Severity: Medium]
Can this unsynchronized read of ldev->mode race with mlx5_deactivate_lag()
and switch the peer filter mid-iteration?

mlx5_activate_lag() and mlx5_deactivate_lag() write ldev->mode under
ldev->lock without taking lag_lock.  Meanwhile, mlx5_lag_get_next_peer_mdev=
()
holds only lag_lock and re-evaluates mlx5_lag_get_filter() on every step of
mlx5_lag_for_each_peer_mdev().

CPU0                                CPU1
mlx5_lag_mpesw_disable()
  ...
  mlx5_deactivate_lag()
                                    mlx5_cmd_update_root_ft()
                                      mlx5_lag_for_each_peer_mdev()
                                        mlx5_lag_get_next_peer_mdev()
                                          mlx5_lag_get_filter()
                                            -> MLX5_LAG_FILTER_ALL
                                        (updates SD primary)
    ldev->mode =3D MLX5_LAG_MODE_NONE;
                                        mlx5_lag_get_next_peer_mdev()
                                          mlx5_lag_get_filter()
                                            -> MLX5_LAG_FILTER_PORTS
                                            <-- skips SD secondary
    ldev->mode_flags =3D 0;

On a mixed SD and non-SD setup with a standalone PF as LAG master,
mlx5_cmd_update_root_ft() runs without ldev->lock while eswitch FDB
steering is still live during teardown.  Switching to MLX5_LAG_FILTER_PORTS
mid-loop skips the SD secondary, leaving slave root FDB state inconsistent.

Similarly, mlx5_activate_lag() can expose MLX5_LAG_MODE_FLAG_SHARED_FDB
before mlx5_lag_get_filter() sees MLX5_LAG_MODE_MPESW.  Updating ldev->mode
and ldev->mode_flags under lag_lock and keeping the filter stable across
peer iteration would prevent mid-loop filter changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221101817.3204=
094-1-tariqt@nvidia.com?part=3D1
