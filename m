Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745425;
	b=jwA/UR9vnC/+GabBNXOFjFWfJeEHP20pfD4Jdvf1l00P7RlfpjuP/JuxW1lHrGgo791H
	 amBlcp/Hj/F3TgSKn1cM+ij/qYjK7KH1x28IJH8wjrW/pqoMJiqGhMjnHTGn7ZIdc8QsY
	 ACtwgIjVTXAtiOGwZb+K/BumKXhEd1Wxs3i6UAEzr+MnWpwir8+Hx9L3635cd1j44DC3l
	 sEeD7FBLlnuDjCQdIwkp6lG6wzJpA6GxRIjUlYyiE3Zjr7P8fFFXoGCzD6QjIc2dEfeTa
	 R/j3KmwcTUfeQ6uCp/pp9I7lPwdwii6xR6a8z0RMox7ug92iVYw9obrszDQwBNX0EDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745425;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=zaPnYjUaV1HMqmfuwpDmOj9tZWfOEDjak9CHxEsUsgQ=;
	b=xyNBBIjpxaW7MOitr6bAd0vnGevbiSdSJqwumUolmakUhGDwEKKUbY99aL5fwPL1r3RB
	 cZr3zHifT66w3SzD8B0gFoN33a+86ntUg/PH104+JdPr/DpE9OvSDSuMLWushmO76klKH
	 J+S//zJUDeJ0C7QpOpQsRfwzpKwc2NYO4FROyJZL4zjPhWvA01VlddvtZoyDOU06nR3DM
	 wwDrrN1DosMzcvMGaCa4D17MfasAWFKunvwAMV8gztCL1Z/Bjty1pr45ZvP4Q2rTpkr7/
	 9TIdsFgt6ucmQpF5cQZbpNavlCNjRIzCU9ZdqFYyOrEsK/aCpPcNtEq5+zzUA8hqUsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVH66OEW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675E7606A6AF;
	Thu, 31 Dec 2026 19:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVH66OEW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 443531F000D3;
	Thu, 31 Dec 2026 19:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745425;
	bh=zaPnYjUaV1HMqmfuwpDmOj9tZWfOEDjak9CHxEsUsgQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MVH66OEWXY6P1z7Vx9VrNGKKfvqohIKG87+5k9dD33rougEq9idzF68Yd15+ojXwI
	 Po4CuknONdydycALRFuM5hS9jkJ1hJl+Ud5Ykg6QQQt7xAFCVoJxYWrHw1zwZmx5qY
	 3Rr0rQPOsXVTkWXXVl2PVO7aqkujifgCCb7vVcK5jMST9VhY+0JV3UD5vuZVnqTuIp
	 YfA4zUWuHNYpkRAvjEbQne3vrxdlkYExWMcLZXUBukL2qz4IyeZBKlItn2dYgQWVMT
	 pZouzlAxJDDVwDgpxW1EpenqAmN1mGg28WyOR1pjt01+0b34/KOuxqaICE/rzkviU0
	 fLHDVCYlhY8cA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D72F380820F;
	Thu, 31 Dec 2026 19:30:25 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: kTLS,
 Disable TX pool resize works before list cleanup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874542377.4157065.15152349094713638944.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:23 +0000
References: <20261230135313.599979-1-congei42@163.com>
In-Reply-To: <20261230135313.599979-1-congei42@163.com>
To: Sicong Huang <congei42@163.com>
Cc: netdev@vger.kernel.org, saeedm@nvidia.com, tariqt@nvidia.com,
 mbloch@nvidia.com, leon@kernel.org, borisp@nvidia.com,
 linux-rdma@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 30 Dec 2026 21:53:13 +0800 you wrote:
> The mlx5e kTLS TX recycling pool dynamically adjusts its capacity via
> two work items, create_work and destroy_work, executed on a private
> ordered workqueue (pool->wq). Both workers serialize list mutations
> with pool->lock and requeue themselves while pool->size remains within
> their respective watermark thresholds (<= MLX5E_TLS_TX_POOL_LOW or
> >= MLX5E_TLS_TX_POOL_HIGH).
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: kTLS, Disable TX pool resize works before list cleanup
    https://git.kernel.org/netdev/net/c/62cd3a67d46d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


