Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483717;
	b=ZDLjbXY7xBCkj/+FZdYO/kTxagsOeQ7ax/fqZ0hjPeWA2yLtmObjkwKgXabIphpqvcK9
	 8J4qoYwMhD0ohF6vF9VZaQW7jX2c9Zvi6FvW42dP4NwVWpzhupvoekdys8RVDTHqh3D9H
	 4N+V6uCFgQ99JzPqN2z6mUD2SxAhguePv7t02L37F1BLO1qp1PcVMJuCD02m5DZY/S3Gd
	 J4dOokg4gxRNeVnbGIEQLpCOA+G5dPpuIML4OwnC53zxYb3EAcH2FqMa1IMLIteJzGKap
	 1p4fxFCY021VxnF53PzKiS0aju+Y7C+LPJu1pq2Q/200DkrTKexE4RH9yOd5ReOFCNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483717;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=g5WF3OZ3jvl9Dskf64+Pewgcw+TavPtvbkd+U1kVNEw=;
	b=3QOEhcM+9iBDq75WfgI2Q4PrHT9JEBIQk9/YWqs6L8a+ydhjRk6wpfsXC725rrmc0t1U
	 nsQnnXTn79/84AwbKgjN3lWlLks5SkJMf/MzMjAv+bbsElAn/8oHWKseriRry/VOjmgnQ
	 rfAp5UDmX5q2Laj14mhkk8iYTs3CRDaUXCOSy86U8uDmeqvenfdEA0SxuYiJyWc9tX07Q
	 SinvRM7Y9NrTxSAO/aLJHfCp9E9BxMYTVF5O5fVocJiTOUoMGBi12HQm2RmUr+nNYscxV
	 HqEPDaFGstfIH83uovdriUcSlZDL2ZOOaVtQfbuGVo61R5CL1miTvb86AkZZmij2bSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6273PAH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94637606A32F
	for <linux-rdma@vger.kernel.org>; Sat,  5 Dec 2026 15:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6273PAH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255B41F00A07;
	Sat,  5 Dec 2026 15:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796483717;
	bh=g5WF3OZ3jvl9Dskf64+Pewgcw+TavPtvbkd+U1kVNEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G6273PAHriP4AurzyhQiwNMgYrtHo9dSmSeKvA3WaPkm8BtHx8DPQmaAGO7e03UJt
	 SXh+kK3yDTkq/HW5upKH3LKqHj9Q5SW5cefDL5n3bBSN+44ITEOqLVEPIB07gdOZmm
	 t+xPajRzd6cxObXm+CfIxR5BnaYODNfcAmvtzExUHpwZbqYozjjST3rq+Llpnv0HRm
	 Ik1jd2jeCzuy3XmSRBG3e03Y93nMP8ry3/oP2ttmfeRnbSc/0rfvOnJiRQGeTjX7UX
	 dcmslv261fKjPmwpeYT0ERTm1TqJn6sKLkjFoOf70B0v1RWpGASLC0rnqrT/LiazsM
	 dmEq6AJIEuy4Q==
Message-ID: <sashiko-outbox-251681@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/siw: Fix overflow in inline SGE
 length check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Stellman" <bugs@stellman-greene.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261205150402.97273-1-bugs@stellman-greene.com>
References: <20261205150402.97273-1-bugs@stellman-greene.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 15:15:16 +0000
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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205150402.9727=
3-1-bugs@stellman-greene.com?part=3D1
