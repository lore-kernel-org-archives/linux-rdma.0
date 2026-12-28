Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798494780;
	b=mgKqSBvqA830QkzdXdvZd+QH2TTd3yf6/IDL0vixOmnf9cWr++w5moodPeVvsaXU16nU
	 pSBoQpZpHIwv0OyhcNq0L0oZ0xRALFLU/J1A+b0WvwRuYjfeNnJ7PQR0MOVRZYRftSV1o
	 VDUl2YTaJtxJhOTivaa0lsFKBWtpBk7ePt17bb/RBV9ppzFQunh0REILWoY/0Ua4jrts8
	 OKYj4vBueKsJX5cch4+8W1hO/Oi31+MRDOX+OsvqGez6uLqLnb6EDT5vj6LL6vqJI0C1t
	 Vnd9StyUmWt0Ygb2pxZqJJaE3X9dpBv2l2IKyQ0VU++OlbVjAaUrw/16pmPCOVSv1Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798494780;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x7A5ijPcz3GiXbCYaCP2okpbUfWtMyGk7pL14FUV7rQ=;
	b=gMb+oS/hHHsPob+i9QHAz3mywCBhmodTkbzQvwWGJPHK4IuWgeFuPHCPBIcuX7gA4YKJ
	 /8N2gEKKWQPzlM7NBb4fnV8J/nQ6kwo7IIcLz6bI8h3/wEqSkX8riSkGodZiwDec7jFYs
	 /K9iB/t5zT5s0SVyj/imsvf5utYqtKjK3szzHfuVuJc3411zFXAfV8PopXVelTb6pq6V7
	 ebNxWrstyO7mbXyLkm5Fs+CpXqvVcnEq2IGkDZCp7P3D5diCcPa9aNaVSVnJuLlHzHR7G
	 ILV3FAzbClWGeTjNGKVT4JpKHxcfPR32jMtbsQeLMtUKySesxFsSP2+zHGW71Fr6NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDlap5Vx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B265606A31F;
	Mon, 28 Dec 2026 21:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lDlap5Vx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88CFC1F000D9;
	Mon, 28 Dec 2026 21:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798494779;
	bh=x7A5ijPcz3GiXbCYaCP2okpbUfWtMyGk7pL14FUV7rQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=lDlap5Vxa154f0wvm++5ExVKR/3NUfhxC5nLDRovD3lIGYXl+9i2idRvipTtai7xF
	 hoJ1Z6YEh5iZKIovH2PHaHTCfgPguj2MZUgjG4wBY4sD4M5ljfevcauhSJfpyD0BDs
	 m3vZXeQmj2JxotQr5J2HPdpscqDxjd86dYdHYc1ukPC6GNm6qHeiY8RYkr1IkwKK/9
	 ZKGI7M3R2YOH/OEqhvx1pv1M6v3WgIq+XABno9ei5OHkX/Pll6oRP1X7FUVbMi/Bam
	 fSb5EsGETaXm0O/iDmup1YPMlpxscQ1DzwrMdjLUGELjA0ljriKPkPLua4LgUxswto
	 g/x8Xuz0BZdNg==
Date: Mon, 28 Dec 2026 13:52:58 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] RDMA/mlx5: Use the default P_Key on raw Ethernet ports
Message-ID: <20261228135258.798ae734@kernel.org>
In-Reply-To: <sashiko-outbox-290898@kernel.org>
References: <20261228213101.1755690-1-kuba@kernel.org>
	<sashiko-outbox-290898@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 21:37:54 +0000 sashiko-bot@kernel.org wrote:
> > Fixes: 4354ab7a85d1 ("RDMA/mlx5: Fix mlx5_ib_dev_res_init() failure when XRC cap is absent")
> > Signed-off-by: Jakub Kicinski <kuba@kernel.org>  
> 
> [Severity: Low]
> Should the Fixes tag point to d6fd59e14ed2 ("IB/mlx5: Support default
> partition key for representor port") instead of 4354ab7a85d1 ("RDMA/mlx5:
> Fix mlx5_ib_dev_res_init() failure when XRC cap is absent")?

Don't think so. The Fixes tag should point to the commit which caused 
the regression. The regression is the false positive error and it
started when 4354ab7a85d1 hit stable.
