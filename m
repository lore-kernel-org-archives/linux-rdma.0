Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832200;
	b=KBwnlVsN8zYxNVZZUdco2nVFP6tfYBTewpy+Qqj/ugOQgMVmcO4+39D2VNt+NZTWdeFc
	 BrqBbqy1VrWhuOsQ9tt7hF4KFAoIn0+Ynq4CYDv7b4H0lgA/A6B4FBu80IxU4xafKCKNL
	 bLHGNz7whMPmGayJndU9SM1jfrQrH/3KfuKxchOSD60DTzrhYZ0uUEQl2puUuNDaCPDkL
	 /A7l3/6TO9z7bo0ORFEtiSja4cTgWnOhflCF77eEHnWkacH61Lsw9s0nx2+i6CtqC7v62
	 +nYnkphg4cbTr3KpcF1/55kY8R8hRzU/szdpkoZWKoHogXynUjGBGYqsI6+WLrXoMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832200;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VgxF4LJ5dM4XAZtQMPLzonAWCQtRGrM0PvCNS+ZQokE=;
	b=0LN0OMtDz91rGZ3u8NGM+E7ZT0vqptfW/QeES3pLmFHzOcs+UF55zO3GtaCGgXmH6EWS
	 7Yu4hkPFZlNKLAaCjcVB+jgrbXqc+7eKga1hbyx1+3thC7mqhMr7cHnG/D4VDXKKu9/Uf
	 nYAPz96tzp9jJi3IdOBtI+1hULFgbYQVoj9VJw9GmMCi4e7f9NZyoNrAEk/qipiDXocVH
	 A6KW/9DysrIgmcc3QDQTqjG74dC01qC6j2I/YDw4VfQ5JNoYdZ5v7CXrdtaIC0DE3QvOO
	 qVdc897RRAhMkgoniOsG14Ja8FTIYAJCo69/QLR3wblE4Fl5qi42bIGAM3BkNx+6scA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU4d53Bq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CCF606A689
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 16:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cU4d53Bq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EFF71F0092B;
	Wed,  9 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796832199;
	bh=VgxF4LJ5dM4XAZtQMPLzonAWCQtRGrM0PvCNS+ZQokE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cU4d53BqPuAy+9xBvNJkmdS+/Ba2ij045Jx5qYE3Wq95b7rfwWd0FtZMdQC37YD7z
	 cQzRftbpa4oQ8Mb60OZYklvDZtSHNu73NdmXUmCaOibIc9pGiRJ5h4djEyxd2gdYnd
	 d7sZzORtOLNg9atCD4zfXoyupbpxVEF4E9HJ0jIEnG5M8ObOy2KluKZkx/1bqjQ/Z6
	 MpoCyE6Rfu2K0fTM2uUo4saCY0y0z74MmSJ015JlWFfVcGmOo49esUYduvrPQX754K
	 mG8LJn+PVtk9PDUkHjfHqCMo8lzgyOLzsU2F5lc4A/cb9bFVnHSs0IIwtNcg1R+xL/
	 L6DD07gH/gJUw==
Message-ID: <sashiko-outbox-259125@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: TC, reject tunnel keys without a tunnel
 device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209154503.252869-1-acassen@corp.free.fr>
References: <20261209154503.252869-1-acassen@corp.free.fr>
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
Date: Wed, 09 Dec 2026 16:03:19 +0000

> The list of supported keys accepts the tunnel ones but only tunnel devices
> parse them. On any other device these keys are silently dropped from the
> match. Following rule is offloaded as a match on all IPv4 traffic:
>=20
>   tc filter add dev eth0 ingress protocol ip flower skip_sw \
>       enc_key_id 5 action drop
>=20
> Commit 075973c7d7bb ("net/mlx5e: Rely on filter_dev instead of dissector
> keys for tunnels") stopped parsing these keys on other devices. Reject
> them there, for NIC and eswitch flows.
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
> Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209154503.2528=
69-1-acassen@corp.free.fr?part=3D1
