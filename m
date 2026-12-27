Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365793;
	b=iqyodSAgvjn7Geg6xvprwT4Q33Ob7p46jMeTZj2qZaacxg9CdotJDIDZ/ncL1q267xjr
	 xVHACWNpghFSgSgYKWjdMhY4vovNnQcPjWEVO6ODH2U7Jc2zvCyu/HYdwEPPQ+5sAyaLe
	 AqjypkqXXCjIaoUjTLCFa2tMPmQxa7DMP9Yl51OZEIM03wPrMEoXym1f3/Se/NUqMXzyV
	 wYC6JgrMLKaZXXkX++li992aInCr9QMoE7d8FUkkAuVzpMjfgECh0Oh0+PBeVc2DJrI0P
	 CJ4bPVnFFUqFB3fscBS4tmhVm7thl/TprUHuZP7WLEJz9XypgUmvwyN/gad3zmk8sOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365793;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eeVbxUiN/wGaBlLqWErsVMXF0Id73L3EsCCvhfan9Hg=;
	b=cptqMG4GHAWU3fL1tMD0d/bfOeeUKuERXoxVmwkMV6+uX98GJruYBxILu8olmihxJogy
	 qYNeRJe/sDIhgjq0+7qmx35QOsfrZjZUwzUsNO8u/WGOLuet60G0qjFLSkZEIRzzADN9c
	 Nln1oSCoDnH1MJ9BBkSDtuw4zUbXXBbQWQbwoRO/oZ+OmzLzq85ZidP/H0WlmejHtcqQ8
	 x/lmI02c2TlW/050RE3v8W+kZ0/EpCttLGNq2B+4Ob9s9oCU1UALm+CJHe3y2l3ZWmQXt
	 5N4c0I2OHSYNpcjwmcAG71r8sV95Unt1g9WZda1ypAFydvGxc5j10fUXvDzHOpOFrkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsUhHqyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E2C606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 10:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsUhHqyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B99171F000D9;
	Sun, 27 Dec 2026 10:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798365792;
	bh=eeVbxUiN/wGaBlLqWErsVMXF0Id73L3EsCCvhfan9Hg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WsUhHqyRyvFNT7YpAJ2rrfsx0H8/4Esj7lb9P5qw/S00VHQl4fEAhoqo9YHWPbiw2
	 7aiOM+uzt20+28WWqCK0XZqwE5yQIjoYFe1I/q4GPHkBNPzp43XvtDSWH4dN8mBtTQ
	 ry5yQR3Bgny97ZKZi1o3wgMD32BK3m2r/RJvyURgclBHl2roUVczsJsy13X4Y/pNX6
	 4Ujb0041BjQLYbxE1Fmt8gL93D9ukRlRa/PRDkUN5HRiwzJ2/hYg2aXMDCi6n+X0HU
	 tr55PUE6XdxCHqvkmC8WnleUDa+clamh3ZyTVATu7nFm3yVEaErTTrv0jYU6bLPZ50
	 TwoT6OCb1xBPA==
Message-ID: <sashiko-outbox-289516@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/nldev: avoid NULL netdev deref in monitor error
 logs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261227095433.1926044-1-zihengw03@163.com>
References: <20261227095433.1926044-1-zihengw03@163.com>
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
Date: Sun, 27 Dec 2026 10:03:12 +0000

> rdma_nl_notify_err_msg() looks up the netdevice for attach and
> rename monitor events and prints netdev->ifindex without checking
> the pointer. ib_device_get_netdev() returns NULL when the port has
> no associated netdev or port_data is missing. The sibling helpers
> fill_mon_netdev_rename() and fill_mon_netdev_association() already
> handle a NULL netdev.
>=20
> rdma_nl_notify_event() calls this helper from its err_free path
> when filling the message or rdma_nl_multicast() fails (excluding
> -ESRCH, for example -ENOBUFS when a listener sets
> NETLINK_BROADCAST_ERROR). Because the helper re-looks up the
> netdev without holding it across the notification, a concurrent
> detach can leave it NULL and crash the kernel.
>=20
> Skip the ifindex print and dev_put() when the lookup returns NULL,
> and log the port number only.
>=20
> Found by LLM-assisted static analysis.
> Compile-tested with W=3D1 on x86_64. QEMU KASAN+lockdep A/B directly
> called rdma_nl_notify_event() on a synthetic unregistered dummy
> ib_device (port_data=3DNULL so ib_device_get_netdev() returned NULL)
> and used a kretprobe to force rdma_nl_multicast() to -ENOMEM; the
> unpatched kernel oopsed and the patched kernel returned cleanly.
> Not tested on real hardware.
>=20
> Fixes: 9cbed5aab5ae ("RDMA/nldev: Add support for RDMA monitoring")
> Fixes: 7566752e4d7d ("RDMA/nldev: Add IB device and net device rename eve=
nts")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227095433.1926=
044-1-zihengw03@163.com?part=3D1
