Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587629;
	b=DVJLcJ2brOTiyZiiRnKtpK5qIddZ5UPX/vQuCWvxsjVabjxBXmmw1bC20RxUksGmQ0NT
	 F0szN74A7+VPYdoy/hekUJ8Z35gecT6/140C9p6G4RNSOjsv+mr1LpR/e2A4yOaQu2JlU
	 FLOAdsaewzT/GdA3/c22KhoD5aFCAIPtZwge8ILJ/AYJ6zY6RDBSN9E/CeDcEslF9A7mo
	 z5jRbC4PBhXPFvDWkPc3/xz7c0JtyKvfhxgzj/gBfGMhmPyxtqypNZ5onzcQqvxyqIjpf
	 me5H+Igp99LIDBlwJO75+aCTx9h0d/HairmmFtfY/lH2Xk20LlanmKNKo7QBaN9WRPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587629;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HeyRUJ+/7f7c+0DJ32d8yeeosUN++132Ny2CI/WFKWM=;
	b=v+XhIN6USeA4owdDfOJu4C5X3xcSkUb9H1Ag5Ob3/tlITZ2NxsavzP6cntI2kawIqf13
	 +vlNT90V+RBdTrjJdRBHvNLzzHqvOW0cK10y7i5dG/Ahvf3R2WCNYorure85RRTuhBM9j
	 8qMdsrFwGN+Xrtjd5++wgoecjiDE71AssTLMCUNiYD1a5P+DThBG510KUZGONSNrJx1AU
	 JMgjPx1I8xg16HgB2R9Dz06SYq9kkfr0NMkM+wR9BjDk35mb/sn2g11Bue7YPyHJ6gA+r
	 qhdVaKfEuixLXSHFeZoQXLjZiTsSMuqqyP/tBDS4ZXLmPBsljrnAHUZvtTsAWHYMt6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktz83LtE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AE2C606A32D
	for <linux-rdma@vger.kernel.org>; Fri, 18 Dec 2026 09:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ktz83LtE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25B291F000DA;
	Fri, 18 Dec 2026 09:53:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797587629;
	bh=HeyRUJ+/7f7c+0DJ32d8yeeosUN++132Ny2CI/WFKWM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ktz83LtEEi4X9g6BESfTr2bA5a5bHp5PoKtODucNQ0gpke30FPl9dA9w/GGHV7zCy
	 95hlLACP/mpCWNbXC1/gMUYy0werpAbfJ4feAa0ylqfS/iA8NAFVXPpapyvpMxIrnd
	 yah9XGHChHkctTcZilK61MsP33t1eCGY3bLgqMfjLDSTbSlD8Opn4Rdc2zv9SNMCoh
	 u1PJR/idFdBNhIAzW6d0JRdK0sdLBftIUC+g9/Gu0AAlN+i8mS03GejP4ZPVGDGvFl
	 OrjXBUX/KcMMUOCNyjj6PKjIYOWshqXJxB9Xr/GESZuNuDsu4lKbD0q02MubD5tXdf
	 MOr2OeFqEjukA==
Message-ID: <sashiko-outbox-277242@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
References: <20261218094821.965419-1-bjorn@kernel.org>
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
Date: Fri, 18 Dec 2026 09:53:48 +0000

> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=3Dy on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
>=20
> Sashiko, an AI code review agent, found this while reviewing a similar
> AF_XDP fix. The AF_XDP selftests have no XDP_TX case, so netdev CI
> does not hit it.
>=20
> Look up the page only on the page_pool path, its only user.
>=20
> Fixes: bfc63c979690 ("net/mlx5e: Remove redundant page argument in mlx5e_=
xmit_xdp_buff()")
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218094821.9654=
19-1-bjorn@kernel.org?part=3D1
