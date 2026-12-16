Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392415;
	b=u9hk/4m2+pZXpKIviz6NdVkHm/dhPqyJfzGqFigujcita7nIoYeoWtjZRSq2FKtmkLDB
	 mgRtXN9EGeUuNojcjUdVklxyQv9RNXb903N+3xPG4Ie5n4aXBRDiyB7g6tfXv42MKQNQn
	 rFJTtCogEzsvYKYy+WoUJWMABuQpswRaA8JFBCaKVuIRkmteirUDeI3cZ7/h+OHt3TpFn
	 T2yP4cpphwm/0N/OswFvhB3LCY/rxhHAeeZAqL7WYxSv3A21ikhVZLilieUDhbQE9u4Sl
	 qCHIeh7txW2ZNtyjN3iJrUlrCsJ5+0M+59TwKFdZXOc0vkWUb+2gudFGu5NE3JQ+cyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392415;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2TpQwTCLGX0ZerZOju+otBn4Ndwr6hy2qdpmSfxVfFg=;
	b=o4WX186Kq2ksiqdnEQcqXj6hIg6nWT+cs6FYzZ0mpLsP9yT3M4RaoMhueSMBkTV0f+q/
	 hBQy7CGrEY5attfdJf0OEbVr8q3v26R5SYHE/NQmPqCKmjlo/oApcHrpbbhPf3zt7+Ekm
	 jyuaJGgFe7px+/I6HeOccKZaH6cJU+SmAmPXAChoAEPrURLb2q2j1PvdxNMC8P5Fdn/Sq
	 vcMF0XsVo+blyfuv7R08nLv3aTjIqLzl2BndAgXYBR37OKB7NVAmli5Ef+l9/3drmPFcx
	 1lzOed5LLCUqzOBzt8j6at5+igPqKuqRyeOSGCbuH1zsbhWQR3t07D9Ab1Gx3Z5o+XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daYO4ryn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3889F606A326;
	Wed, 16 Dec 2026 03:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=daYO4ryn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12DC11F01566;
	Wed, 16 Dec 2026 03:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392415;
	bh=2TpQwTCLGX0ZerZOju+otBn4Ndwr6hy2qdpmSfxVfFg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=daYO4ryn3Pxxo0jUm4fXwMSvsNt2sIihDakOvdTSCHy9eb2Tj6zQDWDjuvbmFhWJM
	 dL4I+y8uYXdbGniNvcxIMGAu5Tyrup7TpO592lTGR3Yglhx1TxIhDMElWCT5EfD5hp
	 mgQTNiPJO0mU+jtuVWylu/6eQvib8j4535yY7TsH9gf1YcoAP91h7OufVKBkiHrBl7
	 g8AIsGX0HvI69EEVgjZA1mm95FTlGIfZ56Qv5jxLYOJ2ZBbQCt51rNy1Snn54NU8zN
	 16Fxf7lOqLuopZCSMtemZZNg0FGRytotbrLzIH37uCxq/UCB+TUu3brcX5UVp+fqZj
	 mb7NCiZe2/VTA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 07F3A392ED48;
	Wed, 16 Dec 2026 03:40:15 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: SHAMPO,
 Reset gso_size of packets the flow dissector rejects
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739241365.837537.10914414204044514978.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 03:40:13 +0000
References: <20261213092125.3923433-1-tariqt@nvidia.com>
In-Reply-To: <20261213092125.3923433-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, benishay@nvidia.com, dtatulea@nvidia.com, gal@nvidia.com,
 khalidm@nvidia.com, leon@kernel.org, linux-rdma@vger.kernel.org,
 mbloch@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 11:21:25 +0200 you wrote:
> With HW GRO on, the RX handler sets gso_size on the skb of every new
> session. Since commit 083dbb54c480 ("net/mlx5e: SHAMPO, Disable
> gso_size for non GRO packets"), mlx5e_shampo_flush_skb() clears it
> again for sessions that end with a single packet.
> 
> mlx5e_shampo_complete_rx_cqe() has a second path that passes the first
> packet of a session up: when skb_flow_dissect_flow_keys() fails on it.
> This happens for every ethertype the flow dissector does not know, such
> as LLDP or PPPoE discovery, and for malformed IP headers. That path
> calls napi_gro_receive() directly, so the skb keeps a non-zero gso_size
> with a zero gso_type. When such a packet is forwarded, for example by a
> bridge, validate_xmit_skb() tries to segment it, skb_mac_gso_segment()
> fails with -EPROTONOSUPPORT and the packet is dropped. This is the
> problem that the commit above fixed on the flush path.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: SHAMPO, Reset gso_size of packets the flow dissector rejects
    https://git.kernel.org/netdev/net-next/c/801d3ed9be8a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


