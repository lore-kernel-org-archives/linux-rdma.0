Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694501;
	b=ZY/wDOOHK6C2SwEnDcEz6ccFtfpy+XJeaXaE6G0B0wi6ri1TDCxtLD3V4bkSK1FPCncx
	 FJ9Z/bq4b+PY4X56i354CjoOLjXgwk4kOMC5nU1QqAnha/1fY/+CS1uaVUUcUBILsQZuc
	 uDi5T7pIqnhkEGa6bF19vDqPaiZQwePDstgQTbLWFd2FzkNww3wpYEjX7RbhxnICR3ais
	 5O3I8vOIXbrde4yimEiN9FsZGlm0MChHWbAi2klzINcgDz8TC4XDs2S2/oN4kpRRA86q4
	 gBGdQoOySpwYyCMpDb8p62cg9RqHAph1iMVSwkNDw3voeFzcTtx4xQMXJYWle5QvBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694501;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SI9vy2o6MCIBHKGUiN22xJMwvkKJ+ofguVVEk1p0KNU=;
	b=MrAmD3peauvJ6eYL4p58G1QnIdYHpApBcHgVuPuxSwFbVkrDdYIEmvdFcqh/VsUCpqvy
	 CkrMiZaLO9f8HLTvDe5Gw94WtzO/KTpQEiB5+ifYJhO60H07Lesstac9m563upkUwJZvp
	 RpZPnjT6lP3z9Cq86ImmpwMgDy4h5x/95Moa7JIbRr8pnnqcJRG2EVZF1G8o4Be6QmisW
	 KhIA8tBuGSDXJBGd4mJxv7P72EscNWyUG9f3bNAgIaKc7W4qvShPETz5508xD/joPQB7o
	 RuikkoLWWAiWHYBo4w38S91P6cpOCNIpZuLvjy/MhJMzniNvfigAZ4NL2b26p6gk1qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xt+Q+Omz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742DF606A31F
	for <linux-rdma@vger.kernel.org>; Thu, 31 Dec 2026 05:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xt+Q+Omz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFAFC1F000DA;
	Thu, 31 Dec 2026 05:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798694501;
	bh=SI9vy2o6MCIBHKGUiN22xJMwvkKJ+ofguVVEk1p0KNU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Xt+Q+Omzmi85+LRnfhpmxPmShs09x1iu4TuvoxrGdsY1FDWsfuYyGcoehfXk6QcL0
	 AxDmMdypewOHl5vn2aLnG72fQRT4MTqq/I0fdIBz1nHUERoAGmVGauBqYMtfHIe3pw
	 T+k5pBmBMrpbIjWPPn0Ss7HLrRtdH5d2mf6i3LHJHOnn2s5J2t19IChWTRPZSIOocy
	 0Wgbwm7VcE5S1DfJkbhy+X3f+lgADJaD9AquPGDoAHDY9P1cHvCYXFGxf4otmW76oJ
	 kNI8kowyxpIbSnj8K+UVQ9FxNURkyy5cyadzwtLqO0XeTvHoiWajRR9Mb94Kp43sM7
	 JzUEyVr/q1VFA==
Message-ID: <sashiko-outbox-293610@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] RDMA/cma: Include netns in the neighbour update
 lookup key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261231.bug106.v2.signoff.16953b7f5bffe8db@jaeyeong.cc>
References: <20261227.bug106.4c8b28e70acffb41@jaeyeong.cc>
 <20261231.bug106.v2.signoff.16953b7f5bffe8db@jaeyeong.cc>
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
Date: Thu, 31 Dec 2026 05:21:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/cma: data race using dev_net() in
  cma_netevent_callback()
--

commit 925842aa8e70e42949ae729a5a9e98e9e6e06d2f
Author: Jaeyeong Lee <lee@jaeyeong.cc>

RDMA/cma: Include netns in the neighbour update lookup key

This commit adds the network namespace cookie to the id_table rb-tree key
so that neighbour updates only match RDMA CM IDs in the same network
namespace.

> diff --git a/drivers/infiniband/core/cma.c b/drivers/infiniband/core/cma.c
> index a8723848dc839..acfe6e1e5149a 100644
> --- a/drivers/infiniband/core/cma.c
> +++ b/drivers/infiniband/core/cma.c

[ ... ]

> @@ -5253,14 +5260,16 @@ static int cma_netevent_callback(struct notifier_=
block *self,
> =20
>  		neigh_sock_6.sin6_family =3D AF_INET6;
>  		neigh_sock_6.sin6_addr =3D *(struct in6_addr *)neigh->primary_key;
> -		ips_node =3D node_from_ndev_ip(&id_table, neigh->dev->ifindex,
> +		ips_node =3D node_from_ndev_ip(&id_table, dev_net(neigh->dev),
> +					     neigh->dev->ifindex,
>  					     (struct sockaddr *)&neigh_sock_6);
>  	} else if (neigh->tbl->family =3D=3D AF_INET) {
>  		struct sockaddr_in neigh_sock_4;
> =20
>  		neigh_sock_4.sin_family =3D AF_INET;
>  		neigh_sock_4.sin_addr.s_addr =3D *(__be32 *)(neigh->primary_key);
> -		ips_node =3D node_from_ndev_ip(&id_table, neigh->dev->ifindex,
> +		ips_node =3D node_from_ndev_ip(&id_table, dev_net(neigh->dev),
> +					     neigh->dev->ifindex,
>  					     (struct sockaddr *)&neigh_sock_4);
>  	} else
>  		goto out;

[Severity: Medium]
Can calling dev_net(neigh->dev) here race with a concurrent network
namespace change?

cma_netevent_callback() runs from call_netevent_notifiers() under
rcu_read_lock(), without RTNL or netdev_lock(neigh->dev).  A device
moving namespaces updates dev->nd_net via rcu_assign_pointer() without
waiting for existing neighbour references to drop:

CPU0                              CPU1
__neigh_update()                  __dev_change_net_namespace()
  call_netevent_notifiers()         neigh_flush_one()
    cma_netevent_callback()         netdev_lock(dev)
      dev_net(neigh->dev)           dev_net_set(dev, net)  <-- data race

dev_net() calls read_pnet(), emitting a plain load without RCU dependency
ordering.  If node_from_ndev_ip() and compare_netdev_and_ip() are inlined,
dev->nd_net can be reloaded mid-traversal, causing inconsistent net_cookie
comparisons during the rb-tree lookup and a KCSAN data race.

Using dev_net_rcu(neigh->dev) (as __neigh_notify() does) and reading
neigh->dev->ifindex with READ_ONCE() into locals before calling
node_from_ndev_ip() would avoid the race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231.bug106.v2.=
signoff.16953b7f5bffe8db@jaeyeong.cc?part=3D1
