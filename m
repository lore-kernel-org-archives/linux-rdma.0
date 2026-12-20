Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765714;
	b=cWfW30n1TpvSTwyy+L7CRyGJrNWnD2T0Ux3X/a1yqd9B9mscPE86uNx34Dvy7rLXZIji
	 yxDH5zbkTDCse3GEue4zwxHYBaM09Z68BFoJhX2aA0DVGl4Oc/qCVMrjRcukGx4QXrj7J
	 Ern2IYwAzljF/DrVKuif5bRZc/Cq2I4Eu52F73ZJ+8oTQTyvdAD/DDn1db0bRTZf02gSJ
	 s3v/r9nFNBnOsx30hLf05nTzVQFwpobQgDI+n4z+rke3GF655JUA4lia+WL7uzgWVO7GQ
	 hiyQfLg3z0HnO9GydPpeBVLHkjq6Z4NPwNmKEHZwtuNNL+098nwGs/uREeNBVhaZuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bt78WnMaqIc7OuFJzEaTM1wEX2/80AqwqV2hQUgQijc=;
	b=cADiXARox6G5/NmBnIisNpuZpJPw9aCdIlHCkgFg0IqpemYCVWkgdg8x/uTu1g6mY2PZ
	 aApJL6NCANztmoTm9d+OmxAtDJxSHcdItw0vONyky0HX+4dfZuIcL9zvkBaY9iqigqJZE
	 WkiCmWSQuFLxRg7DDrtgtVjk4MXuIvt7cJ+/usfUUnrwaWkoDLqB+2ZynaPe9Mos4XK9e
	 jgzR4zGrjXUa3zCNSSko371FrtQQ0JqGM8iuohVfpyicoskAceYTWJ1pu50ydrcOS9LAL
	 zGcmmLwxu7b5QAt7pBUaQ6COuy7qBswODhI1PSYfB6E+87zRrhyI85PfydYgDVGe3TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HAxL/W6+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B96A606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 11:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAxL/W6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A17D31F000D9;
	Sun, 20 Dec 2026 11:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765713;
	bh=Bt78WnMaqIc7OuFJzEaTM1wEX2/80AqwqV2hQUgQijc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HAxL/W6+Mg/wO9Zb6S/bWV7FDuWiZYVAJsF+lmazgQCfm/4MQIAXW25fSJeWzrqKJ
	 xFAr68Psp6IjbLPru+pF6vornxdwKPcBDnOS8RK0wdv9W51kw3V8ZwrMQgEkUTZTII
	 +NRBdqTxjZoFem+VlK52euif/LOwEVdUcfghljZ0oD2UCkLCoDZloy4m/6qipmUN1f
	 1fosQo2RYwSYD0V+8eJRcU1NT42gh7SWRho/u7Unls1fpIWrG2yg7Qvl4AIIjfL2DW
	 QttUgUSJDNgCFre47v6c365zVk91zOOoQyQEI2RlpvUUnnE/hgWE+WW2PaRykjPSNe
	 KpKNxqbWtV4rQ==
Message-ID: <sashiko-outbox-280306@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next 1/3] RDMA/rxe: create device and QP socket in
 the netdev netns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <88d759024e0240e65687c7087ee5403c486e3409.1797764032.git.geliang@kernel.org>
References: <cover.1797764032.git.geliang@kernel.org>
 <88d759024e0240e65687c7087ee5403c486e3409.1797764032.git.geliang@kernel.org>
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
Date: Sun, 20 Dec 2026 11:21:51 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] RDMA/rxe: unpinned unlocked dev_net(ndev) passed in
  rxe_net_add()
- [Low] RDMA/rxe: commit message misstates modified functions
--

commit 71dba3903605dc1ef0d30bf872176c67bd893a4b
Author: Geliang Tang <geliang@kernel.org>

RDMA/rxe: create device and QP socket in the netdev netns

This commit allocates the rxe IB device in the netdev network namespace
and creates QP send sockets in the IB device network namespace instead
of init_net.

> In ib_alloc_device_with_net(), allocate the device in the netdev
> namespace. In rdma_dev_net(), create the QP send socket in the device
> namespace.

[Severity: Low]
This paragraph names the called helpers rather than the modified
functions: the patch changes rxe_net_add() to call
ib_alloc_device_with_net() and rxe_qp_init_req() to pass
rdma_dev_net(&rxe->ib_dev) to sock_create_kern().

> diff --git a/drivers/infiniband/sw/rxe/rxe_net.c b/drivers/infiniband/sw/=
rxe/rxe_net.c
> index 9265e9b29249e..0d8e90b901d39 100644
> --- a/drivers/infiniband/sw/rxe/rxe_net.c
> +++ b/drivers/infiniband/sw/rxe/rxe_net.c
> @@ -650,7 +650,7 @@ int rxe_net_add(const char *ibdev_name, struct net_de=
vice *ndev)
>  	int err;
>  	struct rxe_dev *rxe =3D NULL;
> =20
> -	rxe =3D ib_alloc_device(rxe_dev, ib_dev);
> +	rxe =3D ib_alloc_device_with_net(rxe_dev, ib_dev, dev_net(ndev));
>  	if (!rxe)
>  		return -ENOMEM;

[Severity: Medium]
Can passing an unlocked, unpinned dev_net(ndev) to
ib_alloc_device_with_net() cause a use-after-free on struct net?

nldev_newlink() calls rxe_newlink() -> rxe_net_add() holding only
dev_hold(ndev) without rtnl_lock() or netdev_lock(ndev), and pins only
sock_net(skb->sk).  __dev_change_net_namespace() can move ndev to
another namespace without waiting for dev_hold() references to drop.

_ib_alloc_device() stores @net unpinned via write_pnet() and requires it
to stay valid until ib_register_device() completes.  In exclusive RDMA
netns mode, the device is not visible to rdma_dev_exit_net() until
assign_name() inserts it into the devices xarray:

CPU0 (nldev_newlink in net1)       CPU1
dev_get_by_name(net1, ...)
                                   __dev_change_net_namespace(ndev, net2)
                                     dev_net_set(ndev, net2)
rxe_net_add()
  ib_alloc_device_with_net(...,
                           net2)
                                   __dev_change_net_namespace(ndev, ...)
                                   cleanup_net(net2)
                                     rdma_dev_exit_net(net2)
                                     net_free(net2)
  rxe_add() -> ib_register_device()
    assign_name() / device_add()   <-- use-after-free on net2

Separately, rxe_newlink() reads dev_net(ndev) twice without
synchronization (in rxe_net_init() and rxe_net_add()), so a concurrent
netns move between them can leave the UDP receive sockets and the IB
device in different namespaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797764032.gi=
t.geliang@kernel.org?part=3D1
