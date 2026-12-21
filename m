Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835355;
	b=4Ww3eRGAZ5rRjL/fNpPWAB2MjJpfnekmD1ontT1SbcPstzv/Orzy3dGT+H+6c2Oa9aO9
	 O0LBRhrF5IVABrK4I7DmGCx+KBN+RAho5E1ViB5/JNUGLeP5qm9GfL7iIB7HLkkdDQPme
	 oSk53A5+V/6GVsaMHDVsCqZ8XXdC28KXvn2H67vtacw6xhA/JM9ww6rMv5ejIh0K7mWlX
	 bSKUiVTFWMXEQ5a1BVY4hmPTgVVHml1mvnYsDzvrLXEb4SEOe4pGV3EdgdhNLtV1XhtS8
	 gRxS2vqLtuAugRX4WW5ZzowgL8XxmMO+/Mt7lQ6GeGP62Yne5417l6aPWif7r5M1D+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ya6Yhgl7R4aw+c4fkAQcBAiCBMMbK10l0ySwRKygkb8=;
	b=Df/Alv1qLfC2HUmSfhwQoo4+IRpRw5pg5iRHcFRuiPYa032e8i6I/bL4aIfP3rMhMhzW
	 Et0glIYS8CYAGSLkwf+PMtuv+WFUnLP8iw7M2+ED6KAn8RUyhCsEPf5IUp95LBuGxIRkL
	 u89ABRIJePL7HqkX5QL8IMk7U8r6bBufNutEVhEVSTOnF1H95R01h0uAE22qTPzDc6xV2
	 pH35vxAyTom/GnwwC4/i1Rkw0MxkVOPrAPiKemijKqHTeuVP3hSh596CUndVXgh0VDZXM
	 7tgJDogtWnNz0xFFiF/V20F2U/6JDYXbtHK95oxCuLiEZMfEVxeSRqKSOt/luhAXX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6l13Acv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD376606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 06:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6l13Acv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3F11F000D9;
	Mon, 21 Dec 2026 06:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835354;
	bh=ya6Yhgl7R4aw+c4fkAQcBAiCBMMbK10l0ySwRKygkb8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=B6l13AcvpK1YtuXlEpEKXd5cg6iXh5M3+nZ137Xd9wqkCv/EGTlflTg/vhPDEl4k+
	 Rel2IvcZu+eCkMDiMwDD7HxYQBSmLctSWX6xAaDXtmzgopM2baQP3Av7C1vzvAnq10
	 HCZza3gU4k/pAvBj5hmAc/i0L58Zc2fPVKbLUgtcnMj2LgFnaf9BZ9XUGmC4FRLPJt
	 YdzSVJQd4X5y0258bVHeonZ8UcHSPvsCy+jc5HVN7PybzCGd1T25bpbHXBcvBnEqdZ
	 zzbHkXrAblTsyTWB8Hgsh0xB9ae+THUHcn9dEp9eW7ppwELd945BzwBUUH8HZuYDJ/
	 E9fcRBluFxc3g==
Message-ID: <sashiko-outbox-281029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5: Fix uninitialized MNVDA buffers in
 total_vfs set and validate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221063655.2990359-1-tariqt@nvidia.com>
References: <20261221063655.2990359-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 06:42:34 +0000

> mlx5_devlink_total_vfs_set() and mlx5_devlink_total_vfs_validate() query
> the global PCI capabilities into an uninitialized on-stack buffer. The
> read helper sets only the type class, parameter index and length of the
> configuration item header, and the buffer is passed to the MNVDA access
> register as both the input and the output. The other header fields,
> e.g. access_mode, are sent to the FW with whatever was on the stack.
>=20
> Zero-initialize both buffers, as all the other MNVDA buffers in the file
> are.
>=20
> On ConnectX-7 the requests were seen to carry stale stack data, which
> can make the FW reject them, and this patch was verified to fix it.
>=20
> Fixes: a4c49611cf4f ("net/mlx5: Implement devlink total_vfs parameter")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221063655.2990=
359-1-tariqt@nvidia.com?part=3D1
