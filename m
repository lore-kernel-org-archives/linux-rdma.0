Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140721;
	b=mA6HV7eEfQOPpUd31dtki6S9LWqQVifCWSH/8s/gpYPiNTKodMlEiQkZPDZRxE9Z4KBg
	 fRsJuQiNg0VzHspEDz2M2Gq+PSmLYfCidJQ34KnQLOtoGSV+Vui86yLEhVYc4BKzcZJFK
	 JuiaU3JipMfONjBoeiyjIUBfttpORcUXGvBXD1thE++I1yq5RzvRmDod7f0xeQvQc3tw0
	 jgj4sbkkEL5qCN04Ab/wsJu+osWcqUQuKrNcuy8bxibZTd+cSaf14UAgbQkp0ZHWzO1Oh
	 +WQIWWxK43Znvs5Lxu3z3tVWw5H4S+1DLz7TbAY0WayiwV8DfzFO137Ea2YQ1+lm/kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140721;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=l/1XRf7kOHqlETJ3E+sN1QzmuzNvn49lHg3FVPXrGQM=;
	b=T4MSZZzUff8Y206c7y0cMbGoROFmypIrkLJWbV3ZgaD3HR2S89PH8DkUNgtlkP/UpdYQ
	 qAqDcgYeYT4sdKomqNEWdN9A7DG4fUyjFIZmOeNV2+0VIAhz2hi3W1bESgxk97nKG6yAe
	 9Gng6JraKvClmVMOySCqxbd+MQwWIZXKjYHCfveFYEbPPcQHdElV3oOA9ijzdpegZN2hS
	 rx8hz2fa6sqrZ9ETME56UrTbXfdNamDFSh3w1QPo2AadfNmv4buh0xDF+Wktv3O6OZjL1
	 ZZun4ku4HEY10Dk2T0ubYkLiHrgamUN3nDQ3QVv4oELQkYrBQYabOfSna8+/TcATfSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVMFRnis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF501606A31A
	for <linux-rdma@vger.kernel.org>; Tue,  1 Dec 2026 15:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EVMFRnis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7921F000C1;
	Tue,  1 Dec 2026 15:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796140720;
	bh=l/1XRf7kOHqlETJ3E+sN1QzmuzNvn49lHg3FVPXrGQM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EVMFRnisK0iALKEFxN/PC4JC4M5ihILmX9KfyPFC839Cvtgv+qrIn3eQO5UcgI0FC
	 5gYopWvm4qyAlDb/AgnaICfbXoOO/1Ccn824D/FXryGqoluG3JMkur84H3mhSMC3vl
	 CnJ9Y3Fsmnr8Ls3OevoOkvh29TRRDoquTYuGz6QAebC6Hd4ZcdDSo0Y8UpgAZtWP71
	 KSmIY75lTxwU29ZGGnUgrg17Ze35sd9CqxqkuHnJCY0ER7aBchAF8u37KABF4nulMm
	 uB3XPXd5RDwgX76eWO479amZ1IrE2xWMzlNwJq8nRG+538TpWdPvPGkuURv77xAgaK
	 yGRuggItPoyDw==
Message-ID: <sashiko-outbox-243630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2] net/mlx5e: Report a down device as -ENETDOWN to
 queue restarts
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261201155304.1437280-1-bjorn@kernel.org>
References: <20261201155304.1437280-1-bjorn@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 15:58:39 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> Unbinding a memory provider from a queue of an mlx5 device that is
> down triggers the WARN_ON() in __netif_mp_close_rxq(). The core asks
> the driver for queue memory before it checks netif_running(), and
> takes only -ENETDOWN as nothing to restart, see commit 34f71de3f548
> ("net: avoid false positive warnings in __net_mp_close_rxq()").
> mlx5e_queue_mem_alloc() refuses a device that is not open with
> -ENODEV:
>=20
>   WARNING: net/core/netdev_rx_queue.c:303 at __netif_mp_close_rxq+0x18f/0=
x1b0
>   Call Trace:
>    net_devmem_unbind_dmabuf+0x150/0x260
>    netdev_nl_sock_priv_destroy+0x11d/0x160
>    genl_release+0x107/0x130
>    netlink_release+0x8a6/0x13f0
>    sock_close+0x9c/0x1d0
> [ ... ]
> and receives.
>=20
> Fixes: b2588ea40ec9 ("net/mlx5e: Implement queue mgmt ops and single chan=
nel swap")
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201155304.1437=
280-1-bjorn@kernel.org?part=3D1
