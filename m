Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796327859;
	b=1TaQsqtZWoHrqIgT7A8fekw+34sQUxC/v9TJBKbNBpYOxMf+xkqgIOkKAoF84rXUdj7y
	 BZ7xATEA8QMgh2gvpz3Ix7adrWlpVT0ml9+TaMS740PfJv9Ld3YmHg+NWNgP0Dj07/Cg5
	 GaZYlMDqtkeu6uyyrZSOxra0ZJp4WYoFdwZWqonZwxkPHRwpMeexlI/d9EObKIg8WmKVC
	 ppKb1eftz/fgVk9nHPmmLTLMcf7dGosj4DAp053e3OZBg72580gnwndnlFh550Y1NCVXq
	 SbZkSmKqB/0oTKuW68Ss26sJIOwSr1Kl2vBmBS2N2UsldfEXrSGeRuROwZOypcjIA5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327859;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ujuPuZc8T+W6/6tgdf3h1ogK4v0eQT289/d1BcpoPOs=;
	b=XWcp6l3Eqg8dDThHaa74Ldz15xa4s/931HrQlfOC6kI3HSJ2kAtBVU4sFgi4Cs/Y4tt7
	 HYeDWsBeYlbKO1o2BQ751XBAxlVZ2mgeovUpx5um5ZMnN9UbtX/cCnQaHreGAaH45ZZ53
	 A8P2beaFUzwvavRorwJDM35ieuecR1ro/JoqXpLgC2x4OVu8i2gmskeRsbB0tIur7sgbS
	 Hyu3n+R2m878Tv8I7mNMP0LxxkcBTFitunQau+Isv7XPg/hFkz9FFp3KmTuOz9z6SYRW+
	 aD1LgEcji37oU3SFo2wqd1wyTUBRi8RHxi1fr0HAd+7nvbRs1ZlviRj3TM7EW6J6c0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+vBqzqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273C9606A32D
	for <linux-rdma@vger.kernel.org>; Thu,  3 Dec 2026 19:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+vBqzqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E86B1F000C2;
	Thu,  3 Dec 2026 19:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327858;
	bh=ujuPuZc8T+W6/6tgdf3h1ogK4v0eQT289/d1BcpoPOs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=m+vBqzqmZrpc3vK/bwJNFZiCbpfPUmQ/nGi1LE9nGLOtc0V6eDQl7m1x3Pg2yycl8
	 LdmSeDQoeko8rEkhpMqThe5PXrYI/z7cnNGwR9D2ae+CVtgojjNN+3Rl6f1z5cfhD8
	 7z2RcOXoL0lnEgpswCoBuupdUB36AOL6MrVSIs6+iAgnmdwHfPcFRsDcwWMVLNU/uu
	 BWBBNYZ/7VSWWZ3IWisFqPJEiaagYkJSLZAr5zWuU60BzTg66Oi1enc34KX6C8XaNn
	 G8ekBp8N4KJ1wEPQZsf0LTYa+o//zYc7vhjUDv/zy68H66NkJFPeyKCC5Z0obKCmww
	 jfQjB92Bu5fJw==
From: Leon Romanovsky <leon@kernel.org>
To: linux-rdma@vger.kernel.org, Showrya M N <showrya@chelsio.com>
Cc: jgg@ziepe.ca, Potnuri Bharat Teja <bharat@chelsio.com>
In-Reply-To: <20261203225044.18030-1-showrya@chelsio.com>
References: <20261203225044.18030-1-showrya@chelsio.com>
Subject: Re: [PATCH v4] RDMA/cxgb4: fix the length of large fast-reg MRs
Message-Id: <179632785581.1070604.18200604167508152868.b4-ty@b4>
Date: Thu, 03 Dec 2026 21:57:35 +0200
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


On Thu, 03 Dec 2026 17:50:44 -0500, Showrya M N wrote:
> ib_mr.length is a u64 and cxgb4 advertises max_mr_size as ~0ULL, but
> build_memreg() and build_tpte_memreg() always program len_hi as 0 and
> truncate the length into len_lo. A kernel fast-reg MR of 4GB or more,
> e.g. one mapped with a large page size, is therefore registered in HW
> with a truncated length.
> 
> Program len_hi/len_lo from the upper and lower 32 bits of the MR length,
> as write_tpt_entry() already does for regular MRs.
> 
> [...]

Applied, thanks!

[1/1] RDMA/cxgb4: fix the length of large fast-reg MRs
      https://git.kernel.org/rdma/rdma/c/0b8ff34c7e6da9

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

