Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152982;
	b=e7UfxjV/h6rF2m5f7/zfrha7v8j2O73PN4hqwXGxSE4CVCDZ6aZFm8qXhKfLZrwSzv4e
	 QxiCxucSk9dvY80pVznMMUtKmQszgg0HHZLuRgOb3SboBxnvf88Obmx+X+wnppfavV2wS
	 OATrZ512hDQPd10Pa1XWZH6X9CqzXWd6wbUpzvGYR/Oiip3yDT6W4Lsa811Y9XZ1y+2Fu
	 JV7l/n8VFB3M8PwIMOEH98yWkOvRZ+4GsXkUmrODi2rid3uNqN4gD5flHWuatD5fYPXw1
	 eOAlg4i5CoHWOSDTwcLc8eFSDiZsSoeSQFOKacrDYlAuMMtWHawjG69iQ4y7wnOlJzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152982;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Y9NE/9yfuKWdlalo+FBcBawk2j4lZFn6lYs1LpY7QtU=;
	b=AsId/tuR94JgtmMwArhuXtrZ0cguLLz/PuGozbzjSz1sfj1oXO8prbxfN2357zEr2Ytf
	 e5YlQjwMxM5LKynA6Y64uR7utf5ouj30Pq3/YAj0tL9MtZgjEks6u9bJUJytWrKO0xKoG
	 056PgvJMYXAp8kqEgm5r1i7Wlpdq6IX4zg2p/dp0whvH5TDmfpPKhNxEtQwAYs/68viCS
	 Ga5u9pBRYlBWxd9lbA0vAr6XpFc8vI7hb1GTKFuWiG0DpP3UKKmzrnamEJ+JeW66HYaIq
	 HeNgq/5fX8YgKSgTI4rFq2ajPzLQF1LECbKcB5ivCX5IzljYS8Q8b8+1SomZLKClH/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ5+oNvu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A29606A31A;
	Tue,  1 Dec 2026 19:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQ5+oNvu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B69BE1F0089A;
	Tue,  1 Dec 2026 19:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152981;
	bh=Y9NE/9yfuKWdlalo+FBcBawk2j4lZFn6lYs1LpY7QtU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=OQ5+oNvuAGab1sOUFe9EcWgt5IrBJaouOIg+Ie2FuQ20TuZ1BPvlNfJV7lZ/hqc1X
	 n5BDn5blaaHnJbKHrdj9QxFhKFXiyRHIIqGeIltIGmSQ3jSF10EM7uhfbh5jGi6DOL
	 Pz2ZCg+X8A+mk1bGaGN3+yOB+0zxvkQkaZzQ2aV84GhP5Z3cv24nNp/DkrFvhnkuWO
	 4tjpv249cQKzT3WjO3ONiuYuEYGsz+R0UTzijdoacT71kaTGhc338tueqJ1DnmgCvH
	 PmLRiSPBuC7sI+8eaps85Ib52peU8OPXI6Eib0nJm2/W3qeoyFRyz//V7dfnGm1E68
	 HV+BO1uVrqE+g==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Edward Srouji <edwards@nvidia.com>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, Chiara Meiohas <cmeiohas@nvidia.com>, 
 Yishai Hadas <yishaih@nvidia.com>
In-Reply-To: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
References: <20261129-mlx5-pinned-revocable-dmabuf-v2-0-830a412a3369@nvidia.com>
Subject: Re: [PATCH rdma-next v2 0/3] RDMA/mlx5: Support pinned revocable
 dma-buf import
Message-Id: <179615297780.446826.7403965973568984703.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:22:57 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Sun, 29 Nov 2026 17:25:07 +0200, Edward Srouji wrote:
> Today mlx5 imports every dma-buf as movable. The mkey is sized for the
> worst case, one entry per PAGE_SIZE of the dma-buf, and an invalidation
> zaps the mkey and relies on ODP page faults to map it again. This makes
> dma-buf MRs depend on CONFIG_INFINIBAND_ON_DEMAND_PAGING, and wastes
> translation entries for exporters that never move their memory, such as
> when GPU or device memory is registered for peer-to-peer DMA.
> 
> [...]

Applied, thanks!

[1/3] RDMA/uverbs: Permit dma-buf export to work with pinned importers
      https://git.kernel.org/rdma/rdma/c/fd94c97b8495c7
[2/3] RDMA/mlx5: Move dma-buf MR init out of ODP-only compilation
      https://git.kernel.org/rdma/rdma/c/a460c35a999e00
[3/3] RDMA/mlx5: Try pinned revocable dmabuf import by default
      https://git.kernel.org/rdma/rdma/c/bd3cf336bedb1f

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

