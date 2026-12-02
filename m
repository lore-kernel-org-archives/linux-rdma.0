Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179222;
	b=hqO0vH4d97LBB32lXr5Zotwip1R3MRP0TUAK41DR3a6b4zQkPfqmA8/sYQNAPwDJ5URi
	 q1yBPoYIl9M1amG9DBdZF6R03pZJw7h6rQt2EjTdG9rG7TyG2lfc9lHUwY02L2fUZG6JE
	 Iz3KRxjVE9VFrSKhGzAlv9WZytWu5ep1SDOPVwSbiHT8ZYkcirO4xiWU0s6mrsFoeaI7I
	 A3dK7+7eaEmVVTruX4MtlKHTYitjr95ztl8iD81HHySU1inmH8UAEoeSk5Z3eY47Ncn5f
	 VyH0sBWPeyjICK5DEZIVWKcFGqR4MWEe6zt0gltKC5sd27tf549Top9juqy4IQFZYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179222;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=e3HOidtDAlK7lTLzzWZbt32dp7of+k1I/AGoBUbjFwI=;
	b=rp4jV7bcNvH94xPgSVlNLBEneT2NTCh20ZNC3MWm0O8kJMMwf6fuKIVUSNARwzHLsEb3
	 SN0h2+27wUNP53beAbRkFe2gIwr6GNOzbnO2coJQwM5A3qUbMDkK0RmSIzZAxY01xVrLs
	 GwBStokfxAjLGC6Jj2x4wCMHdivnsh2fU5YY/1IYFutC8hHOTa3AStVVIycTCm3Lmc/JH
	 rRitgq83mgdOAti8BoNdw9E4nAh52EI2gDHFbfrdo5DY0pzBH/Xj5oXwl80ZSWcXxX6T2
	 si6BiqjsLxrb5w9RYGvpIwdM6gjDft4fvLlD7+poTYZNiYdoMQlqQne3PHsTL2v9q9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXYLrdwK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DE606C3F8;
	Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hXYLrdwK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5DD1F008A0;
	Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796179222;
	bh=e3HOidtDAlK7lTLzzWZbt32dp7of+k1I/AGoBUbjFwI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=hXYLrdwK0Gd/ZpQKdaFDyoPjW8nIwmlasg03vJQV97MPFdEGIKqtbgJvWW7F23StN
	 0BwS+bd6G9oRekcyFFLD3w4AJdX0SjOX+tJR5KeVz9OAs1wK3vBUA2bxQ1jVed1ntr
	 M1TM9hedERFN1WZNpnqmDIG2BPhlNMljeAqi6TOWqKul95F0YEGUTgFfthzEceLIqf
	 c6WRMXH8j3ryGm572mzrO7xeJ05ks9HU3mTR3o5xYLaqXn/XWMdTozNXM7nyeqKCOI
	 iLqGyK6UU+ov8qQOekaYNgodipS6U7q03xt8o+HilzMRUnL5J3/F2eER14vCGqt7Uv
	 Fbs6JHNRnJlyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 345E6380821E;
	Wed,  2 Dec 2026 02:40:22 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: TC,
 Fix parse_attr leak on branch attr alloc failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179617922074.1132066.2716013066990359269.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 02:40:20 +0000
References: <20261126122316.599831-1-tariqt@nvidia.com>
In-Reply-To: <20261126122316.599831-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, jianbol@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, ozsh@nvidia.com,
 roid@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 14:23:16 +0200 you wrote:
> alloc_branch_attr() gets the branch attribute from
> mlx5e_clone_flow_attr_for_post_act(), which also allocates its
> parse_attr. When the branch action cannot be offloaded, the error path
> frees the attribute but not its parse_attr, leaking it.
> 
> This happens, for example, when a police action's conform and exceed
> actions are both jumps: the exceed action fails with "Cannot offload
> flows with nested jumps".
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: TC, Fix parse_attr leak on branch attr alloc failure
    https://git.kernel.org/netdev/net/c/ce0791c3406e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


