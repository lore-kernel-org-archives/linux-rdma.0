Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417833;
	b=fEvBaYjCpn4iq8ADLU0l1mTGfxODLO0fMvOFZbh5v0Op0NXhTdUcee+//uUKi8RTfCR7
	 1xDb7hj1drIZOohhVeZb2v+MC4o1FwxWEp6Knak08ytjM1ZG7pmM3RE7xjLXWhDb+OK5t
	 /jjqqHv02T+BsE2SDRLEbA0LTIq4l+p1CDFELJvKfs07l70iEXfc3W6Rw0yxdTuUEE4ue
	 WGc9lznjv6D/0+2umfx32qXvhMf/fL9FJqMf+AGdl40oEyFXaoVYnI+VvSvR1hwTU2/rx
	 dm9SVADSXgi5+NkRhUA6gTOWhdWrUufe5Pq7d7rHqKVmsa4lvUAEW92SBkZHeNujSOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417833;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3Kf6aqd6SalO9xhVGXaW9BCbRXam99VwAxt1bBhc0u8=;
	b=n63zoufFrWxrNSC19Kcn/Q06AvuXO3aR1+BZWz4TGOxoMaw9716R9Lbt81nvAQOlyx+I
	 WpwFLLT9TCL6Plxi0VCCDCd1PaQw48fOl/0ks7QokCtmaVMCsZTjwGkNytrwGPIIT0ceK
	 spk+ZW+NE1JTMOAmbqU8bS5bgNXSghAAXob49aWDcKj9ymdFcjgze6UWzwtoYTAbMJ8Ja
	 nXX0ASE6KOlouDqinoJxECAL2O+ZWjPBWJzEmoxNbIVf0/za6hubbSVWh9c1e1qwky3hl
	 mb7G9kcHO4WRWCddbfNi9mdbt2YdqtKe/hn9LdLkq7XaI2Gb9dxq+KF3kgYB9uKZiyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwy9f6Yt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4BD606A693
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rwy9f6Yt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36C441F01565;
	Wed, 16 Dec 2026 10:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417833;
	bh=3Kf6aqd6SalO9xhVGXaW9BCbRXam99VwAxt1bBhc0u8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rwy9f6YtowTrPfTbTqqdvD7J5C285rqC7tswpBA/XRlsW+oAo35ZPYBNjoyDyrrMt
	 IyickSQnxcwbmvPjNrqRhMumKHyuzFreaOO9FvdNbi/pyzS3jsngN+rKjMedO8UeLZ
	 DOADDg3ZeLzilefxW0GdIKpmk+NPfiOG2/yOwAZt4fbSqBWILDEc9QAJBkl/jANchh
	 zcx0CnZKJvQsGfVuJwpd0ZVE+ChVT29CWD878WStlCGn+EaHZo98L4OtOxGaAD0W3d
	 y6h9RCqtM0OUDT9dQ1SMzf/DmF0iReDaeDyxhY68EcDKAcTnhmXiEipBvhD/As9/cz
	 hPN57dn2zS/PA==
Message-ID: <sashiko-outbox-272779@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net,v3] RDMA/ionic: sync the page table for the device
 after filling it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Thomas Fourier" <fourier.thomas@gmail.com>
Cc: =?utf-8?b?b3BlbiBsaXN0OkFNRCBQRU5TQU5ETyBSRE1BIERSSVZFUg==?= <linux-rdma@vger.kernel.org>
In-Reply-To: <20261216103529.208499-2-fourier.thomas@gmail.com>
References: <20261216103529.208499-2-fourier.thomas@gmail.com>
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
Date: Wed, 16 Dec 2026 10:43:52 +0000

> ionic_tbl_buf_alloc() maps the page table buffer with dma_map_single()
> before it is filled, and ionic_pgtbl_init() then writes the page
> addresses into it with the CPU (ionic_pgtbl_umem()/ionic_pgtbl_page())
> without syncing it for the device. The device may read the
> uninitialized kmalloc() memory.
>=20
> Split the buf->tbl_buf allocation and DMA mapping to fill buf->tbl_buf
> before DMA-mapping it. Change the err_unbuf error path as it does not
> need to unmap buf->tbl_buf.
>=20
> Fixes: f3bdbd42702c ("RDMA/ionic: Create device queues to support admin o=
perations")
> Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103529.2084=
99-2-fourier.thomas@gmail.com?part=3D1
