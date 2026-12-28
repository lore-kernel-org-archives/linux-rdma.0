Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798418264;
	b=5OrHNOJB+Nv14jA6N/FWaH4cB5WEAWOqHfr6hxDyDk8+9oe+1IB0ulhL2i4il2uwyqIT
	 XK4rsyxncU3uQclesGtGJDl4/N3r9PhH0VwSSJTnAe8psSrxGIMnydfVtCP+28ew6lHAe
	 iByXkzTsV6jpulMI8FppOll9ABL9m6T5vWNPakHviXWLBOe3WNfHgv8qyoMBmTnCKFIyo
	 fVfHpxvHuWfS9QyquzGDIPcbiGeHIcdin3zSvt5iptPRkf6yH3EAsRcOINqbea3VWux7s
	 DKH8X5g9Qlg6w8ejCIUSORbj9J7x9gh2jeg6KTjgV6ES8oAAsZhUeaX2jePwsEjJp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798418264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KaMovadQr1zNUA8+OR1xE0G6KDYI5XAyPfhu74LIfLg=;
	b=LLrj5G11WUUNyxK4HKWH6xvtaTfNP4gqEyfPeN+YD3OJFgvko2lxapK9z4J440hZTA0v
	 DaeK8mErV/aSSUleClI+OyNkbqxu1jWoap86MQHwgCvmxJvw0er825JM1WhbSUoLRDryU
	 3ghDUom8iixOlh5DR9doCsFtUUBTCs42Qw8rMdW53DTDVaRoYH9F+FhJDKxuluF3dUXj5
	 IHpf9WuKNfBOWhkTUYKNBnxZf22+mvfydJORvpBQnZ1aLTpz5qvWonFXqp/wCdr5nqHRE
	 D92PYv7q03WrDDgggVNm6O7+AvVv8xYU3clfwECEeNaNjwzWKr+C8AsMxR1aYplHrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI1neqsk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD2C606A31F
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 00:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YI1neqsk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA12E1F000DA;
	Mon, 28 Dec 2026 00:37:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798418263;
	bh=KaMovadQr1zNUA8+OR1xE0G6KDYI5XAyPfhu74LIfLg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YI1neqskI4ArKpualCH2re4N9vnxFzHlDb9afpptXlzzP1u31hUB4cKmn0tKk+qim
	 ZRhBhP8x8P0Z6V9uDWhGEj7+GzXr0qvhz3jjlV1PvHkD1+a9xu7cShjsBTubFZ2Rdy
	 wbP1wbjTjn7zT6RoRGRaNXnGoQO4jjtgfn0S51IO1+LHNNnLlcT+UgiXTXP7Te3oLG
	 +BQ6JSlZOqXA/s6nwyqhPKICXC+auGhiQFGKyjO+qR/LBxSXnN4kjbpFxXvD3LVhXw
	 N8YP0TGIoSKhQJVvEa6DlJZo1hcz96KfwyPLygN0E0l1IZAOCAtG8OKAuRRGz5n4T2
	 5Pcto9lFcZzxQ==
Message-ID: <sashiko-outbox-289899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/cma: Honor the initiator's IP route MTU
 for RoCEv2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228002644.31915-1-evanfengff@gmail.com>
References: <20261228002644.31915-1-evanfengff@gmail.com>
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
Date: Mon, 28 Dec 2026 00:37:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] RDMA/addr: addr_resolve() captures lo/VRF route MTU on local
  destinations
- [Medium] RDMA/cma: RoCEv2 IB_MTU_256 selection breaks ocrdma QP
  transition to RTR
- [Low] RDMA/cma: unlocked double read of ndev->mtu in
  cma_resolve_iboe_route()
- [Low] RDMA/core: missing kernel-doc for mtu member in struct
  rdma_dev_addr
--

commit 076da68a0e0f9898083d6ce39135c173a43b3cb0
Author: Yifan Feng <yifan.feng@bytedance.com>

RDMA/cma: Honor the initiator's IP route MTU for RoCEv2

This commit saves the resolved IP route MTU in struct rdma_dev_addr and
uses it to cap the RoCEv2 path record MTU in cma_resolve_iboe_route() when
it is smaller than the netdev MTU.

> diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/add=
r.c
> index bdaa3eb83bccd..26160713c1815 100644
> --- a/drivers/infiniband/core/addr.c
> +++ b/drivers/infiniband/core/addr.c
> @@ -572,6 +572,7 @@ static int addr_resolve(struct sockaddr *src_in,
>  		rcu_read_unlock();
>  		goto done;
>  	}
> +	addr->mtu =3D dst_mtu(dst);
>  	ret =3D rdma_set_src_addr_rcu(addr, dst_in, dst);
>  	rcu_read_unlock();

[Severity: Medium]
Can addr_resolve() capture the loopback or VRF route MTU when resolving a
local non-loopback destination?

For a local IP address on a physical RDMA netdev, addr4_resolve() or
addr6_resolve() returns a local route whose dst->dev is lo (or a VRF
device).  rdma_set_src_addr_rcu() then checks is_dst_local(dst) and
switches dev_addr to the physical RDMA netdev, because local RoCEv2
traffic does not traverse lo.

Because addr->mtu is saved before that check, cma_resolve_iboe_route()
compares the lo or VRF MTU (or IPV6_MIN_MTU when IPv6 is disabled on lo)
against the physical netdev MTU and can erroneously downgrade
route->path_rec->mtu on local connections.  Moving the assignment into
the non-local branch of rdma_set_src_addr_rcu() would avoid this.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index a8723848dc839..b15f771d7abfb 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c

[ ... ]

> @@ -3344,6 +3345,12 @@ static int cma_resolve_iboe_route(struct rdma_id_p=
rivate *id_priv)
>  	route->path_rec->sl =3D iboe_tos_to_sl(ndev, tos);
>  	route->path_rec->traffic_class =3D tos;
>  	route->path_rec->mtu =3D iboe_get_mtu(ndev->mtu);
> +	if (route->path_rec->rec_type =3D=3D SA_PATH_REC_TYPE_ROCE_V2 &&
> +	    addr->dev_addr.mtu < ndev->mtu) {

[Severity: Low]
Can reading ndev->mtu twice without RTNL or READ_ONCE() race with a
concurrent MTU change?

__netif_set_mtu() updates dev->mtu with WRITE_ONCE(), so these plain reads
trigger a KCSAN data race and allow a TOCTOU if ndev->mtu is lowered
between them:

CPU0                                CPU1
cma_resolve_iboe_route()
  iboe_get_mtu(ndev->mtu) -> 4096
                                    __netif_set_mtu()
                                      WRITE_ONCE(dev->mtu, 1500)
  addr->dev_addr.mtu < ndev->mtu
    (2200 < 1500 -> false)  <-- skips clamp

route->path_rec->mtu is left at IB_MTU_4096, larger than both the route
MTU and the new netdev MTU.  Reading ndev->mtu once with READ_ONCE() into
a local variable fixes both issues.

> +		mtu =3D iboe_get_mtu(addr->dev_addr.mtu);
> +		if (mtu)
> +			route->path_rec->mtu =3D mtu;
> +	}

[Severity: Medium]
Should route-derived RoCEv2 path MTUs be clamped to at least IB_MTU_512 to
avoid regressing ocrdma connections?

Route MTUs in the 352 to 607 byte range do not require manual tuning:
ip_dst_mtu_maybe_forward() caps locked IPv4 gateway routes at 576 bytes,
which iboe_get_mtu() maps to IB_MTU_256.  ocrdma_set_qp_params() rejects
any path_mtu below IB_MTU_512 with -EINVAL, so moving the QP to RTR now
fails when either endpoint is an ocrdma device, and the Fixes: tag would
carry this regression into stable kernels.

[ ... ]

> diff --git a/include/rdma/ib_addr.h b/include/rdma/ib_addr.h
> index 811a0f11d0dbe..a135e43b726f1 100644
> --- a/include/rdma/ib_addr.h
> +++ b/include/rdma/ib_addr.h
> @@ -44,6 +44,7 @@ struct rdma_dev_addr {
>  	const struct ib_gid_attr *sgid_attr;
>  	enum rdma_network_type network;
>  	int hoplimit;
> +	u32 mtu;
>  };

[Severity: Low]
struct rdma_dev_addr has a kernel-doc comment block above it, so adding
mtu without an @mtu entry introduces a new W=3D1 / scripts/kernel-doc
warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228002644.3191=
5-1-evanfengff@gmail.com?part=3D1
