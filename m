Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417618;
	b=YYsNQbYXxKMtSQGDM10y8w72+5zrkaWhNLv0Dgcrnd0tECkQ6itRG7OfDgeo2Ax/yxJv
	 jsufPQpCto2xUBClWbqaTOfiMlAT5b+FKtPtxaUbHuhlgRL/NgHLmEPSNr4Ljdceko2ns
	 7VaEKkzuP1EBx0kSuD/bbtAZSEmY6kQU1iaE+iXDxqb1AYSWkTm5PVFcZv4L1+V6CMvmB
	 0neAfoudKnqD2clHiiw128RZnozeqIA32E0v0YQoj3o3hXXbPkFsZznMr7mwQ11aVOYoh
	 KoAiPLdWjZkWO4YvD4lhTJa1c/DnNe6YT4kPX81bv+uGYxRvvWcwrj9S1089WePMgUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417618;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QPMF0G33K+UTwqjT6Gg4uC52vPPJj57j41aLhKg/wfU=;
	b=BlRYpCbFyyP0Yc3yS+JDuo5uPx5tK41d3Vwzxjo+IwAF9Q4v903+bNiTTEo48kKSajY7
	 e+x9dpbqFThvReZCy4ELyG7Pbp5QzVEYOg/X65kMV3gmi7wp3Qsk0Xib0f5UfK3VKBA/o
	 +Iv/2aOZZ9inud9MkuBb1wz8ehSp+y/utSAEdaug+JeWBm21LlHZ26QSNWa1VVUEVeBKi
	 txe99+drBxIPIgWDu7dq4ueHEALjgZ7H25tez5d/GIZSofvKAeWe4KaLt3G55iwJ1rfPL
	 0xKmTSX4mJTfePW7CgxhDlV0gVjwHcFSp144skBRs1weDmjQhkzE7Ul/z2pa6KH5yfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkGsv5Ne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8C9606A69D
	for <linux-rdma@vger.kernel.org>; Wed, 16 Dec 2026 10:40:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkGsv5Ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BEEA1F01567;
	Wed, 16 Dec 2026 10:40:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417618;
	bh=QPMF0G33K+UTwqjT6Gg4uC52vPPJj57j41aLhKg/wfU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IkGsv5Nea4iFqw3of9CFud9YTD/T7ND+g3oJiC7tu78QIM9PvvkxuV+8O8evle79Q
	 MMlnzugvI21BM4MEPWyf7bMyJlEy0leMfF2lq610kGYrmkiQSPdgqCEZ0cr3tP0yp6
	 ZOZHOAvgeF4kQhzCFtqEhxbbvAS1miefrRauNpzCcB0OmZN45aqTaBqsJy5ValMJtx
	 K6g5y8hwBv6JXidv0T6N/nnOcq9LIuckyUEn/VGDLNtfP1h7jp+U7SEY5ATcu93L5h
	 hjiUIslFCyGSFY2P4ZhEAo8ep4ghYziC+oZB1CKw5bplj9P+Pfc5XqZ1v/jmHxEi11
	 N6o3AwQhtL90w==
Message-ID: <sashiko-outbox-272774@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next v2] RDMA/ocrdma: Destroy the EQ when
 request_irq() fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Serhat Kumral" <serhatkumral1@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261216103253.13501-1-serhatkumral1@gmail.com>
References: <20261216093740.33240-1-serhatkumral1@gmail.com>
 <20261216103253.13501-1-serhatkumral1@gmail.com>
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
Date: Wed, 16 Dec 2026 10:40:17 +0000

> In ocrdma_create_eqs(), if request_irq() fails for the i-th EQ, the
> function jumps to done without incrementing dev->eq_cnt. Because
> ocrdma_destroy_eqs() only cleans up EQs in the range 0 .. dev->eq_cnt - 1
> before freeing dev->eq_tbl, the i-th EQ's DMA memory and hardware EQ
> can be leaked.
>=20
> Call _ocrdma_destroy_eq() for the i-th EQ on the request_irq() error
> path before jumping to done. Use it instead of ocrdma_destroy_eq() to
> avoid free_irq() on an IRQ that was never requested.
>=20
> A custom Smatch checker reported this issue by tracking create/destroy
> pairs on error paths.
>=20
> Fixes: c88bd03ffccd ("RDMA/ocrdma: Fix to work with even a single MSI-X v=
ector")
> Signed-off-by: Serhat Kumral <serhatkumral1@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216103253.1350=
1-1-serhatkumral1@gmail.com?part=3D1
