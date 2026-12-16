Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455108;
	b=eHGU2nQRTrUQ827OeqgNFPruKe5btu1cQx2XkIUuYKEnra9vJSlbIGXzywGg/ROWOql4
	 VTG56WAyPho+C8H4IeyfjcUwYgndqp5LiSK4aAohr7zHdBqXrh51eJ4n/vdeVbyiKaDTi
	 sQ/fghQthKkQxJwm7yaJBYFa02quDAxAPIhxMG+TVjczS3FrHQsxKPHlhencIC6Ndv8pK
	 jCpZH584YPo1z9Uzr6E6vlZShie7FfJzH4uv1v1re4XXLI41TGUGv7v2eFLCfOunYITU3
	 B0mM3vEmKmpUSpg2JIRl99YqRRFQV/N1OoG2g+8QbDGjkAwUYFXIlLnXSyDeJWOWBTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455108;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lQ4QXtwqgdt7zKh40EF8NM82RXMXBiIH/x+dlWsAav4=;
	b=4inqk61RxzY7jF5Eraraw8krCI3sDNNaVxntWYgRWqAieLhlyFLkKTQFujpYrqCdEKKt
	 a0QcBp5WugguDPSy/h968m98SOBu6RxaVzyEXaYDAlGrZmCYdNP3i5KPgNCxgWvqIeVnX
	 8j68NTCGYXWw6MMWKR9Eg5v2+2e/IrItB4KDz2SUpt3Iyqc462yCPXauFozh7mnSrH8xJ
	 +n4zd2PBbGxEnepk+zOjkgZNJ9ONCidAj4RH+uhvWGR83ckgLcuBdEuCzR3wxfnYIjOs8
	 wqf574pQte5TtuiBAHFEwW/PEvxyYmUzrSYOPkjVox/iWGL9u+nUp8e5LT6j/MN2ISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgxiECH3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1BD606D9D2
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 21:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KgxiECH3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 085F41F00936;
	Wed, 16 Dec 2026 21:05:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797455108;
	bh=lQ4QXtwqgdt7zKh40EF8NM82RXMXBiIH/x+dlWsAav4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KgxiECH337LJh5fjp3UP6RZu/BD8WbI/zWRjUS2T917mYtbiDRDO7jH31fEGZ+Utd
	 J7/lC+FIjfnUOJrpV4XB/2T12W7bdvguC1ANZqAyeMwyTmj5AF62ziXz3cspTm4ng2
	 AArOBa7emC6qgfuxymKCfvMTLhxYD2iKNR2ob1FWezhRSrcsfNzdExgeA/tpibDAW7
	 +hKxiWI+dj8grmfHW852pJzUfwseG9WjMYXmCUFNpW5uzFj6OckajVwlUa/ht6oACt
	 gOHBm4ll3OzRQN/Zo78ElAKPpuvtOLBtigfESyNsqyk3tnoDogSPfsgXUmhSfdUfmb
	 Yh975yqVDfiOQ==
Message-ID: <sashiko-outbox-273881@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/core: Use the local IPv4 address for
 RoCE GIDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216205405.60391-1-evanfengff@gmail.com>
References: <20261216205405.60391-1-evanfengff@gmail.com>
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
Date: Wed, 16 Dec 2026 21:05:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] RDMA/core: O(N^2) RTNL stall in inetaddr_event() during
  inetdev_destroy()
--

commit d20b3c3b434434cbd8c12e40bf7f352141ad1262
Author: Yifan Feng <evanfengff@gmail.com>

RDMA/core: Use the local IPv4 address for RoCE GIDs

This commit switches RoCE GID management to use ifa_local instead of
ifa_address, and skips deleting a GID on NETDEV_DOWN while another
address on the same net device still shares that local address.

> diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband=
/core/roce_gid_mgmt.c
> index 59a504b648d5d..b57337541b355 100644
> --- a/drivers/infiniband/core/roce_gid_mgmt.c
> +++ b/drivers/infiniband/core/roce_gid_mgmt.c

[ ... ]

> @@ -921,9 +921,17 @@ static int inetaddr_event(struct notifier_block *thi=
s, unsigned long event,
>  	struct sockaddr_in	in;
>  	struct net_device	*ndev;
>  	struct in_ifaddr	*ifa =3D ptr;
> +	struct in_ifaddr	*other;
> +
> +	if (event =3D=3D NETDEV_DOWN) {
> +		in_dev_for_each_ifa_rtnl(other, ifa->ifa_dev) {
> +			if (other->ifa_local =3D=3D ifa->ifa_local)
> +				return NOTIFY_DONE;
> +		}
> +	}
> =20
>  	in.sin_family =3D AF_INET;
> -	in.sin_addr.s_addr =3D ifa->ifa_address;
> +	in.sin_addr.s_addr =3D ifa->ifa_local;
>  	ndev =3D ifa->ifa_dev->dev;
> =20
>  	return addr_event(this, event, (struct sockaddr *)&in, ndev);

[Severity: High]
Can this loop turn inetdev_destroy() into an O(N^2) stall under the
global rtnl_lock()?

During interface or netns teardown, inetdev_destroy() sets
in_dev->dead =3D 1 and deletes all N entries in in_dev->ifa_list under
one rtnl_lock() hold, firing NETDEV_DOWN N times.  Walking the
remaining list on each event does N*(N-1)/2 iterations without yielding.

Because ib_core registers this notifier for all network namespaces, an
unprivileged user in a userns/netns can add tens of thousands of IPv4
addresses to a veth or loopback device and destroy it to stall
host-wide networking control-plane operations and trigger soft lockups.

The scan also runs on non-Ethernet devices like loopback and tunnels
even though addr_event() ignores ndev->type !=3D ARPHRD_ETHER.  Checking
ndev->type first and skipping the scan when ifa->ifa_dev->dead is set
(as __inet_del_ifa() and fib_del_ifaddr() do) would keep teardown O(N).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216205405.6039=
1-1-evanfengff@gmail.com?part=3D1
