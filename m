Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798488220;
	b=E22aKSIBX2S1wrwtH9oSD3gEZQfPjj+oVsyKl2UVASTqXTWlur3srvxjCVl8U/70pwL1
	 MBvcQwWRw5ELztkn+zXD4g6vIyRKJ2v8EHBoR85rtQzVj41Jqn9pE+uZ2TNB0Rxe6cau/
	 F71BoyO35K/P0TKzW67r3IvUEte988EU5flphk6W9GMpcUSIHnTIcVzBuN7r0m+JuEiEo
	 DnM6fQX1zFpkpSg8amvedappvWS2JXWcgT+UIcgSjq8S5Dithu9RekocJE3M3QZ/cBnnB
	 CUsoGQQqVGMEMBtDhiecmqtKnGWiblT/dy2aFzKskByn7OiC9oqr5dqX7BhaweD7aKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798488220;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0s64mEEwM16QSFQ+doBtyHAgKeS9cufjiyKqCwgXA6U=;
	b=0gAXilotIQxJIERiqD+c1KWnCmDBlP+vyASPwm6VoO4VfWaUiF7FNCmtO4htB3aQn4RT
	 bzLMdSmZuh4kMNv91+M0vTzOAKCaJ8FolCsBieUpWE9AiVp3v/FgtRaB79evePEZaD4Pr
	 Fw/+gtV3xdD1VNfZNiRahMtB3j6hbVALDPY2k0hCnLN2BZgM0xzJ7mLrFaz/MfSdJkQmC
	 7q+KcK1xPRSw99vDhvsb7BU8WF2+SDt883Gn8k3VEkPYZhiiypxp+3Cerq3IIqakARJYQ
	 WmRZfa0aXEuysljwT2AgobkNnAYaPSZP2a/OZa7XaywrIymKlOaFKJcTtEWaXICDG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5ERbgLs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF52606A684
	for <linux-rdma@vger.kernel.org>; Mon, 28 Dec 2026 20:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5ERbgLs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C79FD1F000DA;
	Mon, 28 Dec 2026 20:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798488219;
	bh=0s64mEEwM16QSFQ+doBtyHAgKeS9cufjiyKqCwgXA6U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q5ERbgLskqVTqUDfp23v0v9MBHCTFuP3gtVTlUQznADWC69kt3Vf3D19+YoYZqdTK
	 Fk80/ptlFlM/+BJzAw50ZKrlnjhAOFZsI7M9WXuKV52+U1990SNNY3XjMavAthCr6Z
	 22EwVhkQZU5lOLeZxVJLekdIFt0QPanhRSLSx8+dDBqhVlZz3KTN2gwHMqLCEhq1tE
	 9lw1RtmVhYpyBTa/JpjT3CLjZjdk6Oy0PaUOfjp0NnHMy00yE1vrEDx2A//eqyDK1e
	 2hLBTcIQmb218BQ58pL9hsXTygIbUSOzKg40Zp+m7fLwcyiMOD8uK0u4xLAoS/JTCg
	 JBDVJjR/iGZxg==
Message-ID: <sashiko-outbox-290835@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-rc] RDMA/core: Fix page lookup in huge page ODP MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Deep Shah" <deepshah146@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261228194132.44867-1-deepshah146@gmail.com>
References: <20261228194132.44867-1-deepshah146@gmail.com>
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
Date: Mon, 28 Dec 2026 20:03:39 +0000

> HMM populates map.pfn_list with one entry per base page. For ODP MRs
> registered with IB_ACCESS_HUGETLB, each ODP page spans multiple base
> pages. However, mlx5 and ib_umem_odp_unmap_dma_pages() use the ODP page
> index directly as an index into map.pfn_list. This advances the PFN
> lookup by one base page per ODP page, resulting in an incorrect PFN
> lookup for every huge page after the first.
>=20
> If the incorrectly indexed PFN entry is valid, mlx5 can map the
> wrong physical memory. RDMA reads and writes can then complete
> successfully while accessing pages outside the MR, including pages
> belonging to another process.
>=20
> If the PFN entry is invalid, mlx5 skips the corresponding MTT entry
> and the device can fault repeatedly on the same address.
>=20
> Convert the ODP page index to the index of its first base page before
> accessing pfn_list, and pass that index to hmm_dma_map_pfn() and
> hmm_dma_unmap_pfn(). hmm_dma_map_alloc() sizes pfn_list, dma_list and
> the IOVA range by base page, so compute the IOVA byte offset as
> idx * PAGE_SIZE and keep dma_entry_size as the mapping length.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 8cad47130566 ("mm/hmm: provide generic DMA managing logic")
> Fixes: eedd5b1276e7 ("RDMA/umem: Store ODP access mask information in PFN=
")
> Fixes: 1efe8c0670d6 ("RDMA/core: Convert UMEM ODP DMA mapping to caching =
IOVA and page linkage")
> Signed-off-by: Deep Shah <deepshah146@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228194132.4486=
7-1-deepshah146@gmail.com?part=3D1
