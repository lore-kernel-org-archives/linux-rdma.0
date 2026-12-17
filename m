Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546385;
	b=Yztdbr2xgUPXvYlqA01DBpD8HxIZu2zyhPwmCFEKgkKYqbrFPrbNBhMj31sYIJWpYXA0
	 gHk8Hx+O/XF+sLN5JvSK4W842JLg9PBe0StZ+bouNC6pPHYupLFHjglEzbG15cYsZKzjj
	 TkoMyqP9pB4GOXoTKD4jdVLdJRWNIi7AofPQuC1d+tKzov12+NLRybOkGlxmavRjfjNjc
	 gLF8SiVTrgiYV84pDVJXVF6ewQflMS8LiJc4473zM2OdH5rE97CAqkJAXzMB2Ifm+tY4h
	 V85/fwvbD4zHz9VBEmF+tJtvpHDotEdrnDdtR8OPl3HATKnlvCBD2D+iqbNxDFXABXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=17c8wTZEDj5Zzn72iykigFsDGQI/WJlYPkLoC+6IXXY=;
	b=UjfK60ZR7ih5NWHw8t4ONU4eSXYzKkmD+JRmU66+gQrNzgcuNWeaORUSlxwRhT9QUtaR
	 duAM2mE55Ua4nGzYHTCy6c+WTkYFx2dKdt6t+RuDechCI2TaNWEfeqsBCTYmuMFXp1ZVC
	 q7c2chq1U8gcuGVJ+yW/TmLIV/HH78zq5dPR0EKr+NPBav0+MmsfIUP+WM4T71y1r5gss
	 FAWix87/ptNohr+3h49kOYzjt00v/BfuRu0DcHtOQ/mRnBV9gsnK4cijJvdIU+HWcjlna
	 n5oZHIGxiljoHmcMA7qj2tLBIPrvqQHVrqIxUq7prSCEKNZ8ZCiqTV51xE4146nytKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr+mNL2i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAAE5606A329
	for <linux-rdma@vger.kernel.org>; Thu, 17 Dec 2026 22:26:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gr+mNL2i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751D51F000DA;
	Thu, 17 Dec 2026 22:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797546385;
	bh=17c8wTZEDj5Zzn72iykigFsDGQI/WJlYPkLoC+6IXXY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gr+mNL2i/9SLRQDKqItvSrF7iovWWjBch6hUXDnVRpGOIHiykVHNubiMAaAjRFq7l
	 XhYc590M5ThDjky+bhbsACS0c8pYunzCuMoXO6HkXGCfdJiQpNrsv+BTVgqTmNM2Qg
	 PQGnH+/QO2kQWY3kGjmYfchwZzys6n5aVpsmXZszypSBzVNtdc2OVE+WPHCJdIsKMD
	 +y9qp1z+W4ZpDRqN5sRx1hzAvKlnCV2VyNPVJntMxHaPyB4msNdYvduxptdj/zZrzm
	 T+EY1Fu7rFIQoKRk1cNQVaifV02EfrCKmhWs4HGm9ctMQY4qZ3U/0LJJE75fyTyFit
	 icpWYoPQgrIig==
Message-ID: <sashiko-outbox-276323@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc v2] RDMA/ipoib: Check that a new child's parent
 is an IPoIB device
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <z2ad0nam@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261217221656.129049-1-z2ad0nam@gmail.com>
References: <20261217125121.GW32164@unreal>
 <20261217221656.129049-1-z2ad0nam@gmail.com>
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
Date: Thu, 17 Dec 2026 22:26:25 +0000

> ipoib_new_child_link() only checks that the IFLA_LINK device has type
> ARPHRD_INFINIBAND before it treats the device's private data as struct
> ipoib_dev_priv. The type alone does not identify an IPoIB device: a TUN
> device can be given any link type with TUNSETLINK, and a bonding master
> takes the type of its slaves.
>=20
> An unprivileged user can create a TUN device in a new user and network
> namespace, set its type to ARPHRD_INFINIBAND and request an "ipoib" link
> on top of it; rtnetlink loads ib_ipoib on demand for that. ipoib_priv()
> then returns a pointer read from the TUN device's private data, and the
> ca and port fields behind it are passed to ipoib_intf_init(). On
> mainline at commit 36727e33dc6a ("myri10ge: fix arm64 build error"),
> with KASAN and run as uid 1000, this ends in a general protection fault
> in rdma_init_netdev():
>=20
> [ ... ]
> real IPoIB parent was not tested.
>=20
> Fixes: 9baa0b036410 ("IB/ipoib: Add rtnl_link_ops support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217221656.1290=
49-1-z2ad0nam@gmail.com?part=3D1
