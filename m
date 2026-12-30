Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622318;
	b=RndjQQVG2iuL8X4DqZzGzKZOryIFbIphZc9Wy2Rysrh7G8emC751jP7GX4emSxBGWZXY
	 YdX7YhYSkkN6ET5lZI57QcasIPPeiN1tp05Az1QRa773BvKHliLzyTH8Y3+8ScSjvvpT8
	 We7ydwojaib5ObSq5MeXEdaYH1lGMff7eZ1nqvmre6Dw2P9FmOwlAhPTNzzYzGF8X0V0t
	 k1hmZVwJfbdK7ZYvPfyEdNHX8fLH4m4OGIzND4nVgK6JLK6Mh7ef5yBItM5mMuvetkSYS
	 bKspkddwoma9Xlyo0ID0ArYVP7QZuDCzN4SrUw2ZvuiET+e5XfTEKP6dHotDY41iGmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622318;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x50q6VGOqVQmMdW8f+UlNKexpxkyEIuUo8oo7a8J6gc=;
	b=UYkEaHDgiTcw3IepzAejv05ZpomPKArB0VJVGE7iaK7tkvMB4NDYCSdtF+x2BOH7Rr8e
	 YYoDC2Kt2lkJZnsf3xkr3RsdApPXa79H5B7rpjy3taH0bvS1Z0XaG52X9mtR/vfmf66j4
	 sra1EEEOTczZ4CRGNjq9VTkPqTHyTSwmEZyBLiLOsHI77HL4JOs/NFnVXnZLyzEu+0biM
	 MLONYvDFTuQS3QHajDkflvk1CMBKtC6Ov5UfWUf0em9hB0GNaWxPX0W5xXl7ruhwsuAfG
	 t9Kg3dr9dfN5eouPDRKKv9LbOmIQvmSq+v6MReKwOC3zpIPNLPWCZX76jvEiZxMh+uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Np8OGqhu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C5A606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 30 Dec 2026 09:18:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Np8OGqhu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5E641F000DA;
	Wed, 30 Dec 2026 09:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798622317;
	bh=x50q6VGOqVQmMdW8f+UlNKexpxkyEIuUo8oo7a8J6gc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Np8OGqhu0cejNP/iMxY0D2Wz4S7qdFo6UR+wHVy/DISUvzk/VLF/LbRVf+q5Z7HHd
	 HKvFfhiFakkualQrQRBtXa5gLh+0rINTGpGNMKAsy0YBY9ZHkzmcMUA7V6QcrSxKNw
	 AdPOIqwS/CACCuQpAaSx5rAb4LPUe3D+M5sBk3+Pm7n56DD77eRZJKnxPB3TreDL6a
	 u3pRy2gAXM0d5OW6TxP0BxpV8lK7ZDgkK5wQg9CeWykzwbIV4Gwbqp4P3n1dWseGWm
	 vmozmogqkt6AFjS+FJnRY1m2ZlqHtzmNmX0XTO+eaVb2RQZIFUz6k8AfRWE6elUeU1
	 k76qlvjheOtAQ==
Message-ID: <sashiko-outbox-292577@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/cma: Fix a use-after-free in
 cma_ib_req_handler()
Reply-To: sashiko-reviews@lists.linux.dev
To: "GeunSoo Son" <soovwv@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261230090638.1013245-1-soovwv@gmail.com>
References: <20261230090638.1013245-1-soovwv@gmail.com>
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
Date: Wed, 30 Dec 2026 09:18:37 +0000

> cma_ib_req_handler() can use an rdma_cm_id that is already freed.
>=20
> cma_ib_id_from_event() finds the rdma_cm_id for a connection request under
> the global lock, but returns it without a reference. The handler uses it
> after the lock is dropped. This is safe only if destroying the rdma_cm_id
> waits for the handler. In two cases it does not wait:
>=20
> - It is a listener that shares its IB CM ID. Listeners on the same device,
>   port space and port number share one, for example when they listen on
>   different addresses. When one of them is destroyed, ib_destroy_cm_id()
>   only lowers the share count and returns.
>=20
> - It is bound to the port but not listening. The lookup can return it too,
>   and it has no IB CM ID. Such a request is still rejected; this patch
>   only fixes the lifetime.
> [ ... ]
>=20
> Fixes: 4c21b5bcef73 ("IB/cma: Add net_dev and private data checks to RDMA=
 CM")
> Fixes: 51efe394bcab ("IB/cma: Share ib_cm_ids between rdma_cm_ids")
> Cc: stable@vger.kernel.org
> Signed-off-by: GeunSoo Son <soovwv@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230090638.1013=
245-1-soovwv@gmail.com?part=3D1
