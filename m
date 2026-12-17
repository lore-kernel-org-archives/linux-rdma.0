Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543614;
	b=N0neR4QbmNrdDN3vaCg4tjeg4gkHpnOg2ZwntPmzncJDsj9YCSDa16wt6HW80OU5/68o
	 zt0YGxaVE+gARtVLFfLOO21I8VxDEKtZlWfwxb6EUjA0YIESEezE+tfaJq55V94uTUi3V
	 rktptNd5BMu1HdMKXd6Bt4LxymNZ3bzGY+i1ydNJd7VjiXFDvcEKlhGZ4Mm1IaCEBZl7d
	 M/LuQvKOqwS0QtmOvqu2CrENTU3CSyBz8rHrFPSbMp2yXur6woO2bp4VUD2OMTS5hr0h8
	 vpR2LJoseLg44+dX1DXSsbGrUPKZbelHKGQ0HPX90y/7SlKhiZlbUgTXqqNF/teG99A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543614;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rvCd4/8MV/SknZjQSsAU34C23LJp2ICb3+xYExFswq0=;
	b=tTOfOtPv8Lko+lZAf/BDOWdxpcnKPlX8GiIrxoHaW/taUgn7DZvLSN6edCUCI7LQS8Id
	 7o104f9WHCm4gabRR8prxUsDmwrEFQyVouExQXqir3ZNc5dr+efYZhDN3jcHe+nAx98pL
	 h3LZ2+FBlVyfwPEqFHpHmfPwqcIbL6PwclZZr4xPKmQIrSaHFzS781xjvYje0D29i83WE
	 aXkOcT2J/gR41X0eL0d+8R6na4dmRVBKPt0f5BdODFRymIpzRnyYx7j2exlqpyLGHFsEL
	 1ywWIsl+6UbCrlAFi8zJWIfhU0OAeoEfC5VM0uadnZwaWxc/5MMUs8Ug1J8PY/SlJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTD9Gfji;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445E606A681;
	Thu, 17 Dec 2026 21:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTD9Gfji
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79C531F000D9;
	Thu, 17 Dec 2026 21:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797543614;
	bh=rvCd4/8MV/SknZjQSsAU34C23LJp2ICb3+xYExFswq0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XTD9GfjiAs4OTzo43s/bu+dyHkqboWoagixPsBv4e3XlboY/Hz1hU3DtsGR3q8bcB
	 CzQnaAoE0LTE9l/Vv6Cn5C5JyFIKms3Ci14TPPW2KHiMqZ/vdrzwzyR9J9cQafFUbF
	 OKz5B1s60OhLyc6pOglzSLDtZtps2efvzOcV/XIM4vFf4+jPNkDbQgcexqhun+2Zkc
	 JygTln6sFKD0Wh5Zcq8aQZnEiZ80nL4k6qy5iCbXSBb3oH4NrG4MZnoX/4H24yJOzP
	 aNm9D9mr5Ph83sFELE/MqkKz6M+aT4CJXWea3FFzZzZHVx7aql18xUMZ4C/HxEUhya
	 p/kZmqzH3oQXQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB92380823D;
	Thu, 17 Dec 2026 21:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next] mlx5: Propagate data direct notifier
 registration
 errors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754361299.728182.4204178468454791021.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 21:40:12 +0000
References: <20261212042819.1872-1-lirongqing@baidu.com>
In-Reply-To: <20261212042819.1872-1-lirongqing@baidu.com>
To: lirongqing <lirongqing@baidu.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 12:28:19 +0800 you wrote:
> From: Li RongQing <lirongqing@baidu.com>
> 
> mlx5_data_direct_register() ignores the return value of
> blocking_notifier_chain_register() and always reports success, hiding a
> failed registration from mlx5_ib_data_direct_init().
> 
> Found by code inspection and only compile-tested.
> 
> [...]

Here is the summary with links:
  - [net-next] mlx5: Propagate data direct notifier registration errors
    https://git.kernel.org/netdev/net-next/c/055d62948c2a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


