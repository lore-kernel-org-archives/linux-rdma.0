Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659258;
	b=I/x/R4w4WJhiMubw7smS+/3FJ80xhBww2jyN6/XLo89Fa3nWzDJoeaaynaLeXJ1C2Ijb
	 biyTNnp1u+xdiWgH5OXYzm4U6BGIdcmpXuO+4+6/3JIBH6JjA0zhkMv5jeYNbW5fIm3Rb
	 b8yqPvS6qDQNvt8q1SEOGByYH6Yk0TtcjcVCo3U50O4xSsrf+kMGsmfmtcfq8rICOYz5k
	 bdvmX+w9lpzpU4eDO8zxtGNUUalhBfNL69y0EUWl3AohyZUBr9tjT879ly6581dOaG1Ir
	 9SgUgIPBqhPsqfMJ/4FbERLusjbgzRZXCQNYb6MzvgYh90/TTeGEnDFdPHeCQW67Cfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RZLHz2+4eCLsqGxQUv48/KquEm8JbZryhf0qMDKHUow=;
	b=F09TbO9osx5YEq2zqVW7JBA3YgrOlOb3B5s24UhIiul/YinCk+CIRwXgOxXhVCnBI3be
	 wysp2Wzr+/ZMUKgX3FpttHuDi2j6tbpyEwWUxLxLaIU/Gn5z5YCkdeXDiYhbMbVuzPsH1
	 nuXFlDUHYuFoKLy4W/VE0SQI40yBfLR9s07PTb7ZxloNCmaEX1gOqUTLDhidzKTXfwpKc
	 fo7yJXsmQJNkqakb5B7vQ8IqVz364orJNhFwMGMWPpeQIba9yN81VUXjQNrpeHmGSgBoX
	 IshB5YO7g/cE45dTMVgsfH+TAPTlMWH0qRJTAUjxw4xD6aH4nGk1rZko3fhoUvgNmzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8Xlllya;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1B7606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 19:34:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8Xlllya
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBD4D1F000DA;
	Wed, 30 Dec 2026 19:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659257;
	bh=RZLHz2+4eCLsqGxQUv48/KquEm8JbZryhf0qMDKHUow=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=S8XlllyaFbLLBaHZ9xrjSq93+WMz391f7rOl7CyKj2cPZcjXrCghSPUCzhf0cbwnU
	 HL2c5F6DcVtWvGweqZhiPqflaAiLsjriQPyRCyI+sA8LHj2PQ977TPdwj0P38VKi8b
	 UKFKgNIRzJROUrwHQs4jgNFxuxVJxL4bxW+kPm5+UNLron5ZKr/pOMDKuysoKA99j2
	 tq2jPtbxmfA9gyBV6IqnuvqT7EBNNUPbIkp3e+A4sLfVZ1b/18OGpGXytgol4P0ZFF
	 aXhqIHRbOYBJB/q3n4wHzHSTgJCbRKEJc60z0GfCwlVh/Q9P5iODR1RuD+XPNXzcHH
	 JbdCLMAZq/11w==
Message-ID: <sashiko-outbox-293248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v4] RDMA/rxe: fix stack out-of-bounds read in
 rxe_mcast_add/del
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Lin" <1328216639@qq.com>, linux-rdma@vger.kernel.org
In-Reply-To: <tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com>
References: <tencent_506324AF2ED27894602EFFE1D8BE94C2C70A@qq.com>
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
Date: Wed, 30 Dec 2026 19:34:17 +0000

> rxe_mcast_add() and rxe_mcast_del() build a multicast address in a
> 6-byte stack buffer, ll_addr[ETH_ALEN], and pass it to dev_mc_add() or
> dev_mc_del().
>=20
> Those functions read ndev->addr_len bytes from the supplied buffer. When
> an rxe device is bound to a net_device whose hardware address is longer
> than ETH_ALEN (for example ip6tnl0, with addr_len =3D=3D 16), they read p=
ast
> the end of ll_addr. dev_mc_add() also copies the extra stack bytes into
> the device's multicast list, which is visible in /proc/net/dev_mcast.
>=20
> Size ll_addr to MAX_ADDR_LEN, the upper bound for addr_len, and
> zero-initialize it. This keeps the read within initialized memory without
> restricting which net_devices can be used with rxe.
>=20
> This issue was found via manual code inspection assisted by AI/LLM
> analysis and confirmed at runtime in an isolated x86-64 QEMU/KVM VM by
> attaching a multicast group on an rxe device bound to ip6tnl0 and
> observing the out-of-bounds bytes recorded in /proc/net/dev_mcast.
>=20
> Fixes: 8700e3e7c485 ("Soft RoCE driver")
> Cc: stable@vger.kernel.org
> Co-developed-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
> Signed-off-by: Haoxiang Lin <1328216639@qq.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_506324AF2ED=
27894602EFFE1D8BE94C2C70A@qq.com?part=3D1
