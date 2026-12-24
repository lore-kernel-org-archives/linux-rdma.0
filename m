Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117916;
	b=CfDjZDkOB9QpKz9QE8fRyVfFmzh29aG226gQknzdrHcfcH0+uUNFcUZAGX0Q6vUSKvw+
	 Fmd8CopN4+JiY0iT9Wmj7XKyuKNGabkLHaLIRwgRrpPXX/5aUzJ438F4ljgtzUzemnGCG
	 1/9K/YZQnMrpMLO1U9FH05e5Nl9FF04y+NwcKMHM6JWTMnzW81OPNeLXNRa+ucRPuw/Pk
	 nQiMfH+XWeBuni3JS/0NwQLph0POzzwHgqS8EGBMp4/npNSKHZl9zNaIk64yo/MfGQH7h
	 5BZdDbJb/8g1LyHcm0mYrYxv4WAxByaQgPOZqJX96oLHSyydl/M1Oyj5b5+UDG80jYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117916;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=THT2yUlpAPIwGtnC0fW9ozlYiLrGfVhPYLeFabcIYdk=;
	b=sPmvp1XXmseD6tIOR+Gv5OHpdEd+4DvFIikYafjFgtFLPWQi6PAcMZkh5Kvmb2rH2c/K
	 aKYcwSuBroIpRlHKD1IKHtjjq+uZmdTvZcPSnhazNJW0PEzPQy6EkhJxJHRNWH02C0EvK
	 pycz7Z3q/nSjrTSNILLqtolWuUh18R59EC+0hcq/gPNHUor1kq3mHCopyiDJY6kwmG1eO
	 RsBCFNbpwGTI6cvD/ATtcYuKW6WEY6gPvXV2vScv2vu9/l1eoCMQUsgjXTcpa6rIbIzZJ
	 aeCxqMf3ZCzsOfUqr9qNbTQoKWC2GWoTpKCLDwLD5R2iHwNjvj0ZdD20WBkNKqGke5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVw1NK0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 097E8606A31A
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 13:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WVw1NK0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 857151F000D9;
	Thu, 24 Dec 2026 13:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798117915;
	bh=THT2yUlpAPIwGtnC0fW9ozlYiLrGfVhPYLeFabcIYdk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WVw1NK0MSSkxIe20Rd9eTNLxsAKin4OQaz/cUzFzAiwIojreyrmfHFZKTaY8c7WOB
	 Ths6R3el4jQe/YBfaTBLieH2rlBAlmNsfOanie9tq+J97U1VCOfqggmzrfmpdHUM0P
	 fn3WLU2wNCSapHGPxkhgkM2hn18WzLMKDVcgGEGSAm/4ZXUMwOIzv5Xk7CCzW5yewd
	 PapQiRGd5I9RVmKK1STugmX5OJ5vsmzVkDBjH+gqMJgoMAA3txyY+61Go1UUHjcBV9
	 lQwn8iHWx/Se+49kVIhm+ys9paNr9pMQcuQzmUH7yXP3dD8PVW4mv38da2RWm0MTuT
	 uD9L2L1plBkCg==
Message-ID: <sashiko-outbox-287347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/rxe: fix rxe_mcg double destroy race in
 rxe_attach_mcast()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junwoong Doh" <jdoh.kernel@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
References: <20261224125932.2712512-1-jdoh.kernel@gmail.com>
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
Date: Thu, 24 Dec 2026 13:11:55 +0000

> Two threads can execute rxe_attach_mcast() concurrently on the same
> mcg object. If both of them fail in rxe_attach_mcg(), mcg->qp_num is never
> incremented and stays zero. Each thread then passes the
> atomic_read(&mcg->qp_num) =3D=3D 0 check and calls rxe_destroy_mcg().
>=20
> rxe_destroy_mcg() removes the mcg from the red-black tree and drops the
> tree's reference under mcg_lock. However, the function itself is called by
> each thread, without checking if the mcg is already removed by the other
> thread. This can trigger an over-put of the mcg's refcount, which can lead
> to a use-after-free bug.
>=20
> Reproduced under KASAN on QEMU with fault injection in rxe_attach_mcg():
>=20
>   BUG: KASAN: slab-use-after-free in refcount_warn_saturate+0xf0/0x110
>   Write of size 4 at addr ffff88802134d798 by task c2_race/9840
> [ ... ]
>   (RB_EMPTY_NODE).
>=20
> Fixes: 8a0a5fe0c462 ("RDMA/rxe: Replace pool key by rxe->mcg_tree")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224125932.2712=
512-1-jdoh.kernel@gmail.com?part=3D1
