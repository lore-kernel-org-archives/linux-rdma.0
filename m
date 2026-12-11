Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009006;
	b=yJ5d7TiQVtfL0nvgQNRHUlrFzTLlaq3p9jV+yNw/Q2+sCnGmkOmARE+yiIkqnsZZj1yA
	 spmfBX+6ZO8wvo5WztitVCQt9BLhPZoMdtMqh7JM23HWLhmjkyWqa1WGkFs/m5dBGbmGa
	 oiUcTRavTlTUNeTpecsj0UALqLYQg0bs/XUcvqXYNXYnDh31x2cRhhrL/+5xWnd2jOn1b
	 6UD0FvzUi9GIGMYHIquQ4QCcssKSD+lebz4H2G7Q4B7eUKK22s2s8oGvWJ7+BsFtncpeA
	 Vl9xkBZkBYIm8RvGHUeU3HEzEReqdX0Mp0H4uObDto7dZRoIQ4M8y6chFd52yrqlpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009006;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=R0CfT8LywCJYpLtPebqEs4RJoZhLdCZAYyBGljtEohs=;
	b=v82UHK6P171zMIHu+OtyxnXMMTaHU92IGL+Wxh9Qf0duzJkJ4HhNN97OmXGE9eN19ej4
	 aSYBiDk/AqbANthKZjgbVa0d11NSeq9GTCCn4IMkn3wjA0XY9dea40fNGHZBlzL/8ys7j
	 bDHXldWEsGxfM1jMCThxwmFBswRwjTanop/ebSFuxsCqRXBQoDhGg1sC5ukaFtkyZcG+2
	 vIPahJ/6v/qcRcsQrBq5DmwSr0mFG8YPifABim2Xuubw+efDXkLx/cysVm1JOJMJQXXJn
	 D5XNWAawl/INh2Kdnn1jxKZcdzwEqzx8aNntYsq5Rlm/AxRVUBYCjfbDNU3ktD7CeDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7nM6dEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EB4F606A327;
	Fri, 11 Dec 2026 17:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7nM6dEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D3D31F01579;
	Fri, 11 Dec 2026 17:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009006;
	bh=R0CfT8LywCJYpLtPebqEs4RJoZhLdCZAYyBGljtEohs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=S7nM6dErFwfZBww8VDmqaZ2Ozo0WochovzGtHY2nyE8F7O7ZszTnWxruzqfMfHFZs
	 FdvGIpWMxRufVOhT9cwnu5AE5jSal6gM5t37nFMuC6J6+qFImRDNqeKFCVvVMoPFE2
	 BbnG8Tg46JmGFH0qAXwFiEt9FBymiTpki+b7g1spvWuiJiOhVGOG5XbRE9U6lOaQjz
	 y0wJIsmpdi/TmQ+BSq1Vvxw1TAMPLP9lQTyEAUbi613KWdH+k1rowH1Qgbg+ckNUHU
	 +3fFr3EqZfjD8557XKNY2GT+iWC9FPlIXKoSRrBSu8vgzScR8Rl5d5w3inIN1DvtZI
	 NI0XM7exg0A5Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CB8F391B06D;
	Fri, 11 Dec 2026 17:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net/mlx5e: Prefetch the packet a few strides
 ahead in the linear MPWQE path
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179700900466.821363.5041826887526800463.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 17:10:04 +0000
References: <20261211103028.119482-1-antonio@mandelbit.com>
In-Reply-To: <20261211103028.119482-1-antonio@mandelbit.com>
To: Antonio Quartulli <antonio@mandelbit.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, dtatulea@nvidia.com, cratiu@nvidia.com,
 joe@dama.to, acassen@corp.free.fr, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org,
 john.fastabend@gmail.com, sdf@fomichev.me, linux-rdma@vger.kernel.org,
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 11 Dec 2026 11:30:28 +0100 you wrote:
> Without cache injection (DDIO/SDCI), the first accesses to a received
> packet's headers and skb_shared_info are DRAM misses, and the
> net_prefetch() in mlx5e_skb_from_cqe_mpwrq_linear() is too late to hide
> them. This caps the packet rate of a queue.
> 
> In the linear striding RQ path a packet takes one stride and the device
> fills the strides in order, so the packet MLX5E_RX_PREFETCH_DIST (4)
> strides ahead is known without its CQE: prefetch its headers and page,
> and the line its skb_shared_info will use if it has the length of the
> current packet, as in bulk flows. That line matters when every packet
> becomes its own skb: TCP inside an ovpn UDP tunnel gains 34% with it and
> 4% without.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net/mlx5e: Prefetch the packet a few strides ahead in the linear MPWQE path
    https://git.kernel.org/netdev/net-next/c/c8324f589658

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


