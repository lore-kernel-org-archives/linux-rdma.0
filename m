Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939788;
	b=2tKWrkHLQ7UETyl2CfKy3X6fwLi8W2PNCwoiqxySWKaCvhY0TQwFLrRYwRUoia40UI4/
	 cqE4/MvSDA79fD9FhnY4f2+ZOoKtvCNXyA0YfBlzQtf7NNmBXMVFxgBhS0+uM6VUGyFda
	 yRlOv6chGhA2l8Qbcw+KUCV1/cFavMWlHcjSzp214CIQ0mIJsXeT/MZJlzskBH+oaF0os
	 BDD3zNrUdXnDCHVH7r6i9VI7l+HAnhJFV96J3V5K6Gm3maeAVEB/iifr+HNGLxT3fq8c2
	 amK1KL+LuajdfTIgKn6CAXAGS2DU7igyUoUeBoKhIvwYMn38W9awJWvNDShleLcOTSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BZNERuNEBti/pqJSPZKGjMXkAu0nQd8YZzx6jfL8TZM=;
	b=y0uS55PtwzV3R7r7lDOt1CCcTpiXtzIJxvn6soedShWTYCXz8XXk0LpC+g9VOmsCXtZp
	 5ZUpbweeAC6O8veiJdD5hBPEtGkT0InsekWyNyjypRE5Ix7O3DS2pPify3LgVceHX54H0
	 nZJg40IxnUYyXLUGxzoQfztJEglFuWewy2Og/zpmyN/XHLPimWdEJILa7Zqz6ij9wwaCK
	 O6MSUrAct5gNGMaD8JbvbRo2rTGv/BXB7PspY0hEchE6yejueveaNf6AhnSKFlGIrPP/k
	 t6OQFsCeMd2HvgyZD4Ku6C5ulLJqXFzYAPiH5YK62KPLlYntEkE9H2uAKUbDr2Jq1cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEtxlUpH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15E9606A325
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 21:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aEtxlUpH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 960C71F0092B;
	Thu, 10 Dec 2026 21:56:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796939788;
	bh=BZNERuNEBti/pqJSPZKGjMXkAu0nQd8YZzx6jfL8TZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aEtxlUpHZ4/8IbDpGY7yE9lgv3srMEPgJp/cAE+BPSSz0cFu/QTs+Ppdgf1jKWgpo
	 zFbPP1SMJeOyYTuhVSM2WDfHPcCQIX2SdzpcVZTfhoTq8LKVfR/7aeIBlcMck1t3Qo
	 WEV1A/eGrKSA+8j/t4+HcuWS3AtPPN3uWdRNPINCiecovqzTCTEvEMaU2oJGSHUYSB
	 RnK8/wthsSEg3XT0rqAXo5z8Hbc/+egbKdOeBAjpGRqxleSAeI4Hl/0jc7pT8mDqBx
	 Dx3UAwbZUPDWbldWNzna6meY9yz2ehDHzO419MJi78l2cklxbuFRQM8pgLxj/H4LY8
	 1v5OPAOievQHQ==
Message-ID: <sashiko-outbox-262129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] cdx: Provide DMA parameters for CDX devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zhiyue Qiu" <zhiyueqiu@microsoft.com>
Cc: =?utf-8?b?bGludXgtcmRtYUB2Z2VyLmtlcm5lbC5vcmc=?= <linux-rdma@vger.kernel.org>
In-Reply-To: <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
References: <DS4PR21MB59094C0E7A9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com>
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
Date: Thu, 10 Dec 2026 21:56:28 +0000

> cdx_device_add() leaves dev->dma_parms unset. This prevents CDX
> drivers from setting DMA segment limits and causes ib_register_device()
> to warn when a CDX endpoint is passed as the DMA device.
>=20
> Embed the DMA parameters in struct cdx_device and initialize the
> pointer before device_add(). This lets the MANA CDX driver set the
> maximum segment size used for RDMA memory registration.
>=20
> Signed-off-by: Zhiyue Qiu <zhiyueqiu@microsoft.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/DS4PR21MB59094C0E7A=
9382C7A00C3BC9BE542@DS4PR21MB5909.namprd21.prod.outlook.com?part=3D1
