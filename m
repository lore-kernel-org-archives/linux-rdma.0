Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798186603;
	b=NGzwQPj96mVDufzOTyfB3alnA7/b67NuOmk4bXFaX2T3RBNX0ZelwJZnFBBJcIBQmOgi
	 q+jmL7gjKJ0cGBclUbGJmQogwkDkMDuRHLtmb+4m0+RNEEB4+tCMVoa4D/XQ2SaK6Yrwj
	 KMCoImqCSj3RUq2S3vJPbVu1l+PVI8H9yqGW/NufcPXcUpJfuS7QUKrW+Q/g5Kc8gndfT
	 fhSnPy9Ut+Y/5wgqalv4IA1a/GLcFkOTAhxfzLVvFaj9lJQyNzwuLOF8XgGvp0cfWUVof
	 WyLdrsrT0nGbMXPMjf+V4vZ+Rgp1qaB3QukdcdVJyAm19pft012maLvUhXBevC6qy0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798186603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vpKx5sS1RLkauXUOMgqTgyaQVxypDgRiYXj/aS1AIKA=;
	b=3TVwNVVeYhKMUXjWy2Xx8q8dDAIEJLGbHvAIagXzzFlaWnGohioDvqIsCT3/5ohPtJT+
	 0eYJZ+pgwCMXriJh42RHK2aatMqG6MxmU+J3XnCGIi+05OuLaaqLc3aQ1B4AMrq67tfme
	 Gpc0OKzRJicJO1KkcW0eT6sAxldGI1hWyQSAjXa0m2bFMZPUgMWHMZwgENDHMuRacFki9
	 CdfCff9FNN/3XN+QlV8TgGuWm+oQuDKhEtNRm9ov9NXieu0p3wrBJYQq6E+C1xdCqU8pV
	 zQ2riVAho1fFrdsq3ylVpw3zNoQQeeXkefIyzRCl9dEMh9Sun7nLjHzGyqQi/3Piu0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1EoFRj5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 532C5606A31A;
	Fri, 25 Dec 2026 08:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J1EoFRj5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23491F000D9;
	Fri, 25 Dec 2026 08:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798186602;
	bh=vpKx5sS1RLkauXUOMgqTgyaQVxypDgRiYXj/aS1AIKA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J1EoFRj5tpH57QJlyqrluX1kAPGTwJfUlRtXB5iIeWAEQMm8XXHc6u8pFZ2Rytynl
	 G5BHqc0qoG9KvtLiQXRkM4azDfjk3fM4B10sBIwzegdOYkaLAc/8hs6ZDTohHYCMAu
	 qijiu9BLtjgLhib6yDeaFgIvPcWcEM1sfdFZQyhrlfx9/lt4FHrHTfcnXbdyNsxfus
	 KxjoAC6jg5BxBIlrJFYtnNc6yX293pC7l9uJi5xkGgnM7IsbWaWKy1Gr2vZYbb+SMS
	 4yD+0llb4aoOiScJpPPCJqsgXpy5ZDfeexec8vvxO8537DifSPMKdPlIMh+62M3FEC
	 1oOkatDhHIO1A==
Message-ID: <sashiko-outbox-288055@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net/smc: skip CDC receive action after
 connection teardown
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weiming Shi" <bestswngs@gmail.com>
Cc: linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261225075703.2659345-2-bestswngs@gmail.com>
References: <20261225075703.2659345-2-bestswngs@gmail.com>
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
Date: Fri, 25 Dec 2026 08:16:42 +0000

> smc_cdc_rx_handler() drops lgr->conns_lock after looking up a
> connection, while smc_conn_free() calls smc_buf_unuse() before removing
> the connection from lgr->conns_all. Because smc_conn_free() only holds
> lock_sock() (sk_lock.owned) and smc_cdc_msg_recv() only takes
> sk_lock.slock via bh_lock_sock(), smc_cdc_msg_recv_action() can
> dereference conn->rmb_desc after smc_buf_unuse() returned or freed it.
>=20
> Update conn->freed under sk_lock.slock in smc_conn_free() and
> smc_conn_create(), and skip smc_cdc_msg_recv_action() in
> smc_cdc_msg_recv() when conn->freed is set. The failover_validation
> path in smc_cdc_msg_validate() does not touch buffer descriptors and
> its abort_work teardown races are left out of scope. Found with
> LLM-assisted review, reproduced over Soft-RoCE (rxe) with a test delay
> before smc_lgr_unregister_conn(), and tested in QEMU with KASAN and
> lockdep.
>=20
> Fixes: a6920d1d130c ("net/smc: handle unregistered buffers")
> Fixes: 69cb7dc0218b ("net/smc: add common buffer size in send and receive=
 buffer descriptors")
> Cc: stable@vger.kernel.org
> Reported-by: Xiang Mei <xmei5@asu.edu>
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225075703.2659=
345-2-bestswngs@gmail.com?part=3D1
