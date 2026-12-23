Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985810;
	b=ArTPAIBPE8caO/7YsPnQX1vVOS+d3VO4NCI8BgxztHiDEK8n2iGhRYJaKd0SfEpa2MNQ
	 r900eWUNvyRNUiqYd+XPx9s0YGuP5/kHwnCB1YTUNpTBlnZLEXp59essqtX9s/gWxjVP4
	 LGva1vb5YJ5QO/fiB9ng4Gp3SEwm4QNPIpBbccMVGggdllf7GVTx2rCozGasJIxxQNZAY
	 8WlPmWJpx0kBAYKqMj5Dp2jLMHlO0KdvikgLc/8R4+pbRmcG3bIpsY3VjlLbuqxiYhcBj
	 YfqVnsKWWY0XJXXxsRbqtm4dNbdbH+OsgKXIixk9OeqM2X7kbgFgBSIvGqgEldj1vzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7D7IohCVI2G0HAAD1qhz0FwC4nm11ZVqbFOL5zt7ZYE=;
	b=dZcJ6exW8Je3l7+2mXMXuB37+ENVPk5OvinJPZT1Vw8AHp6FXSsoU5snoWalSmxu6eOh
	 l2erD0fSWlnnFqiW9y754g3MBbsD/EBuNIffVmdtqXiSjQy2ag9OK11yMtjfMt+l+kH67
	 F5pToURKhYjPP3Awxk3LBsZ2c7Iv8KXahRNvF1PSBKm3wrERH5r6LAMmqlG9XLXG29N6v
	 jIBGHf1q5ahLIXzD3YiprXXUTPqQkVbgV1oKJ4p3hgiAHNm2yI5JUjUX/mIUwtDTltn5k
	 I2peZyfwGyqTzp5F3UPaBb98s+mjKJsR80hxPp9ljRFs3dFU+p2Yon7E2FYg+NT+DGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lykb7B4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBD12606A682;
	Wed, 23 Dec 2026 00:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lykb7B4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2281F000DC;
	Wed, 23 Dec 2026 00:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985810;
	bh=7D7IohCVI2G0HAAD1qhz0FwC4nm11ZVqbFOL5zt7ZYE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=lykb7B4RFNTzV8sdS3Q5ce8kiMgX6Bjpm20+iD1C4K5WmH6MIgUXcCyUSvQJ085e1
	 sp26VetdgDeLpUJmTU5uqV/yBP/1ys54dSRhbGeVXxXzWV7KMLxiQ/5StuKjq6dnBH
	 d5wAOB8JxhCxIWHoHMVwwEdGDFUb3Ym69cmwYVIwApTA4CBFGwEOF4uOQRM0rZeK9u
	 kIz7S1AKFmTUlZHSt7OgHcMbXmHEaDgcajOyfAbkulm5wEXSSUoPlGXLG9OESI77SG
	 7OXSNZt+CRu0pIqTuy80hoSgswsR9ejwnUu3Q7oqNvWQvKD8JwukSsPFZ8QYPv+yIi
	 kXbUGTH2laJyQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAFF3808236;
	Wed, 23 Dec 2026 00:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: Fix L2 flow table index of ethtool rules
 with
 two DMACs
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798580900.1371170.12587902846307165184.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:09 +0000
References: <20261221095613.3189079-1-tariqt@nvidia.com>
In-Reply-To: <20261221095613.3189079-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cratiu@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, maorg@mellanox.com, mbloch@nvidia.com,
 saeedm@mellanox.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 11:56:13 +0200 you wrote:
> An ethtool ETHER_FLOW rule can match on the destination MAC both in the
> ether spec and, with FLOW_MAC_EXT, in the extension. validate_flow()
> counts each of them as a tuple, while set_flow_attrs() programs both on
> the same DMAC field.
> 
> A rule that matches on both destination MACs, the source MAC, the
> EtherType and the VLAN is counted as 5 tuples, but there are only
> ETHTOOL_NUM_L2_FTS (4) L2 flow tables, so get_flow_table() indexes
> l2_ft[] out of bounds. The index is -1, which lands on the entry of the
> last L3/L4 table, so the rule is added to that table.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: Fix L2 flow table index of ethtool rules with two DMACs
    https://git.kernel.org/netdev/net/c/1479c8cd37c7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


