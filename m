Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789407;
	b=eJ/6L0dILDQNjFpKLG8LECiKl7XIM4bfANmk/SyoqiZu/t2uKLq6P/jiBZu79cYKZN1G
	 hqqrZSGv1VP/hu82nK3arDvbi7tHq2m8Fmm8VDl5dLzdYI4EHRWVhJjCEw0Sb2c2GSXEe
	 nIgJMus7lFB8z3Wm1AjQG2xlY7nqi9GaTPu/imD/VVNa4r0CMT0ZBCS2PL8wM2l50TaCr
	 cFptSV5EjrtULrHOKb2GcrDTXd0BdG0gnMUjoBrbG/iHIo5rppBn3eBjrUjpZry3duUGw
	 upv2aQoVoMo0wOnk2vcoEG/X1efVXTK+0e59rkldVBPmlkLGBnhJ+Itsg1VYGrGgLyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789407;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=WpS1naiSYSJkQ/vfgmX7F5bD6fMpQv6SXIj1emPPVq4=;
	b=tlT0qb9LeKr3fmGM0iKr6B59Xwq83Ka/8wnrYWrLqKZHLZCFpOUWx5E6f1O9vJcvRGiR
	 JGjvuOb/i9ZBDO4AoQpRRJVsJtVE76ra2G1FST3vzhfeKKOw5+c6YyLl8g1cNQnRLB36Y
	 4JOQDrPcSlcISm9n7knqebIRpHg3E0Sfj0jUUsHXDqNfv7WYIFlK8MIGG3WtYLyj4uhJR
	 zJq3wS6vE5LMVk01IV/ZzQb8ent5bg78LsX3ivTOHbHSztFqD/G4cINVudM4numYrSvUl
	 XOcRFMBPfQX3RFzThBu28tVMCF5FD/OaKqAd/nOxMEFYjm/tygPdQR9PKRoybliw/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7xZEEny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6885606A31D;
	Wed,  9 Dec 2026 04:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7xZEEny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A068D1F0092B;
	Wed,  9 Dec 2026 04:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789407;
	bh=WpS1naiSYSJkQ/vfgmX7F5bD6fMpQv6SXIj1emPPVq4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j7xZEEnyPhqnTCIL8Xh6lDsjSjy/HePlc7QX+jQRf8hMN6jnvCh/arLi/ia3uUcyr
	 MasdGBac+ggIwKe30L5FtWJp1nhhOUsUaQ0+n+xu2Z6L/odry4wFNE3Wy3QFqpV3mM
	 Lg/WhQAAAj5ru0hC9VBdvkVAfCkkJihqwpOxw8xPuevywY0PBLgUdpzOKozCtDw/Ou
	 BLhimeRdjFbmsOArNMpeIydPtkKoOJ4a6A85FJgdcsJ9bXh3ruczs+/URQ1QZxv8XS
	 Vbmnryuod0ZOO9jMpmEqQXrgha4xhhmYIOZWDvvajQSxFhiR17foN+IxZzdjHGaMST
	 atJoB0cbqrXPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B073808236;
	Wed,  9 Dec 2026 04:10:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: Enter error state on surprise removal
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179678940615.1613294.11723296354123798157.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 04:10:06 +0000
References: <20261202194317.3593082-1-tariqt@nvidia.com>
In-Reply-To: <20261202194317.3593082-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@mellanox.com,
 moshe@nvidia.com, parav@mellanox.com, saeedm@mellanox.com, saeedm@nvidia.com,
 udar@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 21:43:17 +0200 you wrote:
> From: Uri Dar <udar@nvidia.com>
> 
> On PCI surprise removal, remove_one() drains the health work before
> tearing the device down, so the fatal health work never puts the dead
> device in error state. Work already posted to the device, such as the
> IPoIB multicast leave MADs sent during IB unregister, then never
> completes and the removal hangs in mcast_remove_one().
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: Enter error state on surprise removal
    https://git.kernel.org/netdev/net/c/2a8133b10d21

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


