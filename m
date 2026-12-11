Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961771;
	b=ZycaFxtuNmLDwp4UQ0OxfAaLOcxewuhRYz4/N6HVuHDPc00GuB7Xp4TcvYYG8E7SoU0s
	 +I9Tx9mwe1l95bfdN3G997vgnzuJQ14JVCQsajftFs0FVegWjDkPHMMnXXuUZb8a8ECnI
	 l1FlIwl5THZ2G8IVrSoiSU3krpPL7MatxUtt8tPYaTmYUy+lhEKOctTZlJ07pyhDfOb3w
	 4E984aS2Eptb5WXZ43VFjXdQ8rlUTX+Rj4Pj+uBxj58ZpQMMbmOIwVUgga2k409NQR/mj
	 Uqcv60LbH9+MPcjH0i32BM7hXbkfGKxrpSNRD8lf6Lal5cs4Vp75hNCMnalbyhrvAqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961771;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xz5gWauLQI0fWacp/tyeA1BtH+Qk2H//CT0kWpiVYcI=;
	b=TbdWLeC/rqZJpdJ/vJfmMBPlTHKuEC4KemsJ+75b47zr2Mref7aPdofSwTEzU6mhF+Yh
	 5h7qIO2zoKYDK2TMRqn4v1O0nl6hYqUv4TK1BpB3VBL+x5AvJ1I/BTa6IcMzfH7TlO4Mt
	 LDe++V4oXo9lfLjesmar64Ig5A/qBIY3X72pHVxBkp3sl7sW4CRgWjRfJdDYSi5lpgoq7
	 hd2m7OqyOaaGksfaA40yG5c6TmGsqC+N948xaBZzrEJsG0AuH/z9afdRkiEo1cszWu25C
	 bSnoMOnN/2fXSy9pjs6bJ7nKpok0Ngms1sBGtqmeFjfdVNJvlmbikDCzD2vPS5Prhbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c/Ga6KeA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7520A606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 04:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c/Ga6KeA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE2E1F0093B;
	Fri, 11 Dec 2026 04:02:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796961771;
	bh=Xz5gWauLQI0fWacp/tyeA1BtH+Qk2H//CT0kWpiVYcI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c/Ga6KeAqzXmXZMpgPaagI9KjKTPkqBzOUjHI+vZDo9pcTvuHMIiNMassBC2DPzqz
	 tvY2AVoreSXb3N1gYN0GJODTN28HlnNrvHgDzGMls73IYq2xqTSPwKpKSsNPXUVFyl
	 sinirjzCBl8F1R/iMUqj2VX7OX3u0dx+ZJWooFQztjVhqv+p4VLwTIZZqsLt/HX0Kv
	 W+c3RftAvPEZOkqreBtQbj7GcbiRLHfe64Srr/7QKpMuWTdivbP034Y4DFTK9nTO+b
	 WypmjTLu5duUk3Eo4E1BFxVe1nrjZDDPB+2vOzNg63qdKvixLLivLAwECXipdOOd+X
	 lgL+B/l8mn0eA==
Message-ID: <sashiko-outbox-262543@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/cma: Don't touch the device when cancelling a
 route query
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211034600.1294489-1-zhangjiayi1014@gmail.com>
References: <20261211034600.1294489-1-zhangjiayi1014@gmail.com>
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
Date: Fri, 11 Dec 2026 04:02:50 +0000

> When an RDMA device is removed, cma_send_device_removal_put() moves the
> ID to RDMA_CM_DEVICE_REMOVAL, delivers the event to the ULP, drops
> handler_mutex and then calls cma_cancel_operation() with the previous
> state.
>=20
> The ULP may destroy the ID as soon as handler_mutex is dropped; ucma
> does this from its close_work. destroy_id_handler_unlock() sees
> RDMA_CM_DEVICE_REMOVAL, leaves the cancel to the removal thread, and
> _destroy_id() calls cma_release_dev(), which sets id_priv->id.device to
> NULL. The reference held by the removal thread keeps id_priv alive, but
> if the previous state was RDMA_CM_ROUTE_QUERY, cma_cancel_route() then
> passes the cleared device to rdma_cap_ib_sa():
>=20
>   KASAN: null-ptr-deref in range [0x0000000000000798-0x000000000000079f]
>   RIP: 0010:rdma_cap_ib_sa include/rdma/ib_verbs.h:3563 [inline]
> [ ... ]
> Closes: https://lore.kernel.org/all/6b14cd41.7375a9b9.1d867b.10ff.GAE@goo=
gle.com/
> Reported-by: syzbot+4b630f5b31c39d869eb7@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D4b630f5b31c39d869eb7
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211034600.1294=
489-1-zhangjiayi1014@gmail.com?part=3D1
