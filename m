Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916496;
	b=sUkhcO8kH5zGWeDCuDnD8v5waYJaehFZBXjOPAAxgLPg7RrYsD62rgSBrtatzYg8BrLf
	 9y2Z6DZgkA5Ed0+K4mnnwt13WhX7Ck4u3ITjVZ324ZCE0yvqhqeCToGGjsm8704L1waZ6
	 UpSM0qe95CyIl0eWi6KUk7H907uqeT18b47c/1Q71xHfvNfk2yoHXMMMhzBNPW6BnoTIj
	 qAjpXfclz8CLEaqps6iz9szzts/6+PRm8trMvGZoVu1fPFoLn0W2gpq0V/HH1AvN6Wnb4
	 YC5mi6YaEt1a8cpvmS0OlHzqdvLox7iQ/G3h6uxDlyiz7L8mXpPMXx6HRkJQJJKWbEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FmCpc2XW+K64oBb0Ge8ylNs7KG5gK2qv9SJKmWlw2h0=;
	b=eoXKx4LHzZXI5Eqkk9zOuLMKX6SQBKXg2F5IPLnwL56/CbD9oBNXutv8hb0xAglu+V5A
	 K+NPoRVN2jRvS2EtVIXR4DVOj9XnH6n9bH0BVX1Ve5UpWg8mk4K0zG6n2xBlewoGkeHMN
	 2qPkQdQvXm/5opax2Yrd9O+43aqE4vCjjIIx1N3LuA78xxkGo0L9OYCE65AoXIRwcoRI4
	 tWD3Q4YcrbO+pTKIBZYWhxfl4v6arPlwIRFdixBhs/ae9wTQwRUioxBHD/lOISZQgEcO1
	 lJU41/V+Uh/ed8J/EAZBLini4Z2t1vt9dDztjSXXDAgGGI1zYz/6+NPQRvsUFR6dU+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhGIWGSF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C89606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhGIWGSF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9ED1F00A04;
	Thu, 10 Dec 2026 15:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916496;
	bh=FmCpc2XW+K64oBb0Ge8ylNs7KG5gK2qv9SJKmWlw2h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GhGIWGSFKhXbO2GznunPcGgKBSWlBmD0CwUnE1e1/KcQ/SabnxzMvxuKv4MbwIO4i
	 S7Be8OOD442955TQXZ8z2S7OHWXPNJaaK5Q0pEH0SuQL2GRGP2qt8xYD6I8EkjG77G
	 7FKQSAbNYQ1aqDFe41UasDaKCWWlfvZORcDgKem9uHqNLnl0WEAwckEdadZBOfWRuj
	 sm0mgq55lxOZUkQ/DcmfDMBBgF+FLr3FkLGd5MqrK58pfyhytx4zZGZq23ONkckUIC
	 3EgsU7p9DEqpvBQ9rDF2zmxVpQHLAiFA3CPJXJ2jouAon6U8MnJhi+yGxjKZmyDQVN
	 NEpkFd7jUQDUQ==
Message-ID: <sashiko-outbox-261444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/qedr: Fix potential double free during PBL
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guangshuo Li" <liguangshuo@mail.sdu.edu.cn>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>
References: <20261210151728.429266-1-liguangshuo@mail.sdu.edu.cn>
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
Date: Thu, 10 Dec 2026 15:28:16 +0000

> A failed PBL page allocation frees earlier pages explicitly and then
> calls qedr_free_pbl(), which frees those same non-NULL entries again.
>=20
> Use only the common cleanup, which already skips unallocated entries.
>=20
> This issue was found by our static analysis tool under development.
>=20
> Fixes: a7efd7773e31 ("qedr: Add support for PD,PKEY and CQ verbs")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210151728.4292=
66-1-liguangshuo@mail.sdu.edu.cn?part=3D1
