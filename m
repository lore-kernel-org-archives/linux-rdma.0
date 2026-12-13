Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797148416;
	b=SEi+BWLgumxx+vDHRiOAjoF1ikvnObs11DwJc5v7SKRdK0/n0eAycag66060Xkjdjdh3
	 2ryBm5d0j/levol6HLawUMlQknet4Ov5r4dUrcb5T95GxUbrSeG9/QR3J1Qjixetx4JVR
	 LKD0xncVs9NXBNOsKv4gZpave+U8UiGa0kYbKIO3OkPIKatuSxW0m0uPU92DEdbdQKOMl
	 FVlCWyw1HW6R4vQItTGtnh96jrpQtmCc6L/r6VWWxHkmEaifqII1Pj6MWnf3dXMn+8WAY
	 ZQ8b6IxXoUSZ2zbgfcwMXHuKDrTnivONJxyz6kWlyOVxabZ4xWcm944AS1EGXnu5EEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797148416;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k63qHoWCnQMssKG8k2txyhkSAavWyI8Rv368nrKWSFo=;
	b=Ow3WTNoPJQrZlfTQt0Wag1rSC9DKtfhZ6nCYGnB/r6p1Ez90ae6xHx96zVwlHVOS4SC5
	 uoRXsz4K/+SDrbQUE0J98KdZQZVztcWnsEHoJZQkjlm90X+tVyPS+aeeMXP1Wqs8BUfBC
	 Hx8EjHazyGBoZcW6U6ysBVRWNWD7LaWqwETAWfGCWnDF1Ei2oTixuW7ob21rU5Zk47SZQ
	 zRmNvPo/umGsaT+bWQoLdV6Gp3jFrSau0L2Qe/Pc7MrDEGLeCL0/mV7brctA2b2rfwnDW
	 rTXqJmu6jWMGJpYVzOs/aI2BUzHzal/duQl/mUG3JZrU8fbualPqxYJ+PyyOGNmqloA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbL7GO9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD71606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 07:53:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FbL7GO9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 104A81F01562;
	Sun, 13 Dec 2026 07:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797148416;
	bh=k63qHoWCnQMssKG8k2txyhkSAavWyI8Rv368nrKWSFo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FbL7GO9Yx3Zgme4B/WsVVHpnirqgUl434AG2Ee/ZtlAqs+ypeXF0OaRd8nik8+MvD
	 MgLa7QiK3WlhQRD0FvUuIX81bQ2g8h0gLZuj+wtzNXA/5z3ngZZwduLj1lIIwt77Q1
	 YvVL4LfV9Af4+uEwgOpyyCRsH5rkex/FY0jFREneMpCL/qOFglvX9jDyocwa2HVZuL
	 kXRrobghnqW9LaH7qYDZrH1gEVoCeFGHOgUxrEZoD0J7qVh3Gi5hmNW+GZLyN1yCqz
	 mHwTZ90TRn8ZvtZYObjzI3oUDa5/sqsVz6HRn1g1s0uPfaJJCCBA0SWEd5/LVecB0O
	 r5zpi7poRhq7w==
Message-ID: <sashiko-outbox-266394@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/mthca: Release AV entry when host memory
 allocation fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yi Lu" <cod2643377464@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261213074643.395-1-cod2643377464@163.com>
References: <20261213074643.395-1-cod2643377464@163.com>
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
Date: Sun, 13 Dec 2026 07:53:35 +0000

> From: Yi Lu <amatri@whu.edu.cn>
>=20
> On non-memfree HCAs with visible DDR, mthca_create_ah() allocates an
> on-HCA address vector slot (index) from dev->av_table.alloc via
> mthca_alloc() and then allocates a temporary host buffer via
> kmalloc_obj(*av, GFP_ATOMIC).
>=20
> If kmalloc_obj() fails, execution jumps to on_hca_fail to fall back to
> dev->av_table.pool (MTHCA_AH_PCI_POOL) without returning index to
> dev->av_table.alloc. Because ah->type remains MTHCA_AH_PCI_POOL,
> mthca_destroy_ah() only frees from the DMA pool, permanently leaking the
> on-HCA AV table entry until the table is exhausted.
>=20
> Free index with mthca_free() before jumping to on_hca_fail, matching
> mthca_destroy_ah(). mthca_free() acquires its own irqsave spinlock and
> is safe in atomic context.
>=20
> Found by static analysis and compile-tested on x86_64 with
> CONFIG_INFINIBAND=3Dm and CONFIG_INFINIBAND_MTHCA=3Dm.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213074643.395-=
1-cod2643377464@163.com?part=3D1
