Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393581;
	b=EF5Dyc1H9mjuhzFtBajm9XYQwkJI8cFfCTK86k39WFVaHnxQA36R3O7mf2qrHU8S72iJ
	 UOJKsX4dERy4x9yWZ1IHOKWS9qpccHMGJwHB8Nnjz/3zKMPWFMicIDMphYsUtGJJrAWrL
	 0OscVNdy0PRHzSclOsAMQovFnWNpjV0BFejMwBFvp//MWJ9CCsgYBpZ9yuZ5Oa5fqBBrk
	 HyZk+0nIoTLQpw13IEVclNzGhzw1ukGCduFWEyBFjA39pz+Eh+NWcZUORrCfknx7fZ8hr
	 uJ8KJQc7r6QbnyuB5+CtYDs37Vy+hTUw18hi8PPCrl0lPLPAB5PryWcnCEZ08tOaasg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393581;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BOGlheDen2dwlsfFHL2DbXy6n3S+k/kMYEfIVzX4e6A=;
	b=uNdObAKjzjGMsvNEhsqfRtbjnKKj5veodvKFf2naWxcWQuQP7ihTaImUPMy+JeyOqaPT
	 Aa8HSOI0HPQh7a0oW3ivR5nIvtIHC7PIkNjMMhdQgoe3oydG5d/QLPD+Fbl1UVMAqBpx+
	 J6rRgeI3SN7NqaBnoPYgkh72hxQTIq/Eu5ynjdw5cHlUFFQ6y5b9NQcpJj71Ey3YbREPw
	 DUbVHv0515nkfjUdveWhfjyWo08enR9Yut18bI14ORlgeOLJW4LglRSGGjfGb0BMUD0WY
	 GQ5ABP8k2gxoNv+9QWqGTHE086DDJ786F/3s4QBFrVIhSlfHvltKJGkIEzd9M5jh5fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOcwbMkX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24662606A31F
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 03:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aOcwbMkX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE8D91F00936;
	Wed, 16 Dec 2026 03:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393581;
	bh=BOGlheDen2dwlsfFHL2DbXy6n3S+k/kMYEfIVzX4e6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aOcwbMkXs+5pmA1q+vn8sINTyuo8B3yVyauOxuH/rvH3R5Jv48vrYivrluJc6i1mk
	 HBlR66LE5h1ZL1cq86ODg9hmeUYnIK8327hcWa97ktqM4AnLVYpHuUo+vGOjeSYlAa
	 CWXrhIBA6yKmj7mL/PO32WgfqjtDhov9aYZCf1PscqysePv5Z1Z42GrBVYTGoM8JS7
	 I0ZI8nj/LrAPyDeTuXWjLwX8vo7Rnbxx4hV8lM7hG3om6bcms+CODZrl3XtAKQkGTU
	 YPHJ2063sNa0T8vV/kPpxedSYPgzR6ziLsfPqZJ1h12IESRdk82lFJrfZt9nld7Ap0
	 WnMMevpygWo0Q==
Message-ID: <sashiko-outbox-272023@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/core: Use the local IPv4 address for
 RoCE GIDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216035309.96056-1-evanfengff@gmail.com>
References: <20261216035309.96056-1-evanfengff@gmail.com>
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
Date: Wed, 16 Dec 2026 03:59:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] RDMA/core: premature GID deletion in inetaddr_event() on
  shared ifa_local
--

commit bc8568f4b1cb0cd1a56d6c093ee53874edb384f4
Author: Yifan Feng <evanfengff@gmail.com>

RDMA/core: Use the local IPv4 address for RoCE GIDs

This commit switches roce_gid_mgmt from reading ifa_address to ifa_local
when enumerating IPv4 addresses on a net device and handling inetaddr
notifier events.

> diff --git a/drivers/infiniband/core/roce_gid_mgmt.c b/drivers/infiniband=
/core/roce_gid_mgmt.c
> index 4a2a4638b476a..a652879b7b26e 100644
> --- a/drivers/infiniband/core/roce_gid_mgmt.c
> +++ b/drivers/infiniband/core/roce_gid_mgmt.c

[ ... ]

> @@ -883,7 +883,7 @@ static int inetaddr_event(struct notifier_block *this=
, unsigned long event,
>  	struct in_ifaddr	*ifa =3D ptr;
> =20
>  	in.sin_family =3D AF_INET;
> -	in.sin_addr.s_addr =3D ifa->ifa_address;
> +	in.sin_addr.s_addr =3D ifa->ifa_local;
>  	ndev =3D ifa->ifa_dev->dev;
> =20
>  	return addr_event(this, event, (struct sockaddr *)&in, ndev);

[Severity: Medium]
Can removing a peer address now delete the active RoCE GID when another
address on the same interface shares ifa_local?

When an interface has both 10.9.0.1/24 and 10.9.0.1 peer 10.9.0.2/32,
__ib_cache_gid_add() ignores the duplicate GID without reference counting.
Deleting the peer entry sends NETDEV_DOWN for 10.9.0.1, so
_ib_cache_gid_del() removes the GID and rdma_bind_addr() fails with -ENODEV.

Previously, deleting the peer entry sent GID_DEL for 10.9.0.2 and left the
10.9.0.1 GID intact, so this is a regression for mixed regular and peer
configurations.

Since __inet_del_ifa() unlinks the deleted entry from in_dev->ifa_list
before calling inetaddr_chain, inetaddr_event() could skip queueing GID_DEL
on NETDEV_DOWN if another in_ifaddr on ifa->ifa_dev still matches
ifa->ifa_local.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216035309.9605=
6-1-evanfengff@gmail.com?part=3D1
