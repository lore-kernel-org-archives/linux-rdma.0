Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797308886;
	b=Bovd+LmfMBlegbGn3g8Lsvr8nF1Wqh4T7iED68Lu1fvfCu43okZJmzmsNt5WkyoKWwk+
	 O2SQVjkyJo2irJo9E+wTc0AmzDYIBlcYGu/8u0zGwhZNjeP/lZHKzt+HOfNQt4AYPOryL
	 AC2y3j+hVA3BVw2SpOGm4HBnExYzsBIy59Bow54R7ec5pVZkMZ51MmrvLw+p7tgr9xyOQ
	 MRL30FoWWrs3JsA42VZXXpnPwO7kgf64ZWTeqLBppLp56hHvAVnNtjiK33n6ARAZl3Vmc
	 fWjo6zuz4y2xymULCXnyl40UadI6MNAcyIF9VreXG0IL2k1ZvUDo8mcjNLdl38qqRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797308886;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=r5yoECQ+f/YZcfIYlmRlgre+aGhetvxM5GDQj+Ke3I8=;
	b=2UHR7Bh9SozzsP2B36heAQHEiCd7wKc8PPFLrOoGIKshSLA+DTFjmWTZ79RlLKqSEM1g
	 SlALISLKRIWa6KDrpgh+TLwL4dH5puWeZjqSwK9Mer0gMRl/6ZPCnfp1vRuvsUbnFKWm/
	 bQPy0CAkSwTf+od053LFHezm39OTaKXnMfPwhCtjfnY4Q1z32LHmrdxaUW/T6FfpQtg2h
	 U00IizCY1lB5PQ4kju9lkcU1vMiwen7x/+x9LjSMHBSIUCnOqYy++JKIlS07NXPveMHKA
	 kPbMn7X9Tn6CtjuK2hiQL/Eef6Q4PexGNn/V2WiMt4trzhaft85Pr2hMRqSAeX3r8Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBABqXfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D22F606A31D;
	Tue, 15 Dec 2026 04:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBABqXfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E17061F00936;
	Tue, 15 Dec 2026 04:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797308885;
	bh=r5yoECQ+f/YZcfIYlmRlgre+aGhetvxM5GDQj+Ke3I8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cBABqXfP7FOG8lLMQicJhPlqcoovlFsu/WACD2ILJFqdKCr4LyFI9JZsyIzqWR7ez
	 Sl2Gmbf7imLbphCCWSYi5tcEkRon2+O1PMUEHCJCMLSA2kNgZ0yiQJFNhxAIjRve+7
	 98uFhw6cAbzGpOdEQv9ntgJ0kxaC1tUzdocbAwRsr+in/cbw5JKabB8E+rVFJMZQC1
	 Sb4hSyl8hA3XZPkU+1NMsNS+4AGobKmKcvxYXd+zXH3lvWyEVuHHIlfYWyPRdELHmn
	 z1qJDhpLC+BgUMw0Vu8kfPezMG0SnZQURApvo3ETDSJOEXEJp7ivnh/LazLPgZnCeh
	 6XGnzYCJ6Zl9Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BBC3805CF3;
	Tue, 15 Dec 2026 04:28:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] net: mana: Add CQE polling as first level TX
 timeout recovery
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730888439.3852554.13115254439672455214.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 04:28:04 +0000
References: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
In-Reply-To: <20261209071129.681698-1-sahilchandna@linux.microsoft.com>
To: Sahil Chandna <sahilchandna@linux.microsoft.com>
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kotaranov@microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, gargaditya@linux.microsoft.com,
 mawasthi@linux.microsoft.com, leitao@debian.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 01:11:15 -0600 you wrote:
> The current mana_tx_timeout() handler unconditionally schedules a full
> port queue reset (detach/attach) whenever the TX watchdog fires. This is
> unnecessary for transient stall scenarios which can occur when the TX
> completions are already in the TX CQ and only the notification for that
> CQ did not reach the driver, for example because the CQ was not
> re-armed.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] net: mana: Add CQE polling as first level TX timeout recovery
    https://git.kernel.org/netdev/net-next/c/80419ac0a225

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


