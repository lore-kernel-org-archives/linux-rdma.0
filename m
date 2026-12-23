Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985813;
	b=1zd8dCKZUX1ZN9UJoDDtFBpF0pzj0Uf82GXt29o2Yhn/yT4NvQ2Xd+UnwUtYDwKt9Kyl
	 csB4/ku8CU37zuUzJy8jgNzYuXx9xVa7Yvefl0rgCsdINRZiS/ATU9eYMzE0hy4vkOvQR
	 WKvNOQJ8rAqEdQgMbAVzHjWtn7XBjjU8HE201uSid+wdmv8n2/DoSONvxjX2wM/b37EQF
	 DbKIecDCKo1sKqz5Th6tweF59mzGHfjA6ZMHpjnSnx1tR+n4YnOATEss9gevpumweFkvG
	 ishV7T+usEpDRrCwIHOGnNX+JT0jlQRGrTeyVNNmz0zBl+mdaLnYDdmIMCdzHPsYfcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985813;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=FDAZjN0GphiYDBMHrokjv6QlcU0WG3qsFUN+AjjhZUs=;
	b=Q1w2zF6WOPLKDFJ5pwfdpXXD9p4RFipvlpJ9Wgm6uVNGHWrTxoZDLW12wDsIMxbGob22
	 XF0XnTXU9EQWxiwD3BIzxC/F6xiSCLnK5rHmaZQpV/AIyn5X+yNjXRCdFFmE8ZFl44zZD
	 77CoBkLjpsFRXtqEjO66qZMhwBbQ9RRMa1GtgK4QzcAV2EIrEBvA7l5Bi/ix0//P7Pgv7
	 q7dHNpFe11splOZlZXHAccnhV/6fgWovqyHA4L0nFARC8bEZ4CNa1w6fmEgfBbf5Hs+jV
	 eFbTk9X1jB7TAep+n/iBdhkN5CY9CZLJy7KQbVWdnkKMa/hRoKP8n5xwTgT2CID72vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmPMpazk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC877606A336;
	Wed, 23 Dec 2026 00:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DmPMpazk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78BD41F000DA;
	Wed, 23 Dec 2026 00:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985813;
	bh=FDAZjN0GphiYDBMHrokjv6QlcU0WG3qsFUN+AjjhZUs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DmPMpazkbHmY4AUHfCrTdff83gU+R0mT4/xyX6W23eSaL/14bcMtfR0k573HAzMxz
	 wtBFyQTvQwmDkSpw/zHKoq35dzd/FTUuAXC7FsbzBZVpXAo7gaHq/mkb2lCZzLw7/e
	 LB8GQBwoRqD4gRMpUtdaeMLByY3ClSwR4fb1jCcpHChBQ26U1GxtYEcXtYj/86u+Qu
	 Zds9DvK174EALFkPmkxBwHlRce3am7pHkKkIKAmL+jat1v+ciwAAc4RfCEiJrxbKrV
	 +J2yg0mda0mS8yAp2NscEHkn7FZHS5txxBtuFXW8sWqSBTq5sxTrtRlX9kQvwVbXqH
	 HTMNanRP/a/AA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FA753808236;
	Wed, 23 Dec 2026 00:30:13 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: Fix uninitialized MNVDA buffers in
 total_vfs
 set and validate
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581199.1371170.95922242930477046.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:11 +0000
References: <20261221063655.2990359-1-tariqt@nvidia.com>
In-Reply-To: <20261221063655.2990359-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, dsahern@kernel.org, gal@nvidia.com, jiri@resnulli.us,
 leon@kernel.org, linux-rdma@vger.kernel.org, mbloch@nvidia.com,
 razor@blackwall.org, przemyslaw.kitszel@intel.com, rkannoth@marvell.com,
 saeedm@nvidia.com, horms@kernel.org, vdumitrescu@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 08:36:55 +0200 you wrote:
> mlx5_devlink_total_vfs_set() and mlx5_devlink_total_vfs_validate() query
> the global PCI capabilities into an uninitialized on-stack buffer. The
> read helper sets only the type class, parameter index and length of the
> configuration item header, and the buffer is passed to the MNVDA access
> register as both the input and the output. The other header fields,
> e.g. access_mode, are sent to the FW with whatever was on the stack.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: Fix uninitialized MNVDA buffers in total_vfs set and validate
    https://git.kernel.org/netdev/net/c/3a79b2a5f402

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


