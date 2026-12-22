Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797912416;
	b=sXTUxto9i7JKKaw3kLm11BihG2jMcj0VYUkDVnwPju4ewA7KOl5Pl3q2c0pzL8j2rUuj
	 ZiWrM9NCY9zIBg5MmMgVCq5ZlpfBHdDfhUV9IrzfcIgFLRPBIwLpVK/AuOjtI7Jow3F10
	 v+LzlvPcgpVpruW6Lpg0wQGgMkM1PxhYp0prSu1A5ilWSDXqBlvSvvs2DIsRW/s4UghRl
	 cPnQcASr+t2zrST1ZW+6KV53t+r+FXxe8y6gVdaLfeE0g6HxhrtixI8srek5Jie/LdzjR
	 YGQBtWX/fyghJ2+ymSqfEkvFVbdt64zjth1pLgojzDeKsfJOAtJtGeUbHpmAsV9ZwPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797912416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WCYZWi71A/kR2mvhMNLlbrLu5LJziQ9xS+Zy/zZtoyA=;
	b=gfVthe74nY1oZfgONDnuLY/GwJZLzjL9aE5Z7li7zrYcreatiXIcbc12VBw0IUNrB3ZR
	 lmFWlyhJg2cqwTLKlO+Dj4EPa1XSL327U914bx5hc6JHM4SjGniTgMpCf9gYBTybCp5/q
	 fJTKmYdrOTxgrg+D1CXdSfqz9A2oCj1S976yXC8EPjIUtinj56ZuNHTsqhkw8diT3ATpV
	 KF54dbvwQo2RiTal+6nZ08ovZ20k2Ex25y2MUQqVfu/kOIpfwVEnF+judOxKxyaEkegiy
	 E9tbUeK35kbhNYRkM+b6gGLhvwTCPdWPWgcZF+lDducrNPQyCdcnHcLNg4iuxAlgBBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeSOpr6l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E452606A68D
	for <linux-rdma@vger.kernel.org>; Tue, 22 Dec 2026 04:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KeSOpr6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419EB1F000D9;
	Tue, 22 Dec 2026 04:06:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797912416;
	bh=WCYZWi71A/kR2mvhMNLlbrLu5LJziQ9xS+Zy/zZtoyA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KeSOpr6ls4mPtX+QA/twuKzi7oYlGJFxcV9072/5rasFra+E6d96h7a3FLNBBw2gd
	 rjPGpEMTlp6aT+re5C2nyLPQ8gOwW96/FXSrXb3xSp0LMMKhORn4KWwNHdnsU/BkP5
	 8tQH1ldy8XlPQihNmnZEgXPkNkOWH3cYwwiU6CgediZbFx9dqgsASJQ/oAC2qbjTVP
	 W2VZw4oU1XKoYXMyP846aeSaYEtpBaLHTVBcV7KjdvHc0EO47keGXU2Huw69x7aiks
	 e0mOcrWhjKzziE4MkWOuUrWXE1KWcBgIu3WsS8quPmQ+bjsfAbp4ehm4p1j8WL2sxa
	 XwAG25Dvd8H3A==
Message-ID: <sashiko-outbox-283752@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v3] RDMA/core: Use the local IPv4 address for
 RoCE GIDs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261222035633.12707-1-evanfengff@gmail.com>
References: <20261222035633.12707-1-evanfengff@gmail.com>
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
Date: Tue, 22 Dec 2026 04:06:55 +0000

> roce_gid_mgmt takes the IPv4 address of a GID from ifa_address.  For
> an address with a peer address, ifa_address is the peer and ifa_local
> is the address of the interface:
>=20
>   # ip addr add 10.9.0.1 peer 10.9.0.2 dev veth0
>   # cat /sys/class/infiniband/rxe0/ports/1/gids/1
>   0000:0000:0000:0000:0000:ffff:0a09:0002
>=20
> The GID table then holds the address of the other host and not the
> local one.  rdma_bind_addr() to the local address fails with -ENODEV
> and rdma_resolve_addr() ends in RDMA_CM_EVENT_ADDR_ERROR.
>=20
> Use ifa_local, both when the addresses of a net device are listed and
> when an address is added or removed.  Without a peer address the two
> fields are equal.
>=20
> Several addresses of a net device can have the same local address:
> 10.9.0.1/24 and 10.9.0.1/16, and now also 10.9.0.1/24 and 10.9.0.1
> peer 10.9.0.2.  They share one GID, and removing one of them deleted
> it.  Keep the GID until the last of them is removed.  The other
> addresses are looked at only on Ethernet devices, the only ones that
> get these GIDs, and not while the whole in_device is destroyed, when
> every address is removed.
>=20
> Fixes: 03db3a2d81e6 ("IB/core: Add RoCE GID table management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yifan Feng <evanfengff@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222035633.1270=
7-1-evanfengff@gmail.com?part=3D1
