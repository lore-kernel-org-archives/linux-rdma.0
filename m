Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848136;
	b=HCh5myn/XMZmI8+FbVa8vY1YmY2mkNU0K+L5ZmYYoE+4xI3BUUh7ium2XL/dO1MksGa8
	 ExzaV1nM+6A7lDqLKK0E4GH7ZFj9lsboJzP8Den6RzW8OhYik383vVqKjFQ17O5tgU7DI
	 IOu+Immy2kMcp/22Gm7r7Ic3aFiE1EurDjh9vyBV9y+viUk7dlvgpjJQMJ0lD2mnm2KDx
	 J6zuHPnz/F196y8lbZG2u67m1sa2EEXuV7wF2hT3wqA1qWPWWfwAWUg2Fe/xArxPkwb4i
	 0vG8SLIwxvK+uZSAZOhR2oZ2X7t9qx+NSFw8/9ZSrO/JgcnPeigsdlvUgiYq4rSPRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Lvx+QtsEErNZazBl2Gf7yQzKalY7gzRllF8/Y5zkh58=;
	b=clNFpWi68v36KUYfCU9xFfqGTxYxCQq83rcvBY5YpwrUbFlG/QB1hcIUw+Ey83doUbbD
	 Da/77+H9NyOLLYHefU+D1DtzWKB5DBTCazYWdVSUgG1029esVBnPSavu0yO6nXqhNOwuK
	 WjOW6DYM+xeNTRlRLj6Ue3kdvU+F6QLhCTMp2cEfqxE9qKiIq7ajbQzxHrBhmx6jlZO+U
	 BjD2U+HjATcwCzrhOFoso1AbVE2iv43Zu4ZZo+vMr26nHdSP/B+/hQvE8GgBj4yZhHxgs
	 kZhVk7CCPsN/JGkYIvNkhLuj6pqfLfJ9+30+6J7RxPwetUtCI7fg1Cx4KIZnv7E+93g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxiFtdXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2483A606A336
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 10:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxiFtdXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EFF81F000D9;
	Mon, 21 Dec 2026 10:15:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848135;
	bh=Lvx+QtsEErNZazBl2Gf7yQzKalY7gzRllF8/Y5zkh58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XxiFtdXuo0rSX75YDLpJMjDbFSbh6YRt5HPV9KOyCf5sauH9lH8+dxk3iokpxDPgJ
	 QTi0/PC4xIyd3RDnyFtml+kKwECiO31QoGMH53v7kAeg9Jxc7Gk0gAsOfabS2YoA7c
	 JISwWCVEZ7ga3cHgg+s4i/ZYW565IY1ihNmrno5iYdNRgK7+VZUbmCCyOA5WYn06jm
	 PpKiGDpHz9+Cc3C7K+5pK4Rz1SCASW3ROqrun4C7ZIrXxFh24rpyw/04sPuMBUKRYR
	 IhPmuIz1wkSInu0fCrHWPDuT4S7bshWWO3VvCy7g801CnnGdU/t3qoFJSw9Y2wZYp4
	 jUxZGznCxA7VQ==
Message-ID: <sashiko-outbox-281440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: XSK, Set the pool RXQ info when the RQ
 is activated
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221100252.3190641-1-tariqt@nvidia.com>
References: <20261221100252.3190641-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 10:15:35 +0000

> The XSK RQ points the buffers of its pool to its xdp_rxq_info when it
> is created. On a channels switch, the new channels are created while
> the old ones still run, so the pool is pointed to the new RQ while the
> old RQ still receives on it. If the switch then fails, the new
> channels are closed and freed, and the old RQ goes on receiving into
> buffers whose rxq points to freed memory.
>=20
> Point the pool to the RQ when the RQ is activated instead. A new RQ is
> activated only after the old one stopped receiving, and is never
> activated if the switch fails.
>=20
> Found by an AI-assisted code review (Claude) of commit ff1ee9cc8993
> ("net/mlx5e: Fix XSK pool corruption when switching channels").
>=20
> The use-after-free was reproduced on ConnectX-7 by making a channels
> switch fail in a test build, with an AF_XDP socket receiving traffic,
> and this patch was verified to fix it.
>=20
> Fixes: 39d6443c8daf ("mlx5, xsk: Migrate to new MEM_TYPE_XSK_BUFF_POOL")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221100252.3190=
641-1-tariqt@nvidia.com?part=3D1
