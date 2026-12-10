Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916247;
	b=T47B3Tb2HzMHp7fJS6q0OVIyCquHZiJM9n9IDawafK6cnprW0PjaP/5dE8XpQwEtBjgq
	 AtcLI3exJ+hLKK3kuCaOlzS2mKCstSZCBYAPIdi4/SKBKsdnVAB6jw8MIoBjuBYc+DreJ
	 zaryn2IvwmtWm23P3WTE+J5yn/4qOs5eESPQHsoGIbuAdm+XocVPvHAGjzoRsjtyJI48g
	 YoU/lqSudbE9HVKtvFgixlQmqxyNY+day20s6d5XoyKO18VtC6Ukq2jNYjubbqoFeWdtC
	 EqtNvIMKIh39WsqRCe47+P2nV+K8aENi1v3tnDhqcINbtjj6ivIXZdi2ec794sZSW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=I/cv1UUbAM0PWrigcVx+ay6emvDTVID/W9m3665f6rM=;
	b=5eOa/GbZ8i7pDLuGGvd4h51gXz5k28JX79QEoQaSx9r+kt3RqSyXpJu2DhvGrqXsvc2y
	 Uh7WjAdejvhVB/ZT2G3rh88t7WpP+ozc7mX94Op6ZBONVr2yjuDx8bUkSQfgHRaMHEM+w
	 XUuy2XQ+EFTt/6XOC/amOiZPyqyG1RZoALatGQYQtG7kbGf9YVw3ILsK/EreKov6QJzTK
	 OVq1qx5E/HNv/ZyXXvP/074MlJfdv57xEESzrAD3HOCtYn942TUNz2Xml92KwiR+EJLLi
	 hJ+fY5oT25/VkQLeEhoxcchQRRG7t18E9eGmFil2UGJzcFjQPPikyHdSFcgXG+p2byQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTeLknEL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7CF606A31A;
	Thu, 10 Dec 2026 15:24:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WTeLknEL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2641A1F0092B;
	Thu, 10 Dec 2026 15:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916247;
	bh=I/cv1UUbAM0PWrigcVx+ay6emvDTVID/W9m3665f6rM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WTeLknELjzizX3aMH9D3SQf6oW7Vcq69XnUk3BxpVe8FUgVc22F5vPnXDc0BdgWQq
	 neR7EYTX0rKpRGyxsCyXl5Q38NFhMYh4P8cMsRa+WxAz5JP8mDSJh1Ql3gh64RzSne
	 mSAYGb60hGSmI4lyJKaACWASr7biIRej/UFUWKvuSmI3Uv38mFNxyo0XLvUDEbCqTv
	 gEDP1389+P6Z8aBxEeH/peCsqouIY+ODtRwx6EBKB6Pn5zCkdgrUUfXVhPbrlE7CjR
	 xnQQdw0+IgO5xFoUN1LUZqqyoy4h5+GuOcKnbkydAuTkIlNoV74fVGwj7Z0o5cww6i
	 j3sW/DXsGTCdg==
Message-ID: <sashiko-outbox-261437@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3] net/smc: deregister the MR when SG mapping fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-s390@vger.kernel.org, linux-rdma@vger.kernel.org, "Heiko Carstens" <hca@linux.ibm.com>, "Vasily
 Gorbik" <gor@linux.ibm.com>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Christian
 Borntraeger" <borntraeger@linux.ibm.com>
In-Reply-To: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
References: <20261209-smc-mr-v3-1-4247938e81eb@gmail.com>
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
Date: Thu, 10 Dec 2026 15:24:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net/smc: commit message misstates smc_ib_buf_map_sg() behavior
--

commit 8a7155394c1fca3aac04a7acd8c1e4983b791b50
Author: Wentao Liang <vulab@iscas.ac.cn>

net/smc: deregister the MR when SG mapping fails

This commit makes smc_ib_map_mr_sg() check for a full SG mapping and return=
 0
or -EINVAL, and updates smc_ib_get_memory_region() to deregister the MR and
clear buf_slot->mr[link_idx] on failure.

> Have smc_ib_map_mr_sg() check for a full mapping itself and return 0
> or -EINVAL, as smc_ib_buf_map_sg() does for the DMA mapping, and
> deregister the memory region and clear the slot in
> smc_ib_get_memory_region() when it fails.

[Severity: Low]
Is the comparison to smc_ib_buf_map_sg() accurate?

smc_ib_buf_map_sg() returns -ENOMEM only when ib_dma_map_sg() returns 0,
and otherwise returns mapped_nents directly.  The full-mapping check is
done in its caller, smcr_buf_map_link(), which converts a partial mapping
to -EAGAIN.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209-smc-mr-v3-=
1-4247938e81eb@gmail.com?part=3D1
