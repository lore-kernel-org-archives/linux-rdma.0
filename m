Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796965216;
	b=1ecbSxdYQ2+pVvyb+YQL9X+472JtLRfYtVqenGcam7hEtu4xwZP0GudN3tV7GpFyIXiv
	 tyrNQt/+cWYUDMsT/UK44fXfNI31Dg3U6oEz0OSIQQhkxNWLlJJ54NQXUZLL1w/3pvzNG
	 0sgXLJ0DjqmcdndsREtQOs+lqg13zGXWhfIjSzxVWnIxL4hr7r7qDKn0WGR+6EY4LZXeT
	 Jk67vBKkWssxGg+rLutNjqqoLhqzExNYo20g7WAV3bGvkLMhRC9vkf4E/yN8eIQp1F94G
	 uyvqsNABX7AHQ9tzZTDlNBBE/e/Hb7ORmjm3Hy3Dqx+6W7dRt9Ln6P+Xkxb7rwhRNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796965216;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=bBLVpAT4SXGBY8UV0dEQfJFBGYTQiup+BJdIrhZjWFA=;
	b=Me4mhfsuQMoHF8FlBmGJnqd42HiibhBWFnGjelfC+AJ3GSWPic1/P+zJjAqffC56C2KM
	 Sz0eViqp0s1fxQqxBv6/2yK6ky4yZIbClyvgo70zR2wYBtc2iqLezrZS5Lf+pWfZ6Y2CM
	 kj2dUrq4NaHenMjrwk3HFKtG6thf7E3bmgoTuNP+j7cLOXbIoySsFyAw2aaKcE3+zoHNO
	 d4Akw6kuCQq88QMmUo50d0a6bTTL3B164ICEBEeTO6nK3Mul86Su3t0E9NQhJA6PVY7gA
	 zWT1WjJSt6Eq01YEZQwTnHupSRbTrSuOCaMmSJrQ6qPGLX84Vf0lleC7DFiydiybq0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUMXqm6N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C892960A2609;
	Fri, 11 Dec 2026 05:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oUMXqm6N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04FA1F00A18;
	Fri, 11 Dec 2026 05:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796965216;
	bh=bBLVpAT4SXGBY8UV0dEQfJFBGYTQiup+BJdIrhZjWFA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oUMXqm6N86lJBO1t/Npb9hS75gwNgmsXp6j+acZXKAlk1JW8TSMUzA1i32L5IHZzI
	 XxLpGE9/IQChZBZ5+rqqnLQEm3TyVRiePcfY13BPZSe03oZP8389PWpfIE/+oYjdIl
	 kyMuDLC1EWoC9v88fDpnlLaIed4aWa6VsK6VAYuQUKoKCTCXwG0um8wUhd1g8bwNnn
	 p1Pmgpq5VRMuln4DWdKYW3sEso/qjQtxwcu9QmhnoBUfLZS8sBxDVmmHuNck+1MCEr
	 Zpl5EsJdOn9WC4Mr8kHMj26AGJsabA7Wna8/pb/fHjP60WuXr8sp5CTqYKteyK62a9
	 uPHysC+7ZTrWQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B333800449;
	Fri, 11 Dec 2026 05:00:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net/mlx5: LAG,
 allocate an ldev for single-port SD functions
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179696521522.4077431.15321413939883165877.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 05:00:15 +0000
References: <20261206184052.890869-1-tariqt@nvidia.com>
In-Reply-To: <20261206184052.890869-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 ohartoov@nvidia.com, saeedm@nvidia.com, shayd@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 6 Dec 2026 20:40:52 +0200 you wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> A single-port Socket-Direct board (BF4 Lilly) has two ECPFs, one per
> PCIe link, but only one uplink. The SD group still needs its software
> shared FDB, so the FW-silent ECPF can reach the wire and its
> representors can load. That FDB is built in the primary's ldev, but
> the LAG layer only accepts functions with at least two LAG ports, so
> the primary never gets one and the group stays without a shared FDB.
> 
> [...]

Here is the summary with links:
  - [net-next] net/mlx5: LAG, allocate an ldev for single-port SD functions
    https://git.kernel.org/netdev/net-next/c/cc26aa644aff

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


