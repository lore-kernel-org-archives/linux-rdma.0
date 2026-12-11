Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996882;
	b=sZixfeRCJSpcHyhi3KMKRdea6wkE6qoUXD8r6Mja1KvTuludZQBa8jrzgTrn9oILTR9f
	 pADNlswXEDuFlc/QsatGxZf+ai+w9HkWsnZMPx/+GGkQt8h8MyA+TJPseTlHal3v+nT1+
	 uF2SnAgWpkC8bTRLItOCqraynPLxxhYH8Kgn2DHtKpoG/lDW1T2dtdVsyev/Ya0jy2M49
	 BMMfGkFcRx1hj8JDYkBbUvMYWylAVnBkdceXbJD99RUnLqWm+PExN8t1eX8DPj+GRpo4Z
	 7nh7KL3JPaOmoRiXeCOU2BUNKgc2iKf0evjvhmI2J/aGeDn4ppDkX8m5zDlRTZc169Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996882;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z1edtyyLEb5DRW+jLIeH1AYAGKZbT8AOpEiLlZZnm7w=;
	b=RLgFhRc0IJkrfc12n7xpL2en9S+PxE9r84ZJUNDdSFraKKO5hPA9cVkELfxiKgERWf8V
	 21gs7vlkfbj/jiIWnVESRT2OESfQHeUqkRu1Js1vftL1YnOjYn3kAfUYt8YmKn1BMD7GN
	 SxuY8er/BQsTHDuT5ceKWsD30pssMblU60HY5a+0VsESETbHBIX6RCcjkWkChzxH5ig1B
	 BX8hv1ppTXqlXO4Cr1d/Mz2nfBTjgFN6eKCfSgKhin703yDqc0u2mxsI0KtGiWjqlTkg/
	 w7hh1Iu2C41zwa28Z0KtB6FYVPbLwfFObyUemEtOnxO4AJjdzgw9pKHq3whkv1Pjj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSGTBUbW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CBF606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 13:48:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VSGTBUbW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775C31F0092B;
	Fri, 11 Dec 2026 13:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996881;
	bh=Z1edtyyLEb5DRW+jLIeH1AYAGKZbT8AOpEiLlZZnm7w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VSGTBUbWEVTgZ1GavZDkIuOfWVxLCJUeAnESygajtd+78/BxWBaQSlTMBGDeAjlsj
	 7ebUjawB7PnxcLzp3q8ed2RdXgFQXQUKxm3KF75rSIJfra7PYJF7IwK72FpElpQO/d
	 PcexlTRPVAjUNHy6EGBqNOkSFpoq1ZEyGeyUL17x+p8ipbnpUK8rCiq5PmK8bG1t+K
	 9zjF30PZ9xIhIxyfAqKVhCqqtH9+acr3HwqHpcOkcFio56Y4PvpiSvTy1z3E8udi0H
	 P9hKLOw3J8z80aD+jDenHEam4l21W+L744cc4w+CowwPxsrPIT84ihxeZI4FIfucgO
	 6xrZivj4K09dg==
Message-ID: <sashiko-outbox-263554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the CM source port in IP
 route lookups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tim Menninger" <tmenninger@everpuredata.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261210134729.4294-1-tmenninger@everpuredata.com>
References: <20261210134729.4294-1-tmenninger@everpuredata.com>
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
Date: Fri, 11 Dec 2026 13:48:01 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] RDMA/core: addr6_resolve() breaks IPv6 nexthop-group RoCE
  resolution
- [Medium] RDMA/core: sport in addr4/6_resolve() diverges from iWARP
  ECMP lookups
--

commit 00dbd1150d7e595774eb206263d5a20e480e38a3
Author: Shiva Lingappa <slingappa@everpuredata.com>

RDMA/core: Use the CM source port in IP route lookups

This commit populates fl4_sport and fl6_sport from the CM source port in
addr4_resolve() and addr6_resolve() so rdma_cm route lookups can hash
across ECMP nexthops under L4 multipath hash policies.

