Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899310;
	b=VROWxht+w7c5xlj91tIRxaNmahFgLbD6bEvGSjZiFCilUnzQBR390tgcqli9FWMfc4lQ
	 yCMcktjZ4GewgqYs1qrnxbUPSrD8OqXs3xJkaSWCL4go/WowqG8GfJ9s/unsrQ073noZ7
	 SSt8Cl9In+0Hc7ByqkFBy/LUANRdLfIClvBLJXBqdhV7RSgu71nqGF9z7wMkFrO7WRRUb
	 Gp8u3D1DzJ4scMcqweactY/xhGJZU3BHe8OdZcHAWX38yKK8gbUv/KW18hBwiNMAoo9/z
	 bb44ImpHtF2muQmigENsrPFhhUU7jLnjLDR8wE41/9n9iWzoySx4vzFKYvbZsQMMDUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899310;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iqCRwS4AJcUsLlw/rkj5GmON+KmS0a4JENpj+K5Fw4w=;
	b=cHtVOGub3A09IHIMFhACduT9davs9Iu4iB5llBtDuAVzAHAFlF8h8aBhFuKj8uqa6iF3
	 C3UD99GiYOMqMMCJO6oukxrbYBxiFvzWSZsMJCyGBwoM9MX2hAR2CKGbvtuhVa4u14nas
	 Q8+pw6DJdlQaWwa+uHZjVCz8YozhwSB7kkezyGHch1rf2dA/uEj6rq0PXpZIHiRiIePVw
	 z2xXCiqCljEl8+B28+AZN+HZ7INTYjGRac8AuCD2B+r1JinC4vAY++ofVIC/hucX3ENOY
	 3YwRAImpTQuftyGGbEg6XXliEjedVD4iWF/a6iIi0ReXWd/G7PHXlzutuR5d5+lOmSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQRGtacr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96A05606A31D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 10:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oQRGtacr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48BF11F00936;
	Thu, 10 Dec 2026 10:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899310;
	bh=iqCRwS4AJcUsLlw/rkj5GmON+KmS0a4JENpj+K5Fw4w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oQRGtacr/M9qkMPQzGb2Rumk2U4S+ldmd/uDyA5TZd4rQSbWxkwbfImzqnf8rbh+f
	 StNBkI/3567ySsI9rq4dREDMAF2vQVrhcVbeBv9+cyJj7VGU4/eIEQ8AkNCPEAB1Xs
	 SnCAaN1vq6Rp3gHwJjCMGXv4+bKURq4aWmodCYVhiiA5200nyJ/5uIb/1wL+J/HqYS
	 +5rxJzGM1z+zI/F2FGoTb94XLjMwWnyo/QKMZQcusQY1KAANAVt8IpdqkU/1QpESxK
	 tE3j6EWXPGLuMJ6mI6WFKQy775ygouuSNIMQ3VcjkLpE2jKzsLhfNC/zLhJrRybEfW
	 0I/aTH+MdbBlQ==
Message-ID: <sashiko-outbox-260830@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] RDMA/ionic: sync the query QP buffers before
 reading them
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkFNRCBQRU5TQU5ETyBSRE1BIERSSVZFUg==?= <linux-rdma@vger.kernel.org>
In-Reply-To: <20261210102906.119398-2-fourier.thomas@gmail.com>
References: <20261210102906.119398-2-fourier.thomas@gmail.com>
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
Date: Thu, 10 Dec 2026 10:41:49 +0000

> ionic_query_qp_cmd() reads the query_sqbuf and query_rqbuf answers
> written by the device right after ionic_admin_wait(), while both
> buffers are still DMA mapped (DMA_FROM_DEVICE); they are only unmapped
> at the end of the function. The driver may read stale QP attributes
> returned by ionic_query_qp_cmd().
>=20
> Sync both by unmapping them before reading them.
>=20
> Fixes: e8521822c733 ("RDMA/ionic: Register device ops for control path")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210102906.1193=
98-2-fourier.thomas@gmail.com?part=3D1
