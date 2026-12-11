Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796974376;
	b=fLaYjmLH6b36WLIzWPP8UgxgrYU9VxFYMrUg67DmN7s5pQVPruorPfFUvovkz8G8jgKv
	 Is341jIMvBrri24Mv85Qf93+5vpGSn1YRIP3VtWXDZ8MmIeopLKGR37KHlQl0SJ2iVboQ
	 sKpPShFDU1+GyHrIijit8eUtf3eqMW8sKUEbX9uimRffDyG1DT5aApvwUk4dBjJvohqgl
	 GJqaxkX/K4WNz3N7pnfLHr4XvCl/wQWcIzY2F1Ah47fUV5bQMpmDiw31yq1khOKLiPaNa
	 0Jqjj0j6yjyOZfoEtFwEFepPjM7/FRJu/w01SMSumU0frumZEIEwbuyX9nfgfxErQvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796974376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aaGFLeMPiylniarWnFDD6NIBqZ2+nxRJuFlnkhzID/w=;
	b=pOV/oIb/ec3/x76UTWt2CNSR6s46SgPoLSC9I23SP/b77l2g6Sp7BZ9UHaT5MtM9Q4vZ
	 0Ae75/v0Ow22SuRNvvdYbSjf2AEJ2xhFQOfEpmY/PmsgtjuL21GjQCxhCPijnm823lPHC
	 dsZDrc+CYptaVZjhF6aDmcEVIJRhNS8RitW/xD1VlCU5NVYCjD83Sw7doU4UxmcnHMKNs
	 MXhSfZYLzJt+wqpBIE21NJPtxsaBNQy7efXURPyWy47kUcxOs4/RVyTy0g5YHysXjrgoN
	 ObNyl78UFthVfdYuwbATN0q1m9nJWzNm/bs4aYoQyi0jMXG77AGiXbXHPg3ocxyommA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKRTTOKc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C36606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 07:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dKRTTOKc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB26F1F0092B;
	Fri, 11 Dec 2026 07:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796974376;
	bh=aaGFLeMPiylniarWnFDD6NIBqZ2+nxRJuFlnkhzID/w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dKRTTOKc+f89KNc8gLvFLR4/s0O33f5xMPlquH0s0re772tARfaYQZWIx5jfRpWkN
	 JflOp8fMyds/xf4kxh2bb97KjF+a/oq8utHd1beJRAEpviEVUB0Z/GyzesK6RYBkHN
	 Dbw21pRvaSEKmZXTTTkzw1YfiiUv/a1JAJ/5OFSDfkEF9iHqHkjlOXhyn+qkYSK+ZN
	 /ox1GUJbhKkMx4nksIxdvnXHByPseJagi5R07PgyyEyxfxADGk320Rqd1REj4ekE9I
	 94K/8DeIfo38dToIYMODDprqZdq3ocgIpRy8HeZgsKeaULN5DJNk9fnTZ84BziuMpO
	 1ElLPpRPNM9MQ==
Message-ID: <sashiko-outbox-262790@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/mlx5e: TC, reject tunnel keys without a
 tunnel device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211071934.1730398-1-acassen@corp.free.fr>
References: <20261211071934.1730398-1-acassen@corp.free.fr>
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
Date: Fri, 11 Dec 2026 07:32:55 +0000

> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
>=20
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
>=20
> Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
> keys for tunnels") stopped parsing these keys on other devices. Reject
> them there, for NIC and eswitch flows. Both checks take the tunnel keys
> from one mask and can't go out of sync.
>=20
> Triggered during code development while preparing a generalized version of
> earlier GTP-U work [1]. Reproduced on ConnectX-7 with firmware 28.48.1000
> without kernel changes in NIC mode and on the uplink representor in
> switchdev mode. With this patch the rule is refused in both modes and rul=
es
> on VXLAN and gretap devices stay offloaded. Not tested against kernel
> selftests because none offloads tunnel keys on a physical port.
>=20
> Fixes: 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector =
keys for tunnels")
> Link: https://github.com/acassen/research/tree/main/UPF-flow-steering [1]
> Reviewed-by: Mark Bloch <mbloch@nvidia.com>
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211071934.1730=
398-1-acassen@corp.free.fr?part=3D1
