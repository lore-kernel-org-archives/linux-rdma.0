Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357289;
	b=WMhyYZRJys98cCxZFnCfvXishAE9IojbMYIpdFRP/o1cYZyHjatbhe8nMQP3UHmaYTjS
	 Ebg1jJ9DFFLCEY+BdtxqLV8GFNmKe/7MzR48PoIj9mXoxeDABOGnMmC2v+7a3K1EDH+ub
	 o1AEbcUbYpDIOxE38miIxP/xAKijWK/d+jPrRtVcD6eRuXkMOwxgJKIoe8aDGujfQT/s4
	 IQ6mDU/cMvt8KHB+EQPhC8ZQpooODHoLUzbPpr/hgVQBEZ8Nz6KL9dZAQwb89e7zod/4y
	 1LUOvqkFcn9G6wq7clQiQ+YZwvU2cgoTffRAGuFt34S2GzTM3nkAfZaQRIglsiNMpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357289;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bAEw+Ky+OD8B+COVamLH3m48bNNrvsQr9H2o3EGcH1E=;
	b=WxmSxyaSgXwYC+23CDPLZn7VnF2LxzZbPzjXItYhThCiF1OlWHvXYf60KIuPLzfXjNhV
	 sw/bEiGeNZGkb7qsseA1UomFaAiTD8kTqBxHl9zCJynXYt3MUsjkzwpCwPlv/xROVzljC
	 qwaz8VFUUk811czjb7VEp7zHPGJnXjx7RtFuSzpRSYAxyyc5TobH+I4LaPzKrbAlHoPf8
	 2IXUDQ8ZNMW5JwD/FxvlasjyF1bGSg4qkjQn4LD4wswR6tpFn9OBJ/X1+pO4scTfQZ5Hc
	 LJKTx1wITJO3q1AfCoY4emUe034iaoIW+2MiAPIT+OLu4tUw7J8R22Raa9luPOn2Rww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyDfs9Oe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81327606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 07:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CyDfs9Oe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061191F000D9;
	Sun, 27 Dec 2026 07:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357289;
	bh=bAEw+Ky+OD8B+COVamLH3m48bNNrvsQr9H2o3EGcH1E=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=CyDfs9Oe6jMXoiPdHu5aL2cYRv5uk3hTtWpgRwZMPhKx+CxlSp8hY1lb5Z/D9P9pS
	 sxKiV9PhqM1jD/FqAMceexVzsZWQNaOIXjx/6XZlitcX3lRuBBev75Osvx2YcVk1Aa
	 2lzTIDto/TB+2LhITyryS3vH0Zk7dRbXFqqU67UFP9Y5sdMveWk62xTpAf7XMUCvhA
	 3td4p01JpB4troa3Hr3gXXi/OVMQ0zH4Xzv4z9+XJ5J5eIZeQJhQPtGNgE6Z6Yw7Oh
	 cTPADseDcpxb5owZbm0f5dmUU2LfaalxFi14EZhyg/gV37aL9FY9wcQMvmxp7D8QFU
	 xx5szL+VkLPkQ==
Message-ID: <sashiko-outbox-289464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: Serialize final devcom component put with
 lookup
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
References: <20261227.bug92.c6d253c8a97bad80@jaeyeong.cc>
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
Date: Sun, 27 Dec 2026 07:41:28 +0000

> A devcom component can reach a zero reference count before its release
> callback takes comp_list_lock and removes it from the global list.
> Registration can find that component in the meantime and increment its
> zero reference count. The release callback can subsequently free an
> object that the new registration is using.
>=20
> Use kref_put_mutex() for both component put sites, including the
> registration allocation-failure path. The final decrement and list
> removal are then serialized with lookup and kref_get() under
> comp_list_lock. The release callback receives the mutex held and
> continues to release it after unlinking the component.
>=20
> This issue was found with static analysis.
>=20
> Fixes: 88d162b47981 ("net/mlx5: Devcom, Infrastructure changes")
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug92.c6d2=
53c8a97bad80@jaeyeong.cc?part=3D1