> diff --git a/drivers/infiniband/core/addr.c b/drivers/infiniband/core/add=
r.c
> index bdaa3eb83bccd..6b80cc2c84c88 100644
> --- a/drivers/infiniband/core/addr.c
> +++ b/drivers/infiniband/core/addr.c
> @@ -382,6 +382,7 @@ static int addr4_resolve(struct sockaddr *src_sock,
>  	memset(&fl4, 0, sizeof(fl4));
>  	fl4.daddr =3D dst_ip;
>  	fl4.saddr =3D src_ip;
> +	fl4.fl4_sport =3D src_in->sin_port;
>  	fl4.flowi4_oif =3D addr->bound_dev_if;
>  	rt =3D ip_route_output_key(addr->net, &fl4);
>  	ret =3D PTR_ERR_OR_ZERO(rt);

[Severity: Medium]
As reported by Leon Romanovsky on v1 [1], can setting fl4_sport here (and
fl6_sport in addr6_resolve()) cause iWARP drivers to resolve a different
ECMP nexthop than rdma_cm picked?

On IPv4 nexthop-object multipath groups or IPv6 multipath routes with an
L4 hash policy or source-port FIB rules, rdma_cm now selects the egress
device using the CM port.  irdma, qedr, and cxgb4 repeat the route lookup
with sport=3D0 and oif=3D0, so their lookups can land on another nexthop.

In irdma, irdma_addr_resolve_neigh() and irdma_addr_resolve_neigh_ipv6()
can program the wrong nexthop's gateway MAC into the CM-selected device's
hardware ARP table via irdma_add_arp(), or fail irdma_make_cm_node() with
-EINVAL if that neighbour is not NUD_VALID.

In qedr, qedr_addr4_resolve() and qedr_addr6_resolve() can copy the wrong
gateway MAC into in_params.remote_mac_addr, or return 0 without writing it
when the neighbour is unresolved, passing an unwritten stack buffer from
qedr_iw_connect() to qed_iwarp_connect().

In cxgb4 over IPv6, cxgb_find_route6() rejects an egress on another
adapter and c4iw_connect() fails with -EHOSTUNREACH.

> @@ -411,6 +412,7 @@ static int addr6_resolve(struct sockaddr *src_sock,
>  	memset(&fl6, 0, sizeof fl6);
>  	fl6.daddr =3D dst_in->sin6_addr;
>  	fl6.saddr =3D src_in->sin6_addr;
> +	fl6.fl6_sport =3D src_in->sin6_port;
>  	fl6.flowi6_oif =3D addr->bound_dev_if;
> =20
>  	dst =3D ip6_dst_lookup_flow(addr->net, NULL, &fl6, NULL);

[Severity: High]
As reported by Leon Romanovsky on v1 [2], does adding fl6_sport here
regress IPv6 RoCE address resolution on multipath nexthop groups before
the IPv6 source-address selection fix lands?

For wildcard-source IPv6 connections with an L4 multipath hash policy,
ip6_dst_lookup_tail() hashes fl6_sport to choose a member nexthop in
dst->dev, then resolves fl6.saddr via ip6_route_get_saddr() ->
fib6_info_nh_dev() -> nexthop_fib6_nh(), which always picks nexthop 0.

When a connection hashes to any non-first nexthop, fl6.saddr gets nexthop
0's IPv6 address while dev_addr->bound_dev_if points to the selected
nexthop's interface.  cma_validate_port() then fails
rdma_find_gid_by_port() with -ENODEV.

Destinations whose zero-port hash previously landed on nexthop 0 worked
for every connection and now fail on non-first nexthops.  Deferring the
addr6_resolve() hunk until the IPv6 nexthop-group saddr fix is merged
would avoid this regression window.

[1] https://lore.kernel.org/r/20261203121952.GR31440@unreal
[2] https://lore.kernel.org/r/20261202111828.GL31440@unreal

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210134729.4294=
-1-tmenninger@everpuredata.com?part=3D1
