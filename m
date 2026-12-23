Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985285;
	b=GKK2RfkJqXsnLKxkhFwCfCAzr3JzI5aTGwxVDZiIiVgxPrOL6HaAxc1DDehJLN3kVw7V
	 3ng/oZ8Rh1Rai8o9dCxprs4fMAC5I6ovhndNldmU3pS2oy+ndY9/gPFP6g1MImF9uFiAt
	 pBR31yx7WqgG5p1xp7eHJHjHjiTwoaF6K2El0ZYcyb8fOi9oA+LELNAQmTcoCUAL0NW4c
	 dpK4o7lCYMjZAqGtcsJRnsn3M2j9W/wUWWRZ0jGNePEFVpy+XvsjDvrXx5f6RqfLAMI0Q
	 AJLKLq/Jwx6OgS4WYKkljkwqs9fmsmibD1HNg4io5j1Yt6TjtLm3Aq8Bw1GK6n4h+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985285;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FypWg2pR5JgxXSQ2H33Tz3FCFlkqgsXzcrtHFNQIyZA=;
	b=WJwanvwF1ukJqmPd4ilZKYDG+PbnN+2+Tj/SaMxCNIDD0T9Po2IFxGbrDPYktF4zL3Tq
	 Qx11/OajRXrlujR9vDxENg/oe65nv1Q7IqdplftNK+cXp9idPzsyQ99Llefpt/aR6w6WT
	 jmcezVhsH43HK2s25y1qhGjjNAjeWvChpB4bZLtJSWS5vjXYvSSuyg8ZyuqjjWK7K/6JT
	 h7JEssDRxultlOFTsrEMylNIPYMkEruO7ikxU0tZ9CBbb4qpMZzKfYow+XdakE80L6JgU
	 iBW55GAThoTVAAP8HCGvuzCfvPEey9HYpGLBDOZX5Y0Rk9Kxzysdf2cEeJ2X75ThvDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NZ35dM/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58167606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 00:21:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZ35dM/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 20F911F000D9;
	Wed, 23 Dec 2026 00:21:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985285;
	bh=FypWg2pR5JgxXSQ2H33Tz3FCFlkqgsXzcrtHFNQIyZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NZ35dM/1J6Ea7uB20w8fdt4bvr1nGPwHhRrXvuhy28+1Nm54iHdnOQe7iRXBv9+z8
	 RB7Fdm2/EZxxeDMab3qFkzjFd2M0JoRDM+prBoxx3myak/nReedoIC8n8BkqbcWD3i
	 dTzTenJjEjv4jMiPYW0hz7cZSc8v+zE9vU41Osd4sS0WBdikgnmulrB1mXkY7thpLW
	 S6oN59F65/NRzXgnNSEkiLoZaQXR6p/Fx7p8MU7zVCDJ0k0lnGe+NKXg71q6g1HR7l
	 aOX0aS8pYKNolFf8w+TKLotc4fN+dVzD4MdchCJo8OrZNXkvxf4/ZPCM2vOvFHvpOk
	 M7SrjniwCCRSw==
Message-ID: <sashiko-outbox-285167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net: annotate data-races around dev->flags
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eren Chou" <manbing3@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261223001140.1940787-1-manbing3@gmail.com>
References: <20261223001140.1940787-1-manbing3@gmail.com>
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
Date: Wed, 23 Dec 2026 00:21:24 +0000

> syzbot/KCSAN reported a data-race between __dev_open() and
> is_eth_port_of_netdev_filter():
>=20
>   BUG: KCSAN: data-race in __dev_open / is_eth_port_of_netdev_filter
>=20
>   read-write to 0xffff8881178020b0 of 4 bytes by task 3644 on cpu 0:
>    __dev_open+0x354/0x550
>    __dev_change_flags+0x1c8/0x490
>    rtnl_configure_link+0x171/0x2a0
>    rtnl_newlink_create+0x219/0x4a0
>    rtnl_newlink+0x1255/0x1510
>    ...
>=20
>   read to 0xffff8881178020b0 of 4 bytes by task 12 on cpu 1:
>    is_eth_port_of_netdev_filter+0x8c/0x1b0
> [ ... ]
>=20
> Fixes: 238fdf48f2b5 ("IB/core: Add RoCE table bonding support")
> Reported-by: syzbot+d74535df2e7569594384@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd74535df2e7569594384
> Signed-off-by: Eren Chou <manbing3@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223001140.1940=
787-1-manbing3@gmail.com?part=3D1
