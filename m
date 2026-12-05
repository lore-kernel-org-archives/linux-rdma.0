Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796514233;
	b=UtETfzaKYCCqb7VZOXj9F1+ZRKWDAwatZLj/IvdYA1Mpc1i5NA9gc67XWUskn4iLyzZd
	 BFSZGQIOKB6cmL0ABb8ZXXqPdoIWe39HEHFrr0/Ot5WHBGeQqLSQtPJbpJ4WD4AUnVYRW
	 ckgKWFJOFebtc0zuA62Os0DihM3UgC0cUStUNef4e25wVljl6NtH+8SPgBxcecKo1+kxN
	 oFVvcflcCdLPGkDKgNRW3OAd/ClBVO+c4PQGPfNa4GhEdBBhs6/pw7sOBZRJ5DmF6zqmp
	 wYsY5igNGrli6o1C9pWMenusfewAzcCiclMiEFIIFPVYTDYeEdv0Z7rfQpWUU7CRn/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796514233;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uq9XEs69OAiPGXGUCjMdFd+zd2b7E3GMj/WrWRr0f+o=;
	b=ZJpgGKksERlHxBuiEu+xihqhKSVyTZ5D0KbSUbMhwmyzzMQBnwRUHZ2OUdw4a0cUWxJX
	 skOIlemVnoEohABoY/7cHP3zHCRR9wkEdR0tr9uBbBDAuYVA+2diG7lf2tQaUqjjVtqVb
	 CsmLJbu3DB44Y8v0uAEAQoS1KahlXNu0UdLx1S4NgL9DtMnVcaHlhkVJi2RKlkI63OTVI
	 eV+zXPuT7NuHz+CR04300LC2qooxz5TPJwUYx3RPA3lVOnxycoJwN4W6xOXtMEy7W5RRc
	 KPIFULgkrMTKoAsZtZMSMdgKGAM+Ya5APek6gwTmFVAHdgcv+ZC+Oiye/e0E2k1qabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ev2MwrbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2FA606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 23:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ev2MwrbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D6F01F0092B;
	Sat,  5 Dec 2026 23:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796514233;
	bh=uq9XEs69OAiPGXGUCjMdFd+zd2b7E3GMj/WrWRr0f+o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ev2MwrbBVcUBzSIHNKy44L5JKFIL0Ys8shvTX1YeiYvZqx+Hfm31jDw6sT9PC+uEZ
	 RKXsv5A7lzUgO8Hm/2xtr/R2GvWxy0jWS34ypWWhXIDPj/KPfyx5+pLgWZtgAyCRF2
	 Vl1MQOicADTyonLxJ/Rr5cWEiRaN7LLCxLuuBwytQe2zduDtRtX4shnVTuAGngjxr8
	 cuibAKpsmC4eKJF83kKYdB7BwYaG/09JqJY9bYG5C4VmMLxu7MwG1cwdVa7Tw24DLs
	 bavkcwghbL1h5QtyRmWr0moQRvVRsY+5DyxdJ+5V4AYJOIiszx8rPp53NglFrJQyVm
	 fC65HLmhgfizg==
Message-ID: <sashiko-outbox-251998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v3] RDMA/siw: Fix overflow in inline SGE
 length check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261205233234.56335-1-bugs@stellman-greene.com>
References: <20261205233234.56335-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 23:43:52 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

> From: Andrew Stellman <astellman@stellman-greene.com>
>=20
> siw_copy_inline_sgl() adds each u32 SGE length to the int running total
> 'bytes' before checking the total against SIW_MAX_INLINE, so lengths that
> add up to 2^32 or more can wrap the total to a small value, and memcpy()
> then copies the full SGE length into the inline area of the send queue
> entry. With inline SGE lengths of 16 and 0xfffffff8 from a kernel
> caller, siw_post_send() returns 0 and KASAN reports:
>=20
> [   45.087395] =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> [   45.087402] BUG: KASAN: vmalloc-out-of-bounds in siw_copy_inline_sgl.i=
sra.0+0xdc/0x1e0
> [   45.087432] Write of size 4294967288 at addr ffff800080069038 by task =
insmod/418
>=20
> [   45.087439] CPU: 4 UID: 0 PID: 418 Comm: insmod Tainted: G           O=
        7.4.0-rc5 #1 PREEMPT(full)
> [   45.087442] Tainted: [O]=3DOOT_MODULE
> [ ... ]
> OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.
>=20
> Fixes: 303ae1cdfdf7 ("rdma/siw: application interface")
> Suggested-by: Bernard Metzler <bernard.metzler@linux.dev>
> Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205233234.5633=
5-1-bugs@stellman-greene.com?part=3D1
