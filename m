Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006772;
	b=cr74OXmElqS0RAlDppovgKcoNPXHai7lBo6WFStdDtymAtB1xPPtXw7kUYdg1fUt1pf4
	 Z8n4H+hvxjfp3pUwLkM0JJ7BrM1hxlySCck0vQRaNnTW47I3tUfI3tBDNYwv8qN0pPIS/
	 gw0i8ZVy2EwR0hY4xyMOwn8ACru98eZMwDKuGj7LvKvlbrUCqZ4uBTET5eFqVv1KSvrLI
	 Adm3ctztvBVg2SuFxTTXOZxOv33U+K6PDEG+kBUVBVPMh3VOEs50zTl08tlaEt9YHG6id
	 XwjIXoEx5npdfWZxgAhGcuSIhPiw4yVBWCigMJ+iu7YDZ/E55ATY1Cb8KXjbPcFvz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vlEGskzR7k+C3yLdoA3r/eLPJEVR4VEvPweo4bvNRTE=;
	b=yxQqEv6iosuwJx8rw2gp02oWLI0vW9eBzOHadgd2cVL3TH0AJViQFDOsqbcn9VxrgQaY
	 +ywzMXfUseLYXECjfj6EF8Iw5mkgr2e043PT1m4flH1wVrmbVyvfpjE+U+6fPlQZ5c32Q
	 MZb2wNx0ZcjSwtHURyXA48vY6SS+QQfdgqvgVucpNl5E5TYl8cl6CNOd1RtbhK5L1qz81
	 3ZTKfKRmEDKi+Imox2x8Pk74tP5QlExLoq0emApEcHeTAnYhuDvLNDNpGMBrJZVJLV7UG
	 yeuuRs+cYsBDKpB+gSGH6yMatYeThGO1KTyebnUdWoAlEhxdlntq8di2W3OytMhDuqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+MghUgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7517B606A31A
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 06:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K+MghUgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB7471F000D9;
	Wed, 23 Dec 2026 06:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006772;
	bh=vlEGskzR7k+C3yLdoA3r/eLPJEVR4VEvPweo4bvNRTE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=K+MghUgfpp3J/oaAN1XKwnXjr9/IUCGgQ7FAh1EmIeXhIyKBwpAYl6qWak/KrEGkW
	 ZQrqkrj/DQ+3SAcWkMyxVJ91YjTbhOGgUmXSfV3khDRTskEc5Yz+lMJcYnMmjzylCy
	 lttsQJDsHnzFXPmvwYkLzarRhVObYTwzPFJt1FKnU3e7Xz63mlGGqw3vezsQlmi7tt
	 PuVym3epvw/cZh1oSGyERdDWA/CCHS/u4GHUov8kHpBJ2gEyMN11LXbiZOdqMkEuuu
	 UZ/kFPqfFXBNzH73gwmTkWec7/XTbBHurKstXuDmxrXEZOi0c+zM8SNwdIcZqJ1HFj
	 O7lw1st3xvuxQ==
Message-ID: <sashiko-outbox-285639@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [for-next v2 1/1] RDMA/umem: Fix pinned_vm leak when a driver
 rejects an unaligned buffer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abhijit Gangurde" <abhijit.gangurde@amd.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261223060815.3468858-1-abhijit.gangurde@amd.com>
References: <20261223060815.3468858-1-abhijit.gangurde@amd.com>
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
Date: Wed, 23 Dec 2026 06:19:31 +0000

> A process can lose a page of its RLIMIT_MEMLOCK budget each time a
> driver rejects an unaligned user buffer.
>=20
> __ib_umem_get_va() adds ib_umem_num_pages() to mm->pinned_vm and
> ib_umem_release() subtracts it again. Since the commit below, that
> number is computed from umem->iova, which ib_umem_find_best_pgsz()
> sets to the IOVA the driver asks for.
>=20
> Drivers that need a page aligned queue buffer (mana, bnxt_re, mlx5
> CQ) ask for an IOVA of 0 and release the umem when no page size
> fits. For a 4096 byte buffer at an address ending in 0x800, 2 pages
> are added and 1 is subtracted. Each such call leaves a page in
> pinned_vm, until an unprivileged process reaches RLIMIT_MEMLOCK with
> nothing pinned.
>=20
> Sashiko flagged this for an ionic series that starts doing the
> same [1].
>=20
> Compute ib_umem_num_pages() from umem->address and umem->length
> again, as before that commit.
>=20
> ib_umem_dmabuf_get_with_dma_device() calls it before umem->iova is
> set, so its test only rejects a size of 0. Test the size directly,
> so that a zero size at an unaligned offset is still rejected.
>=20
> Link: https://lore.kernel.org/linux-rdma/sashiko-outbox-281637@kernel.org=
/ [1]
> Fixes: a665aca89a41 ("RDMA/umem: Split ib_umem_num_pages() into ib_umem_n=
um_dma_blocks()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abhijit Gangurde <abhijit.gangurde@amd.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223060815.3468=
858-1-abhijit.gangurde@amd.com?part=3D1
