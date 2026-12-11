Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980308;
	b=wmHf//7GGegCeGk56kwxjoaw/DgHql4cNqIyrobqiYWlLtJPCAdVgU6bF9CQ7DaDqgr3
	 N/u1nJTaQX2EQe7TYSLFc4E89glEm2H1a8CcOgWeZls9yLg4/mmcHRZLgakhqJSXCsnIK
	 o0I4wRbvbH+J26ZUVcq/OUlFEgMgpDX/8BQ/wy4vJCahGjo6TAzv5th6esTQ2NB9yI0iN
	 p6JSmlIENkhDNKvShWYjfbeoDkrkDd6HXpqIqzk8o3oTyzC3NGMqvrOON56z/dTql0zLt
	 TnpBzcQ53EtDbYpjlFEi8uxgnPSxnoq/FfrlXvPJ+3RmOT4/suee3hEoSujSpbfU9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980308;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1wqp8DDPIilSzWWHooR5X8Cx12m1lCyGiQ8lbYaiJrU=;
	b=V0mMrns2YeRlAsuLhEGVcco1nH4M/rhZgcquf/0DHbM1h6shV3KrkPfNWqg2o69I3RIy
	 +3rQVHXNze0vWHWQBGkRB2S1JWBFXTJK4MqR2tu/m9/a5Dgm3H4BzI4tJgquLXe7ZGZT9
	 CHBJaezvf7upIvEk7U3bYsBSIkzIrAEyIdjwEoe/U+ExeBBo8gjtNKQEo0mbQomDhn2c2
	 A664DrXS7TgcP/GeVEgiaY8ks2lpa5gbXzz8FgmPj+Eytq+GxFzubGjYQuB04+nfArA9s
	 oCErfEFDnjWVu6+EFxJ5nEEqKTL44kKG63THy1FtxHqz0K/WTowK9JMUmXPJoX7TDUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozet5G4w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28F4606A330
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 09:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ozet5G4w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A35AC1F0093B;
	Fri, 11 Dec 2026 09:11:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796980307;
	bh=1wqp8DDPIilSzWWHooR5X8Cx12m1lCyGiQ8lbYaiJrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ozet5G4wue3IWcF2zRbOTOzEjRlee4rdrp3pzJ9VZscUdxaqIOBxQXSpl4N3QD7g8
	 N11qSrPyFzOjEiJG/CAobPZD/S9qZVpxV6UZrElH6H2zncloV1we7AFetpFaPPog1F
	 fU4BucO6djhMHiQAWhxMjbTU94E+x+ABHO2j95QdNhjLg5OG8dZQ0OFcJa+IR/PAn9
	 VIM6wczKCEsnKrQtHoPb5oOpypEVyAu5pC4iZWbF4N7mBfvvYJDMxT0yTgfd6EA8kY
	 psPlartKfjUicsPn3fGFylfA6v4ZUDXGGPXTAUtBbYLyupXd0IwtNUAVPI67/T6X7u
	 wKmr9vtHVlGLA==
Message-ID: <sashiko-outbox-262967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/17] dma-buf: Introduce dma_shared_buf and
 dma_addr_list to replace sg_table
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alistair Popple" <apopple@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
References: <20261211-dmabuf_shared_buf-v1-0-7bb2331c1de5@nvidia.com>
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
Date: Fri, 11 Dec 2026 09:11:47 +0000

Sashiko has finished reviewing this 17-patch series:

- Patches 1, 2, 5, 6, 8-10, 12, and 13: no issues found.
- Patch 3 ("dma-shared-buf: Add struct dma_shared_buf"): 1 potential
  issue (1 Medium)
- Patch 4 ("dma-shared-buf: Add dma_shared_buf_map_sgt()"): 4 potential
  issues (1 High, 2 Medium, 1 Low)
- Patch 7 ("dma-shared-buf: Add dma_shared_buf_map()"): 1 potential
  issue (1 Low)
- Patch 11 ("vfio/pci: Map with the dma_shared_buf helpers"): 1
  potential issue (1 Medium)
- Patch 14 ("iommufd: Map DMA-bufs with dma_buf_map_shared_buf()"): 2
  potential issues (1 Medium, 1 Low)
- Patch 15 ("vfio/pci: Remove vfio_pci_dma_buf_iommufd_map()"): 1
  potential issue (1 Low)
- Patch 16 ("drm/xe/dma-buf: Map with the dma_shared_buf helpers"): 10
  potential issues (4 High, 5 Medium, 1 Low)
- Patch 17 ("drm/xe: Import DMA-bufs as a DMA address list"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 3, 4, 7,
11, and 14-17.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-dmabuf_sha=
red_buf-v1-0-7bb2331c1de5@nvidia.com
