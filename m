Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974017;
	b=huBnmoBSLyI5M+xQ/kO7/Jbv9DAoVLuPEr1zTUXFofWxAS8e8bnsxJBL5LMsS26IwkAp
	 LtpTTp5Mis83Cuv7BJUv5BQSaO0dmM79so6L5uKt92HuBUL6YNm0hFZgfe5JItrek1LaJ
	 zouyDYHfuoeF2fYFAXc1qdV4WbrJ/dxUwWt8UaHIcKEI2Ju9t8tNdSFhWKo2+68r8HsAU
	 vrwuItYd2Qmzzhvh38C8t4JuzncdCv6lLoP57NxuuDyl4vRFwW1NznTkp88738aiGUPT5
	 beao6U8bezDvepejG8QnOL9kRGXwMKkHrlBfn4Ws/oly/TNf+FeCjvoDaBVaJSxAlyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hmskMx77rFKbMByA8glCkVTaNHcqR00+ya07HzeJhBA=;
	b=1+o/WVTH+j24OZ/zmh1DbReASMytb4jqAfpzLbN9q8UlWjSUXnzKDEHfe3taNiJ+X8i1
	 C6DKVSObvIoMf581Xn1abkimnou+BqWOTeNMjJK7uA9iHrkn3hOcydseQ4tHYZeJbiOB9
	 lZJQVPgFtCGLtBm2szaVcq7iQbyYAbJWs1gqp5AgfWaM7EeHb8hQ1zDEr+infW/SI73jV
	 E51i3e7d4fyR7W3QfuUBcojtF/MEM8NrKdUzpRZzlvdvB3NMpU7YDdoZyHZDrgJWGK74w
	 e/kiyqaLhfYKWVPVZp/w/1vCMf0dLDy8TNFuArDEbIcdTLfcJBpre6s9ox5HhqHsswg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiJztdfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78570606A6AC;
	Sun, 29 Nov 2026 17:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oiJztdfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017D71F00897;
	Sun, 29 Nov 2026 17:40:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974017;
	bh=hmskMx77rFKbMByA8glCkVTaNHcqR00+ya07HzeJhBA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oiJztdfQN8p5mVeCU4JJsG+ztK73TzZfJh3/C1OSbFPhY10F9ClavYQpjYkqd8Q7B
	 UKUyJzfxdnrJts2JeG5gwgyPC05AiZpHrGQZeW9KZdTrcGEJJObayhRqMxNF/Y871M
	 6iXT5E6mkjmr8w6cEvisjAfZaGlJU2tYcEHVWDPZ8stLmUeX+DvULXVgEy6JBRFfQ4
	 kLChWvSi4A3eNagAy2B6Bbi/2B18hE11CYGLTn6hEAQRvujXzxWncqwKDrGhDvRupM
	 l4iLeiZQxNdqNCymmXCWEj0YBMqPw1jYYSkhpjWGzarfUBkWNqYf5juFtjLVoYQNtw
	 FTPnJfDUn7z4g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9AA392B1FE;
	Sun, 29 Nov 2026 17:40:16 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2] net/mlx5e: TX,
 Do not open a multi-packet WQE for a single packet
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597401549.2373400.9432828471702655005.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:15 +0000
References: <20261123090200.1284018-1-xuanqiang.luo@linux.dev>
In-Reply-To: <20261123090200.1284018-1-xuanqiang.luo@linux.dev>
To: Xuanqiang Luo <xuanqiang.luo@linux.dev>
Cc: netdev@vger.kernel.org, tariqt@nvidia.com, saeedm@nvidia.com,
 leon@kernel.org, mbloch@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org,
 luoxuanqiang@kylinos.cn

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 18:02:00 +0900 you wrote:
> From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
> 
> A multi-packet WQE (MPWQE, added by commit 5af75c747e2a ("net/mlx5e:
> Enhanced TX MPWQE for SKBs")) lets several packets share one WQE, so the
> control and Ethernet segments are fetched by the device once per batch
> instead of once per packet. This saves PCIe bandwidth and CPU cycles, but
> only if the WQE carries more than one packet.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net/mlx5e: TX, Do not open a multi-packet WQE for a single packet
    https://git.kernel.org/netdev/net-next/c/19158d600a7f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


