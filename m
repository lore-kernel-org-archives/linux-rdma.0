Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798344895;
	b=xH8KFqUDwwL8iWOm13hKGYaVDuCcC7HDUk7rdSjMlpBrXJh4Qdrz6hd7AIxdan4k5VrW
	 hmg6pqXPQMP/IrbnXokw5YWqMtqPgzULhoVQp2AXMc+rZOQxItzjrEac5Uu3V7gK+EL8U
	 CJj9p9cVJbvQXGHhPhJZiiRfovoL5nCOX2sSjCaRF2dVXteqeBtCh+VgYuSqJNvTVT00m
	 x5WSflnFvXHICFJv22QRaUzsSE7kVz5AIqzwMsuHYPk9pJyQ5THTkTMktRpvOheJJGAuF
	 YFD7ySaaOlaLJGXt8B9HovNsFWUe/7C12Izqm7DdW/SsAl+4O3dJ/ZzbFARZYAEXllw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798344895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/4DSBlF/hUrU0cbe1kDjtMI93q1Ey36JDFO2BI8tOEQ=;
	b=h5I/Z5Dtki6O5BeMJEjR8Yy5Yl3CLDx1a/BV/4TjCTQU3F8pI22DNGKM5tYwn3ZnOjJH
	 rO17E+uZuGkWc+EHtUTu7YKHwKCwOKQ6MAozJJ4Ojw46ZKOLKA1gXwuxk9pRI9cPTokcK
	 3lXq/uFTnnGXGM/fh6jHP8kA8Uh4tbMy06oymIdXXeGmb7TVmYzNGjmlL1m8tdMSmZH7R
	 OhPiXMz7sJv+qMNdkxG7GM9QwrO9Ya6N+rVOwwBjbGxDG84LPaAoyFKc+a7DrQOloGmUV
	 GMhIPdSEx207jpiXXrJ52FxJip1hFoeckm8PHEPvJttZ3+ypoK1KjxoPsYl5Jcu1sSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF9cuAP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D730D606A31F
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 04:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gF9cuAP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F281F000D9;
	Sun, 27 Dec 2026 04:14:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798344895;
	bh=/4DSBlF/hUrU0cbe1kDjtMI93q1Ey36JDFO2BI8tOEQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gF9cuAP9RJ6cwSQLi6i9pUzaQWuvUVEvj3Rg0dFI6GivcYa1MauFTUdvlRVGDCthD
	 ywbK7loxo152AgZFrJMCtOvtp7h24tBXo4lEdwsjpOwtwFcXOKOlc1ZNz39ZAwVKzH
	 cMt/z1he/CJSo0Sc7+J2hXTZYwC7CnxmfZeHwIzoevtdEpHl+O4gjtEvc4DkkMZR16
	 nVOHbpqbVTaRrf8kqNkEGhGWaDMsb81CYPPEROhKALAeFk5PlzuWheEiQpu7JvAv+P
	 akL6mwukKdIwxe5BcIjh521hPr4O56kdDv+mNnVOWpdIXnkmNHhWJyMALbqtd0zCBl
	 I1rkP/C8+ikJw==
Message-ID: <sashiko-outbox-289387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/cma: Fix a use-after-free in
 cma_ib_req_handler()
Reply-To: sashiko-reviews@lists.linux.dev
To: "GeunSoo Son" <soovwv@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227040310.891478-1-soovwv@gmail.com>
References: <20261227040310.891478-1-soovwv@gmail.com>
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
Date: Sun, 27 Dec 2026 04:14:55 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227040310.8914=
78-1-soovwv@gmail.com?part=3D1
