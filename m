Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209652;
	b=CeWsp8dq9l9xncX2HBY/PUl5AFtOQh2ZdO9AiFEHsBRLRg1AfGgNhDrKYGzCsdSyxs44
	 /ZauWvCn7iYFLoucdoMfFrlUohG3HMu/dGCdG0zOYZ5UIXATw/j47Xk2W5y4aB8Dzx0ry
	 cQMY7X8WdtCROViUzggd2nzJgeZunHDDE0wty5xE9R5aJHh4Jpw7vur512djXqgtRol4M
	 16SI/g0/QkE7vPUpIxeEascq2JV3ukIOOHTE3QN2hIVOReKuSKZpVPFPrH0RiPeVo/oWR
	 hIjttYQ+yeckmfdYwXNUbEmko8YraBPIaWWIUVgvsc3c0nA6vHwgfpPg97lGCMA0gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209652;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=NwcPBCcIee1WrQRnwTkXWkJZ4+zViP9EFdRczxxN8l4=;
	b=sAjNoBd/eipXUikX4NeGY7vUI3k/LL6AdiLDJ+sI9nkzseQZAkCnaUjjuTuuqGtNqf2u
	 +Bxi1KYd2lFNCkx6SKgCPzvpwsyzz0MgYDxWfdXa1EOxM5syFzdwBIK4RHP94/F/5CWRQ
	 OdLbtWSOSD0K6OOJMwXL6GNK97cVxeDR1+/Qfszcl0ZAjGEYn0ykH6lwiTc6Y7/JsABl/
	 7aJrlxFFVjdimYVkdbBeuEW5HWMrb/3ti4FzUVkIUwxqO/RGz/JnydgRnMmA9hpDB+Js2
	 zPasi00Upojdz8VdfbLANPPBcYk+phZQ2q4EWfVvMzNSOOz/pcVC/GlDBHTTYxuD+Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IApD2b0r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61156606A31A
	for <linux-rdma@vger.kernel.org>; Wed,  2 Dec 2026 11:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IApD2b0r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEF8D1F00896;
	Wed,  2 Dec 2026 11:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209651;
	bh=NwcPBCcIee1WrQRnwTkXWkJZ4+zViP9EFdRczxxN8l4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IApD2b0rBg0N3h8M5PmrENIXCkz8Pw08e0FqPnNLPWUT9TYLFaRVpi4i9SAZVN3Cz
	 Tk55Ie8kzxf7yMkkHnkuxN8pplt9aHTRiYv5PEs2qMIFGSSQU/cYbxytHYgUUnfz0G
	 /pTf8wqm0p2kU3lffNixsACzY/daynPgvzQHTeXqhmMWLqhbRa8sXQlvLAF9RppXLE
	 E81zWwTRMff2E7ulwWWEpfjuiC7AhFUTC30Nwd8wFoMAGLYQ1C9f8wNHJrnR0P+JAQ
	 7TL+yY7s5TQlQvsetnWGDq17U3OrzMsfjDmpn2xQAv33sqZbU6svJPYMBvGM2HC3wj
	 4tCH4FHvXOQ4g==
Message-ID: <sashiko-outbox-245566@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/usnic: drop redundant kobject_get() in
 usnic_ib_sysfs_register_usdev()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ziheng Wei" <zihengw03@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261202110328.1641413-1-zihengw03@163.com>
References: <20261202110328.1641413-1-zihengw03@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 11:07:31 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> usnic_ib_sysfs_register_usdev() takes an explicit reference on
> &us_ibdev->ib_dev.dev.kobj before calling kobject_create_and_add("qpn",
> &us_ibdev->ib_dev.dev.kobj). However, kobject_create_and_add() already
> takes a reference on the parent kobject (and releases it when qpn_kobj is
> cleaned up), while usnic_ib_sysfs_unregister_usdev() only calls
> kobject_put(us_ibdev->qpn_kobj). The extra reference on
> &us_ibdev->ib_dev.dev.kobj is therefore leaked on every successful
> registration, preventing ib_dev release on unregister.
>=20
> Remove the redundant kobject_get() and its error-path kobject_put().
>=20
> Found by LLM-assisted static analysis. Compile-tested on x86_64.
>=20
> Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ziheng Wei <zihengw03@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202110328.1641=
413-1-zihengw03@163.com?part=3D1
