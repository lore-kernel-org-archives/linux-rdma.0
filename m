Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010621;
	b=YAv4JiyivN6O0TVnCl7ItCte11IiXAIU9D0yHHg2ynqmYx6j6AkJtI6ofWZUtNOZxk6c
	 iC0UFE2PXL5VlMMK0tcIeF+MMvrv1EYkvWJvO04NexZ3lR6OZdfjhjKVEFzQ9trVowtB9
	 tSKHEzdPwRPwuqNQf+R1hFd3glHhZogS5gen7um79Ejacg6iXLQ2cdpi6n6rOkWmmOlBO
	 js3AmcGwtXv5kVb7cmb4NOaDB49orthgB050BnKu64XBU9I2PCske9UaeFvF39Y4JqHTH
	 gYAVvxRlUaGVil9HICkN5KbCm+ZTKDxc/OoHdZaFC1pljr2mlv//+j9wyoZT+afkaLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010621;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iRoszklwLKbmUUNfVr/n/vmfoP8meLZZV/DSSHRyhXY=;
	b=AW1LVD+ext7+OUoqe3W73QqWoE9JB8rLDv+ujhDFzZOeS6faMm7wLM1F3QmOInBNYQIm
	 2JE1hpOBDS4J4HJGBvJOjKUfvFDZ1nvnvmtF3IiqPcX4zJN0UpoqvbDLuDsQol8wPFkNe
	 2Y2gOu9vuQxuv6RfY9onVUi2XgELiiWS+0ROjwPfhpNdBoFGLu9/U0QgYkmHv+u6ddGhu
	 MdRW7kjEmZL/kFYqOKBdBnmlmaJxCkMJ3zmjuexpwWERngtW5KrLjRzJh+fssK1MwE5tM
	 wJqdi6uR+336oupXgLU4e34JvyVliNBnNNdrpYM/JLzciS5Pq01jqBgr/zePk2y5gww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTVcmy+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977FF606A32A;
	Mon, 30 Nov 2026 03:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eTVcmy+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4393E1F00931;
	Mon, 30 Nov 2026 03:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010621;
	bh=iRoszklwLKbmUUNfVr/n/vmfoP8meLZZV/DSSHRyhXY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=eTVcmy+7eWMfx3QPoWFDvaOVLDfW9rPfqmfZ/kGjN8J3C27uPzu7EVmAMk98IlcLz
	 XDiKW+hMdtFAGkSPLgccRlAZvQMmh1QKcPKzzHG6BNpEFPiblxKaRXraODLtnwsE97
	 A6LfMZfH4R2oo+Zb/N9+B74lEi254PFD0ywQQLux123XDPOKI47wI8zqc8Qw+cYAlF
	 JgULc8VlmLNjJGFJQslgjnsOBK5PthU8pKFZSfuQsjUHUnpaqhasv/dPNA2gWZ3T64
	 cpaqOKZQopzRQF8jCKL12z8fTNFj2ciZeg/S7rpJ08mxZZOoWit3rM4POLEi01aexz
	 skQIT55fzWAGA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 34885392EA7F;
	Mon, 30 Nov 2026 03:50:21 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: E-Switch,
 Fix offloaded nf flowtable rules never being hit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601061974.3033121.13537698682317114835.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:19 +0000
References: <20261125115815.87909-1-tariqt@nvidia.com>
In-Reply-To: <20261125115815.87909-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, lariel@mellanox.com, cratiu@nvidia.com, gal@nvidia.com,
 leon@kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com,
 mzuhayr@earthlink.iq, roid@mellanox.com, saeedm@mellanox.com,
 saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 13:58:15 +0200 you wrote:
> In switchdev mode, nf flowtable entries offloaded to the FDB are
> installed but never hit, and the traffic keeps going through the slow
> path.
> 
> esw_chains_create() opens the nf flowtable chain, then the root table
> (chain 0, prio 1), and only then sets the nf flowtable table as the end
> table of the chains. mlx5_chains_create_prio() takes the miss
> destination of a new prio from the end table when the prio is created,
> which for the root is still the default table, i.e. the slow path. So
> the root misses to the slow path, and the nf flowtable chain is never
> reached.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
    https://git.kernel.org/netdev/net/c/a00e4afd118e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


