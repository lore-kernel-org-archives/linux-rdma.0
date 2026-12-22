Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945654;
	b=oo81cDTAkHiaZGHrpy2hrjbLrUe1YCKba2luSRlkd8C1WUnAvPy9gqFLh8TuvWO7wGrn
	 pjROulN8DcuDqMG+mLe4iVTWcqYw8X6jtPpF1SrG/6uEyybmhvPU56G1IfRKUS0/q2tOM
	 vc0w5XLtgBY7S3Va0cSXPBUIM1TVU6CrLQWi8/M/aCmWD5PL/NHZqtz7sAt8XImvtyNXt
	 26WNqM/yr/xk8sqDcmrPveDS0BdmBngAP2o+tbOx7zFI4//M4fXy7aCaABnFZ0kQSHQw7
	 Tt3nUOZEjO47NnEbVIpw2E5bjifii4dmby7USyCZipM2jmeNjtpLGvKlNkcMy+u0ILw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945654;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2/6vcobDt9QAC3Z6NQ1y6PpdFqfa7A4IKtGtuCcGBdk=;
	b=s8DBqP6VXprUtfjf8sN6iii3DdBSVdpvP1xDp1kV2lqNpIgZDjVs4PrBlORdnEjONh8n
	 5IYTrM4SnCvd9IX2YVw+Ww/dreatTr2K7YUGKW/5wWxz2vBuxNDjGHWWLAfBKVCn/x6tS
	 kjLu5VDY85VUfWTOEWvQWHmdZw45hO45elIAsbTgXcl0fx+11XgCPF7Fnbwechwc8Wrxa
	 AiQ3rGSs6LsGqzbX2JKNFRSMQr2w9f243LbYxmNIe1Ab/iLrDpVBtXtoJVqkQdHl7U0eZ
	 FNaH1giUoHkONuIQ+pi3UJRa1eU7xMSBlN3q4EBymkXaXSLcM5NgDO6amg0bOnPD8eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2WaDbEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20FF606A31A
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 13:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K2WaDbEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65A6C1F000DB;
	Tue, 22 Dec 2026 13:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797945654;
	bh=2/6vcobDt9QAC3Z6NQ1y6PpdFqfa7A4IKtGtuCcGBdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K2WaDbEGxI0WfE9zKtKVJY+BCtaof3ThOGaYxD+T4260KEwQ+PHerDWFrHOf7hATm
	 mW3nyw6xMcfeCCT8b3f61Q1hIjMtD/Nznq7qruHmW/UsQruo953kn+xGl1j+6h420Y
	 ajoVBVdRRHPi+/h5yrVL/muvxxAL0+TsCtHCdxyzqbs5tzF2P8BRk/ZfvDXPcvkJbK
	 5wb8xzvP6RuEYH9Kq+pA2E0boYXY5WO+2O2J3QaCM9cSgVVPN6xIydxFW5AmDPsxi9
	 ZeFNo/Fsn1FpxXrP59XNrx9uBrNfxQMs4toQVIPEJrKBOZe5MmNf9f4kmJTLA/dLat
	 VDX9PB5TGgd2Q==
Message-ID: <sashiko-outbox-284378@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx4_core: remove unneeded local variable
 err
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lorenz Barta" <lorenz.b.barta@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
References: <20261222131815.49288-1-lorenz.b.barta@gmail.com>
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
Date: Tue, 22 Dec 2026 13:20:54 +0000

> Remove the unnecessary local variable 'err' in
> mlx4_SET_MCAST_FLTR_wrapper() and mlx4_SET_VLAN_FLTR_wrapper() and
> return 0 directly, matching mlx4_DUMP_ETH_STATS_wrapper().
>=20
> Found by Coccinelle (returnvar.cocci).
>=20
> Signed-off-by: Lorenz Barta <lorenz.b.barta@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131815.4928=
8-1-lorenz.b.barta@gmail.com?part=3D1
