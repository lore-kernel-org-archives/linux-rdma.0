Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214717;
	b=h5MP4GdUCbTskY15h759VkyMugyMy8oJkl7wvfuUhSDBh4PVlzLXf9XoiOwbhnrbmAeN
	 anzmF4jIPtg/M/rJ0JBMgTyFor0pRDARcs6c1oLOgEdGM0Z1iDeFF/Vy938G8c7sOCIjr
	 OmCLBP4UWLsSYGU/qMBO2J0npUOuT1IIAuRjE0pGXm53iiqAu7xTV5cNDUXwGYmokEBAE
	 fQrzzZjnfw2KuyqiZM+Vlq+VarPIV+f+iwVTo2Z2SoOOLCdBSSbod/Juj88TrUHAN6qrG
	 PS5ntEYD0XKUofeZhTAygqj3Rf4oKnQwXdsvOVZNdiOQPXhWWhjaAlZe8xgZhP9m8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=zR7TfgWTMyBbOpvFQmhFz6QNKgTZRAZbZLKptviEdvA=;
	b=Q27pxIUK8fO9MGD/1D4NmSTAraNlPaQNW2WVHA57cK0/8j49DLn54Bc3u+AnxD1k7ldI
	 /Cuj5XEosNbfzGGVE/jhV+pkMidT8aaw4SkZ1UCrfpocyVAB4hYLhCHzdbDO5WicFYqLY
	 rU3p7Tc6YNUbT0e1FfujabXVpJL79FHzhSHUF73Ok9ht+FXNwX6xsYFxwNQxBzD4gWS3f
	 Jlex6q6jyDzlUmHAhq6WT3cYkRd1YYemI8V5MXSsggIbaWsyn4Kme7StALyfxWg0yLxf3
	 0TIyd3cBEMQGeCvBNt8xRwamSS/mC/QGnwLT+cBgD2vQcyiaFPzYLrrGacCS3yJ3sFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzMWK5ob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EF1606A322
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 12:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzMWK5ob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2E51F00919;
	Wed,  2 Dec 2026 12:31:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796214716;
	bh=zR7TfgWTMyBbOpvFQmhFz6QNKgTZRAZbZLKptviEdvA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzMWK5ob7JTAy8gm1ap3ruwyoN5XxFEPuuPQ44VAn23MSDC6GuUScRzq7L52bWCVs
	 gdD3F8gveA88fIRanMY+B+T+xFqRKTtelLA5xE9RaKokKzH/fVA7yG3ryKGCuNMuQH
	 WO2/GyDYzXnvqYTy97fR/r3j9f6srfCbPeKTrB3eDGVClM0fQaMQm3NLkVvyBSGAzM
	 YurWDYoZ63GbGmcp4tF2YMXF7g0oPOErASIQZ/SN475vGKrolsRrle4HwijcaSMsQb
	 NeJ9yMGcj2hlTGEaNZ4HKqBdBXDYZUNSmUe4/9t92wDKE1V3Y+BATeKPVTvR5kiGfI
	 SHRSd92oUN7yA==
Message-ID: <sashiko-outbox-245726@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V3] net/mlx5: Detach auxiliary devices on attach
 failure during load
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202122425.3433355-1-tariqt@nvidia.com>
References: <20261202122425.3433355-1-tariqt@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 12:31:55 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Dragos Tatulea <dtatulea@nvidia.com>
>=20
> The device attach phase fails in mlx5_load_one_devl_locked() when
> the first device fails to attach. The error path doesn't detach
> the remaining devices that successfully attached.
>=20
> Fix the above condition by properly calling detach on the error
> path.
>=20
> This issue was found during code inspection and was not reproduced.
>=20
> Fixes: a925b5e309c9 ("net/mlx5: Register mlx5 devices to auxiliary virtua=
l bus")
> Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
> Reviewed-by: Nimrod Oren <noren@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202122425.3433=
355-1-tariqt@nvidia.com?part=3D1
