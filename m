Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698437;
	b=TJzP2YDNaJ3SkuW5xDbZUMW1eYpvtz9jNCq3X5kWiPrS+qYYzCf6mdWiaHdnBnAfnQxZ
	 Nb1/Mo3SP18zWN1G59RussLgtzUCK4gtFUxqfA5eXGUkoUrnFlzGBE/XaHoc/MRnSMb2B
	 6cfix3vePCGbbo2G27BP49lk911Cy5oSb96yIz11ZePu2Y4tWnqczPi2K3OpOKV79aJOC
	 U6Tbf402IoeURs6fw+vaSF03hOyRsaWoEWbgV6a4dyLq8d1Tv3xUW85GjfMJ2Z2bkaDa1
	 4JzOzEnrGUKsu6w37Zk+YXRJYdgPEx4uo9lI5Z49RVy6zXMIC8kVwLggz6Rx+2QTTnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698437;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=omT2eovSfB0t/k96XQvVbBKLXckL1e+UFQA4/GGEShw=;
	b=qNX3IausMN2dGdAIZVDp3jCo+q11nDR7OG+1/O/pEEzSIxw/ItkOaFfKKR9uefNur/XL
	 Qh8CfPVC8s2VPnruHISpqkCUDJQ3zZhk9dSnVEqF+8+fbBn3w9It+pvy0QwJO9+WUtBAK
	 1TBepa8C93kS36r9vII8PtwpGvBfVQlukdPknBT0wLlZ/Kkl7/hxQHD4tXx1M8P/8lukW
	 awQezLlM/fD/kk1xxs902ve69gWpSJ5V0DEsOzFa9HvVfo0jWdr5aUsiA6jBNtvIfwUQ7
	 6b8T/uVlq79pStQB14fVUmdoclnfM7EKTlJzx2xCEuWefPnEHAif709uXST1+/dUntA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw2mNcBQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B178F606A338;
	Sat, 19 Dec 2026 16:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw2mNcBQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784C11F000E7;
	Sat, 19 Dec 2026 16:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698437;
	bh=omT2eovSfB0t/k96XQvVbBKLXckL1e+UFQA4/GGEShw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gw2mNcBQPnCZv10Odjgw08ylBRn/N59H3KbyKPrsOzVD1uaylb93LmHAKaC2PtGXg
	 aqhwkvYPhL8OXBxBRuCYTs5YXRV/SPVxcfBmZTiqaahO78DhUX/KfjorzigTt19rzj
	 i3eVuRop5Xbn2nOTVq5Nu0BVU4a2OftZZBHcYAXG2jW3TDQZRH2YM3KVA8+c7HtFAB
	 jUDqKUGOrRs2ZCoYk1bHT/OQVDMu3zwKif9Gj7EpTHBETsrmEjz3zpm42+B8z5w3VN
	 xRni5a6K45QzFHdyg++OvCdLxkrSx3yyEOYvVJbL5N0247iQMGUrcDYeM7APdmtBSK
	 javqRYimHZR4A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FBA539D0C2D;
	Sat, 19 Dec 2026 16:40:37 +0000 (UTC)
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
Subject: Re: [PATCH net-next 0/4] net/mlx5: Prepare for Socket-Direct RDMA in
 RoCE
 LAG
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769843604.2390732.12641404365736882098.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:36 +0000
References: <20261215084011.817099-1-tariqt@nvidia.com>
In-Reply-To: <20261215084011.817099-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 10:40:07 +0200 you wrote:
> Hi,
> 
> With Socket-Direct (SD) in RoCE LAG, one RDMA device uses the PFs of all
> the LAG members. A user context uses the PF of the NUMA it was created
> on to create all resources.
> 
> Ethernet traffic in this setup only reaches the master's flow tables, so
> rules created on the slave PF would never seen. Therefore, allow rules
> of another PF to be added to the LAG master's tables and forward back to
> that PF's tables, and allow that PF's steering anchors to reach the
> anchor tables on the master.  Firmware lets a flow table miss into a
> table of another PF through a flow table alias. RoCE traffic is handled
> by the QPN split FW configuration, indicated by the capability bit this
> series adds.
> 
> [...]

Here is the summary with links:
  - [net-next,1/4] net/mlx5: Add sd_rdma_qpn_split cap bit
    https://git.kernel.org/netdev/net-next/c/3b0366c18e17
  - [net-next,2/4] net/mlx5: Allow other vHCA access with the uid of the object
    https://git.kernel.org/netdev/net-next/c/d34cc921e4a3
  - [net-next,3/4] net/mlx5: Export mlx5_fc_local_get()
    https://git.kernel.org/netdev/net-next/c/6a4bdf6f73e5
  - [net-next,4/4] net/mlx5: SD, allow cross-PF flow table aliases for RX
    https://git.kernel.org/netdev/net-next/c/1e7f5599cc08

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


