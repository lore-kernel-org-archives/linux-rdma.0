Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181014;
	b=RbEW/bBsH0qogyUCqpQIqkRwZTwvVcvkmElxVFMO4GuMhViWyJB9SdEQwOyD3Vs0iPA/
	 uC/2x9zKEDBS/1dzRbIel2R9yYzuSiyE+KvTRftNonXvQ7HxPGknzB+zBTXhrMnl/pQT5
	 ar+R4dlDnbGlfax2oyXVGHLMdySg7ZUDTvHxWRHlvwG/wtVO+sjxXtg2LaCtqV3hvFgH4
	 b1Elh+bfOeJqk5AL9mKV0y2xBEhkYLI2qoDSioG4AEbmYey++xl0aZJ4v0eQ9vN+WYQuz
	 NndpBFEEAJ6LLNr95qd0nPNIRM1yrHRlvJpwrEBnE9QY+hPWe0Jl7BzRtbNaWfZuz5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=cmor1zSsbn8nAboWNtByctcF17pBCPKpEDPOtc8sWjI=;
	b=XjEv1aIoUgj6y9kLNNNmKY+4iyUvMQwzAzBhQQBY0c9wnepNqxBX5RZwqqaidn8qXzaN
	 mxA/O6ymMT+M9qNJ2M8RT9bR1aollEMYKsSDPs/bwNouEgFFo+9cBgLNpw38KwF7oa93+
	 Uw45k74EFe1FhvDRO4tekG5o17O35sIeD+te1XTufvK4IztFMnqUUD1TyO6aJGjeS7CA0
	 zwmwas4WSOzi43wTq2l+YEI32wOirbS7W4rrJvYzXWeG7T91UHeGK1kd5EFuAjODEKMlQ
	 1AUp84gI0DPgAflhz5+p83LBw/He06VfUY4P7BppTJxr6pq/GwwWVdszEiEsy9Z6JbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OC/bIqp+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D26F606A333;
	Wed,  2 Dec 2026 03:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OC/bIqp+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0257C1F00896;
	Wed,  2 Dec 2026 03:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181014;
	bh=cmor1zSsbn8nAboWNtByctcF17pBCPKpEDPOtc8sWjI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OC/bIqp+55072+MoMVV+/rR/5HgjnYnLTlubdgVWlk5ssBrpMBfahJdunGHm+jKpw
	 UBqmY2g1cbUkByCJMCfamJT6wRwV2LlQXfojpeckCxjHNDKzo3GazT7tKiOxw9NiNR
	 XYJGd3ZnMRO3UZToSqk6DdKYTC88wB+t7BfMOOp31B+2nzqWYbl/pUEIljW0wkCNQt
	 ie+9xBRaQ91ybPLfiCtsYyQG7tz5rOGev3189GrHd+K2xgmtUuVJMcFvG32+6IGnKJ
	 kdeheZO7ip+Zy33oCopo67I1jYgFMa1F3wM4L33L94+IF6nV5Jw/2d0Bc1S/ZwDkog
	 SRXHkc4uULn7Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8E1380821E;
	Wed,  2 Dec 2026 03:10:13 +0000 (UTC)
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
Subject: Re: [PATCH net-next 1/1] net/mlx5: Add PSP header extension length
 match
 field
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618101249.1147029.18047273457352240408.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:12 +0000
References: <20261126193618.725006-2-tariqt@nvidia.com>
In-Reply-To: <20261126193618.725006-2-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 cratiu@nvidia.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 21:36:18 +0200 you wrote:
> From: Cosmin Ratiu <cratiu@nvidia.com>
> 
> Expose the PSP header extension length (hdr_ext_len), so steering rules
> can match PSP packets with extension headers (such as the virt cookie).
> 
> Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
> Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
> Link: https://patch.msgid.link/20261126061904.387686-1-tariqt@nvidia.com
> Signed-off-by: Leon Romanovsky <leon@kernel.org>
> 
> [...]

Here is the summary with links:
  - [net-next,1/1] net/mlx5: Add PSP header extension length match field
    https://git.kernel.org/netdev/net-next/c/12da9ec44209

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


