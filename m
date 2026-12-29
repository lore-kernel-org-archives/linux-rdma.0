Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798574773;
	b=mr0Fxl4fav9lKdxr7QVgu2RV8t/M6kXE0AZYuTgTQebLKf2xPHyO5SIi5HQMsCuD+aYy
	 /fsTp0vefWSeNsFKgaVr7OS5ECv1ou4B7OUbCivDsT6EoBMFc0B4N/VHTGjm81Spj5zcF
	 Q2kwabXpUdpCtRmUimOh9WRvLEa72YpEpa2SRoPBfnpzcLSiZYSjnrP2klWm2wRQ7ZEPm
	 yY1qX1v22jYP//CZc2ErdvS92rJ3S2BiX/zMRhjtKgXWhludJC+2TKMYhQJ4tZu/x2v9g
	 CnANadtse5KV2uG2rGmo0ag+DTCVKk9tBFzh4493APSObgnqLEDdjlR7UD5s9oMGm7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798574773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I+q+mC1BR+nGuQt539QfqTPkjDPxu0zQDtPu3GdA7us=;
	b=VkDghoQRpybZbhrH667HsplSCMIPIl8Cz45Xw3tKLuibN3KoZmIjAzyPEyqm7v3Gajs4
	 E2EG0VLGQL8k68tdnZv3gbdoKr8iDRqnqSvEoBeBpSmOHNyIyeBk+gfKV11joU6rPbj4c
	 +nH5eJs0ixQ0qKX3Q3xRqfjQJMxTH/06Z6iounFYpkhl69YxPRxIfAnzBQN9OxCATquI8
	 mkdIk3BBHI+ivJJ9yWYwKgfW2sgnjadjpcaicL+4n+ahoIfwRyl62C4I2/CqX04vp2luR
	 w9O26ocPpql7syoB7uNpqkK88h+MaVIuKez3gj8fkxbzzY+aNfh8qa/qxQou/+f6+fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrtqS39C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E39606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 20:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LrtqS39C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB671F000D9;
	Tue, 29 Dec 2026 20:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798574773;
	bh=I+q+mC1BR+nGuQt539QfqTPkjDPxu0zQDtPu3GdA7us=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LrtqS39CNvif1ifR/CEVdHI/c6qTYFRyMvXZng2JlfXRMqJcd8G+fifY93fwZ2kGd
	 5txtNMDHTn3mTRfA7c5/qq5A+clm3p0gzoKeOUdjYAEcKFkcg2gS7lqDRTGOikCvb2
	 OuZA0ytZbpI+UKLUTg9bjSr3RcV5PI07/9i9GUgE1NX3Qx64p4ivOdzXpbM5DTfJgb
	 4tP//EpjHhHFa9iUPG/ZJszNfb19td7n26KkvlqOX0WWhE81sVTPvDcaGMUtewIjSk
	 n3kdeLOPZWsvShWuVt2VJCrEGgvJRfmD+qngo/l3KW56MxGntDpRHZ2qmw5rsUTLL8
	 +lyeS8rUU8hIg==
Message-ID: <sashiko-outbox-292043@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/irdma: Complete atomic AH creation on
 the CQP request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Priyank Rathod" <rathodpriyank@google.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261229195551.248504-2-rathodpriyank@google.com>
References: <20261229195551.248504-2-rathodpriyank@google.com>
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
Date: Tue, 29 Dec 2026 20:06:12 +0000

> Non-sleeping AH creation polls ah_valid, which irdma_gsi_ud_qp_ah_cb()
> sets from the CQP completion callback. If the poll times out, the caller
> frees the AH while the request is still pending, and the late callback
> writes into freed memory.
>=20
> Complete the refcounted cqp_request->comp from the callback instead,
> poll completion_done(), fail with -EIO on completion error, and set
> ah_valid in the caller only after a successful completion. The sleeping
> path already sets ah_valid in irdma_ah_cqp_op(), so drop the now-unused
> irdma_gsi_ud_qp_ah_cb().
>=20
> Fixes: b48c24c2d710 ("RDMA/irdma: Implement device supported verb APIs")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229195551.2485=
04-2-rathodpriyank@google.com?part=3D1
