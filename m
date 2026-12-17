Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504166;
	b=V8ZZVGpyL9e5usMuVdJ1VLyOLE743WJiw1uN9ZuttCTngDoVWTiuE1VMR/MK4MYnwx5x
	 FXNqIn0LwwoZhjRKF9RTIkOFKSJOBdYfAcyizZIFl5rxpsDfOSWiN8fPvs6Jax5PwqjYO
	 B1oel5DvIuMd/HZw/lmhDfQDxClTMHtSa7UMRssC9aN4LwQ8R+7VEiT4j8CsghoRZquF9
	 N1jDboDLr7ouyNCSN+Me5ihspVgy8bI2xAz5UYhmkcO2QDJ1mMPqIdJemc2Z4leMfCcsh
	 E2lXxc9MlB5KCbQqYj12hGhhJ4GCtjGklDT0KOmIZ4FuoNLrBQg9hLxWFXtlYNnHdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EvABh7+ge9IHkfNu0gAVGgOVUseic8iLJOmGdd5pdu0=;
	b=wNa+SXMsw72fvXBkns5WDAzMdACS9EC/xiSjDPs0wc1jH4dZpoagRbGBL5cwgoThTQAr
	 CdvVJnuYoMdbVCOVtQ2W++e3vwUjeVYFFj0ApPDKQTebjTFpGH2pS3A8ySTJY/Y+uLmVq
	 5EeIPfjxFR9IgHqFhNUa6n+Og0gdPG3sUqHmN0kTEgJGIPQeZeYXWlGWmCpBDSoQdJvPo
	 0Ncx/rKLWXozidC8uhWNXYB1xXSnI/ZwzyHxrXv7gEZEAxHXxi6OgD+Gy38B57Zit0ljI
	 Rt+oeof1Y3u661gHQPsMggyM7/eWExZkEKZz0Ht3RRK9SgqKzhS0NVB5wOtBkBiBm5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn9ysA13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E9D606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 10:42:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jn9ysA13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1BC91F00936;
	Thu, 17 Dec 2026 10:42:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504166;
	bh=EvABh7+ge9IHkfNu0gAVGgOVUseic8iLJOmGdd5pdu0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Jn9ysA13PpVYXt9No8C64Uj/Hfyk7NSIWLGGaGfc+GMVs5MA7zEY6NK62CMBOG8Ws
	 moS1zPC0JBu3gErrqJrK/5xs3UUUbhb0/l1DCJ5vTfUp+Ajmi8PPGXSa4bwECG6uBq
	 aJLgh6zvSwl5TA8Sp0pebbxgXI6BnMEbjzGDytWMvs4SpUm+u7inay7W5nUxcjJkny
	 vItVF8pd+tJsmC2kZ01TVOEu3MbqYY9Z7dHfGiaEtd2eTflzYK61g5tq5rRTC2C11C
	 GvN51KvUsGcsxFR+SnayuSQlCv1oHp4KmnaxNfIC2ibbg1EZppAahssHJdzcywZNxs
	 vTHu7hP6dBG/g==
Message-ID: <sashiko-outbox-275070@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx4: omit unnecessary memset of netdev
 private data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Klauser" <tklauser@distanz.ch>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217103902.16832-1-tklauser@distanz.ch>
References: <20261217103902.16832-1-tklauser@distanz.ch>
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
Date: Thu, 17 Dec 2026 10:42:44 +0000

> alloc_etherdev_mqs() zeroes the netdev private data when it allocates
> the device, so there is no need to zero it again in
> mlx4_en_init_netdev().
>=20
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217103902.1683=
2-1-tklauser@distanz.ch?part=3D1
