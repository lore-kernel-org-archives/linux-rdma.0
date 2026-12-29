Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798514443;
	b=iLd8NT93MJRbhFs244o9DX/2+TvnUVz5Xqz4E44En/j8uIqgt0uFDIRm8Phw/TTUTdji
	 UL05MZR+t6Dn38LtcJJWPe5LoY7JXsF4c7IqXkzyhm6BPG35f+mVcB/lQBWJzif8IRlaB
	 jAgH5G/cYyLFlc4RBIOI0Z9wQgXdXF+utg4YgAYzVczzSA7m75zKf1Dzjw2E9PEX3sy4S
	 OC9yVNC8FlXgE8jE+KcLCKesRAvy+gQbraYC1cj/HwFLbYDV4Ca7YaNr7T/60zBdqUam/
	 Wc4hVu1lQIsUSO8hBSIMhEeifDeLkCEm3iiFDsorbNzQwa+/AWMlGvMiXcc7j8VFtbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798514443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=09TrmoEJmcEr+Tgv2qWWePITcjj7r+pt1v/1T3uZ88E=;
	b=jKBf9m1W3vKepI6qZ99xL8lcQ3tSHfcv1obZw6q9rQzJS+zMpjiDKWYAMjaFB7TaEyjx
	 1vjIA0lwCVnYjlOo7klCmgGEiyL+eUz9W59vgCrVYWvOm8Xt8EUl0Q83NQ5CJ6b5R1l9c
	 SibQ36cDRTn2Z9K2ZmV6aHF0781DcoIiviDOTWUWzQ9M5pD5KNEeuDIhzKtLPCMpqJLG9
	 EPJq+TJwGzj/i+FfX8KnOvfmg0H1PPYRAKpu3tsUXlnD+Iod8fFgOn4yUOUKCYrQM7wsK
	 fUFKm6A5Xg/OwkCRm8XBwMaEgCd9tgsWk7H5Cl4r6jSuqlt8mraSQ/4sTmJ+CgjPmrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGJ8N5Da;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B806F606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 03:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGJ8N5Da
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30A4B1F000D9;
	Tue, 29 Dec 2026 03:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798514443;
	bh=09TrmoEJmcEr+Tgv2qWWePITcjj7r+pt1v/1T3uZ88E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VGJ8N5DarJvWDsn+SESs1v5wushDRWaIqg0Lp/hbdOB7/RuwCd3GI9Ujp7lH9pvsz
	 6FNCErRQM+VzPdGISz/5C3C088jmX3zEd0eGEoYlzYG5vHjHzE0vMMjGuW5224kGYk
	 wiKTUs4KWfmL9yHJOh2/dl6IwPpYtd1eyxHDqcjPoYiwrM+tTWnvSuZM6KL68jrDWB
	 BdK5Qmg4dNiGP+pjBhgjqJUqbY4CjiLrfWGG6ue4duRAv+ybLB/zHyGnaCUVT3xT4p
	 0lv410SwA7n6xJS6s28fauPtqJIdhvtHLIi5xgto7go1WPQTiqSX2nUpSXkCMNk2Wl
	 OFDhbcVIasuCg==
Message-ID: <sashiko-outbox-291126@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/cma: Skip P_Key lookup for iWARP in
 cma_bind_loopback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peiyang He" <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <66EBE94BD218E0FF+20261229030706.1140577-1-peiyang_he@smail.nju.edu.cn>
References: <66EBE94BD218E0FF+20261229030706.1140577-1-peiyang_he@smail.nju.edu.cn>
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
Date: Tue, 29 Dec 2026 03:20:42 +0000

> Calling rdma_resolve_addr() with a loopback or ANY destination address
> such as 127.0.0.1, ::1, 0.0.0.0, or :: on an unbound rdma_cm_id invokes
> cma_resolve_loopback() and cma_bind_loopback(). From userspace, this is
> triggered by RDMA_USER_CM_CMD_RESOLVE_ADDR or RDMA_USER_CM_CMD_RESOLVE_IP.
> When cma_bind_loopback() selects an iWARP device, the call always fails
> with -EINVAL, preventing loopback address resolution from succeeding on
> iWARP devices.
>=20
> The failure occurs because cma_bind_loopback() *unconditionally* calls
> ib_get_cached_pkey(). Because iWARP has no P_Key concept, iWARP drivers
> including siw, cxgb4, qedr, erdma, and irdma leave port_attr.pkey_tbl_len
> set to 0 in iWARP mode. As a result, ib_cache_update() does not allocate
> port_data[port].cache.pkey and ib_get_cached_pkey() returns -EINVAL.
>=20
> Initialize pkey to 0 and skip ib_get_cached_pkey() for iWARP ports using
> !rdma_protocol_iwarp(), while still calling ib_addr_set_pkey() so any
> stale P_Key previously left in dev_addr is cleared, for example after a
> failed AF_IB bind before ucma_query_device_addr() reads it. This leaves
> IB and RoCE behavior unchanged.
>=20
> Fixes: 07ebafbaaa72 ("RDMA: iWARP Core Changes.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Peiyang He <peiyang_he@smail.nju.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/66EBE94BD218E0FF+20=
261229030706.1140577-1-peiyang_he@smail.nju.edu.cn?part=3D1
