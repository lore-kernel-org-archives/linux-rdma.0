Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798598469;
	b=ZWFM9r4Kyn0OAvfF7D8wKhrl/qDU+b3WbszbpXil5YkP4rhTQBpqPRHaNXZGDSD5Ln/8
	 GaZcQ5FR2pe07+BvYJLo867Cle5zEQE1LjeTRLHNySfa7zD4gBZIOs6dsJqcmLnYlN+cN
	 VzasO/SYC1e0NoLGT5VlHBXX/JIaaka5dU6U3bf4o8pZPJTK3ye3ZfW3r/OOtP2U4sWq8
	 1QCUPUfLyTEujRs4hfjG+K2XCZ3hGkH22WzYgh8MMeEJx/5GzoOTplUUzmQUpQ9YmBNFC
	 tDu1FPhZK2xvU/hfN1vx1HJ6nU8bgL2Y5nJ9iQlGAi0vA/nMlsoHAS25jAP7VLkj38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798598469;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=9eXhrAPRgE/fxuSXXCDasM94iBhzMUiVHLfoIJmtQ0A=;
	b=DFNwHDA4oftolRHy0YiOck+4DTDONU/bigxeB+uhF1i4SXKh9S+X0Elf64N8GBixZV7y
	 QQ+Nsqrw7svwyTPvzQ6j9QoerUm6I/F3eiIig4ORRGjcFhb6v7ensQyCOR5Ht2QHXG9ft
	 Oq9ADLAP1Gdr0eBJBea+/MCD+22QRPJQRMurTY/hqH9cNeNgjEGqyqNK/a1X7EtKPT6KG
	 Lat7nF1qmnXnpdFGW7XMmMbWzBQKqfYMOJnk92rj/5iTMYy/v4UkOGBGhwCFPf1JGOpWN
	 pezgsokTCOmdlGUaFnY9vCQjl8HSE8ByyZrO++6vvCrIaxZrF0D2NXv0HOMKjyzDPyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omhTmPSS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA13606A68F;
	Wed, 30 Dec 2026 02:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omhTmPSS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47E1A1F000D9;
	Wed, 30 Dec 2026 02:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798598469;
	bh=9eXhrAPRgE/fxuSXXCDasM94iBhzMUiVHLfoIJmtQ0A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=omhTmPSSHTXBYjirGvhmKKFYcHw5UqveoszKemXv+5g4Hqx0PCAiYydfRd6pQBqO6
	 angaGEaUEhojKmgh2BuB55wSAtFQ+Fu8c1e1W9kI8XcRY+vEPEttT6KOPOU9ipeg4I
	 GPUUi1+JHjk5P/aQSbV5AuUqpty/u1zj7bdAo6BMsA5p39I9RXMwHshExICJ6jD0ZX
	 EDBkSEKG65m3xQjYT2F0yLMCs4wndTAiCuU2UZVdpcB8MlQWgT3lGl2tS4O3zExyhf
	 XkFw9KDZVmacJIv6Mtp0T9DYppc3DRpe+OYQWsrlRmHDibnsmoXAs3zxIfro8KLOcu
	 rX8IWLH/Mslow==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D00E380820F;
	Wed, 30 Dec 2026 02:41:09 +0000 (UTC)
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
Subject: Re: [PATCH net 0/2] net/mlx5e: Fix some feature inconsistencies
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179859846778.3146947.3294013964032151295.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 02:41:07 +0000
References: <20261221094359.3187621-1-tariqt@nvidia.com>
In-Reply-To: <20261221094359.3187621-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, bpoirier@nvidia.com, cratiu@nvidia.com,
 dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, roid@nvidia.com,
 saeedm@nvidia.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 11:43:57 +0200 you wrote:
> Hi,
> 
> Fix some inconsistencies found with LRO during profile change:
> 1) LRO timer gets reset and stays 0
> 2) LRO feature gets disabled and user has to enable it even
>   after switching back to the original mode
> 
> [...]

Here is the summary with links:
  - [net,1/2] net/mlx5e: Initialize LRO timeout for uplink representors
    https://git.kernel.org/netdev/net/c/7f6812450946
  - [net,2/2] net/mlx5e: Fix features that should survive a profile change
    https://git.kernel.org/netdev/net/c/c7fd2e67b4f2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


