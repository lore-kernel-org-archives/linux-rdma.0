Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846290;
	b=Egk98Nzrcrt/eSgNWGR4By+nn4VBBPKSfpQ7iOl4rRN9xCigSrM0oIerphgkMWp/VDEA
	 qMRXaD3QL2k618xUB6gnujreTIYYnYM3zkQWTPyZD67WiVVRSt5MCiQ19xgR1B9wd9gub
	 5GESjYOc6b6udLW7HMiStRaP/t4CmHqDE4q/eFj0kxvLR/8LCMY3qSz62uptAapn4wWS6
	 /q6+HpKF0Ih2J1s+QR0/+YsMowv1wHLWlkmJnTWCmG4b8zzXYLz9pbWzM6T0iGvJgrVDy
	 keC6qTT869vHVgbE5O8IZqpdl5a5XQ2wGtabGQ4pQ4AXG/I1H8DKsZRxsjers3cB3hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846290;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zsVJM+dRBGqqBBNVRqnmixJvllz7QwFVOBcocNv5YSY=;
	b=0ll4zlkQ36qziTSF1jysOfJaZyfP+1/j6Maci+Afe2DT03dgcUefsosC9nVY939vbq0o
	 7obAhm7zFHnDONH4ZRgeGkni+Uas1+GmPAbB3+eQHii7vPOln8xlj9b3X8H+mODALLykz
	 K75bSav1jvP+tKozw6jh0tPtEo7ZCsgSW71PJpiRLL8CMSGwWgvdJlGUqfeC96eF7IHjP
	 iml/nS/aw0mkQaNy+bHU2B2Biy4OWqEtJRYyeRoUZ61OBbUbgkDwxXRUiCIzirL9ZQBZg
	 /vZjCwMRk7hP/LZw12uziuEdO2Jl3JUqUoyLYFF/p2vjO28S+YFzLIvnwIlkvRzjzeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKLVC6+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9118606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 09:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZKLVC6+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E971F000D9;
	Mon, 21 Dec 2026 09:44:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797846290;
	bh=zsVJM+dRBGqqBBNVRqnmixJvllz7QwFVOBcocNv5YSY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZKLVC6+BV3z9PW9BmyqHfY8DPMaRd/dZCGc8l31dyBZM4p5jqwf6m8zr+r3ltvzh4
	 8Iu6NsCqhcFq3kJd3bVOfccAREswAXkqyZIo+aMMPOwUGh51VlOjFBgT9mCPvl8IeS
	 Ie6Ze5t5dFZgcsiMOs3G0+u8tb3dO0t4OpG9JZAvXgqr0ETOVGe+lKEwibRqhtZbV+
	 UFktTII3FsXLoGNUUaRTbfFSCpmZsuE3PlVlLVp5S1UTO8KRjaJXE3paCfIF4K87LD
	 udzY90AfIC1ogabc7etk6yHJit/37AuCGaaD9AKB6r9YKNcl0Y+YkfLtJWoFFVYQtZ
	 K24OCQ6PhRRmQ==
Message-ID: <sashiko-outbox-281361@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net V2] net/mlx5e: Fix shared buffer size underflow
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221093646.3176788-1-tariqt@nvidia.com>
References: <20261221093646.3176788-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 09:44:49 +0000

> From: Elliot Edmunds <eedmunds@nvidia.com>
>=20
> port_update_shared_buffer() computes shared_buffer_size as a u32.
> When the new headroom exceeds the current headroom plus both pools,
> it wraps, passes the "< 4" check, and the wrapped split is written
> to SBPR. mlnx_qos exits 0 with the pools reading 32709/32748 cells.
>=20
> Refuse such a request before SBPR and PBMC are written.
>=20
> A request that also changes the priority to buffer mapping may
> already have updated SBCM before this check. That is older than this
> fix, the existing spare buffer check behaves the same way, and it
> will be addressed separately.
>=20
> Fixes: a440030d8946 ("net/mlx5e: Update shared buffer along with device b=
uffer changes")
> Signed-off-by: Elliot Edmunds <eedmunds@nvidia.com>
> Reviewed-by: Maher Sanalla <msanalla@nvidia.com>
> Reviewed-by: Alex Lazar <alazar@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221093646.3176=
788-1-tariqt@nvidia.com?part=3D1
