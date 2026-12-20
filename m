Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797732627;
	b=tP4ZupQH/IiBuTT9Dd2Vvxb8sdQf67+h2Y4b4akgdPpdtNQ2Nl9aY2r0/gk/6ylvK2uq
	 K7i+4lLBX9gkkEDQ/GkHbcubq5R7PHUoouKjoOTcB9sTzjous5aiXTfmpTUNh+fDzkjqF
	 pNZpCstI49SgDfVWo4GFNOOwaGVGkqn3XZC2MYeMLJVkXof/1z9nDfDATmmtelVrMvli1
	 Fix0NgISnDOur/P96bvCq5/xUl0VLQ59AoaRvU9tMWYtWDJRwl6Ex6KMLcCvHsK0L3gBs
	 8kAC14Ih2xTFQnH5zO92q8LMcyHGQQEq9SHeOBude23ddpRedScV0U/02pYs3qcK0Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732627;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Bda1LGKtand+OG1tpeF0q1urRHmI56/0tXFjCSVRXCo=;
	b=HPHEUuC6W4tBhUZoTJErmkMnB59+C+r19I613vzQJW/xyU8+ZnPDi/96ZACVJeK8MRcK
	 HLRIGvn8A4bYwhpwmLfxAnF49DLq7tieKhvJ2et0q70QqaMYEo9CL/DJkCzbNkWW/rXk7
	 ZgMdqhXoL7a94RuQe8SLv3tJDH96LKwQ67eMd4B4H6g8z2kR/uN5Lt2FkOsqdwhJ7WvkF
	 QBwVKn0RkU7xoKM/m9Y3bpP2mOz9RBsFMOYWecXz0V2dLqR5WtUss7SDHgaBxLJWYK6po
	 FXr+vp7eeY+J/zx1Gs/jZXnzXMvF9usECQjKXZektyXbcJlWste5T+Ybke6HQhBffkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="EGjdr/SG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692FD606A333;
	Sun, 20 Dec 2026 02:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGjdr/SG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F25911F000DA;
	Sun, 20 Dec 2026 02:10:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797732627;
	bh=Bda1LGKtand+OG1tpeF0q1urRHmI56/0tXFjCSVRXCo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EGjdr/SGLP//o7vq8UhDfHvwnxcQxWNiylpcH/48kE/O/ECflf+ul4u/aVBIrEIZm
	 0OPvtLUUGcgMbLSd3eE1iXyc5U4c3Y7DLWl1Ju5IWTevfUjRtno67/Hnx969Ce4paq
	 bq2WBLnPf46M2dKK04MaxTTls52tZqIWi8HxiNp6d86a80l1jAb8D3Io6zrL0MZ0nv
	 BTXpE890viZWdN1v59/bhyJDFlND3h8q9BGhhmId3A3EMrqHa1Qg4gillWu2XBe7Tp
	 bXAcDKHMDcfiTOOwe3hYVB/dXxbA4MADLxtnEOsdPzEsENYP+U1kvx3Uh/K4rISRL3
	 s8k1tG4eGWOfA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9AFD39D5FDB;
	Sun, 20 Dec 2026 02:10:26 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net/mlx4: omit unnecessary memset of netdev
 private
 data
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773262538.2575760.5664106082838811011.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 02:10:25 +0000
References: <20261217103902.16832-1-tklauser@distanz.ch>
In-Reply-To: <20261217103902.16832-1-tklauser@distanz.ch>
To: Tobias Klauser <tklauser@distanz.ch>
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Thu, 17 Dec 2026 11:39:02 +0100 you wrote:
> alloc_etherdev_mqs() zeroes the netdev private data when it allocates
> the device, so there is no need to zero it again in
> mlx4_en_init_netdev().
> 
> Signed-off-by: Tobias Klauser <tklauser@distanz.ch>
> ---
>  drivers/net/ethernet/mellanox/mlx4/en_netdev.c | 1 -
>  1 file changed, 1 deletion(-)

Here is the summary with links:
  - [net-next] net/mlx4: omit unnecessary memset of netdev private data
    https://git.kernel.org/netdev/net-next/c/25e8057d50c8

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


