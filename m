Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797981611;
	b=VxI4XG37MTGnttZeNnNtZFiww+l1cCh7C14SpweqHal294zJiPCB7/gG9Xa3SNfiC7HY
	 qypwPKtEo6mfdCvKfQDCVSH2jLfYE06q/3xhb+Bxr8bR+cfSs32jOpwu+6/Kwtnex7+0k
	 9v31lOwMrM4HrMBtlnrpsINmAvuQom59DsA3dK7i6Z61urhn5SYoaAWnmwMetmW8S4MCN
	 hdIHSd+yjNgNttATpqdGRpIcTMIjYOItFirkb/xV0PRSvBkoqm5wZiZT+sFR9lYy9lEv4
	 nUFfYr8IuiqgTizkge1+Skb5WHKIyWvAjkg8ZkpnhJCdgtnxqPNsNv+wv+lZIk7ljYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797981611;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=aVSomJgxKfedqqMoDOPWqdChnzZa3jG8hVqWq05ZQYU=;
	b=JGuTuso0Vbr79kuahM7zYjTpI5BdqSxUwoeFB8ziNttdbx+RLT+51zIqbSm5vPjmuhSd
	 TdPQ98+YKYc1wdBqObw3+ctofG9MwsTj1Pv1MfIU7uhtkARoFMOw8dnfB9l/8wUybMdte
	 NlLLz7ayDo56CFppoMVqXPpReune3QLlxblH4TT1isWflXuD8/1G3pzmIjctvFU+ERRDW
	 alACHs5PIp3nPMfdpBMrZ9qdScxE83WYl5RWmnLYWa5lV01cFRcx2nfM/YhoavWJciflT
	 KKZy0G4MmDX2qV4LQ++uESmXMu+YA3hSBj5EjP/fPUa+T9Cdy1md4LdIRjKv6NJvavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKRT5d1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1877606A339;
	Tue, 22 Dec 2026 23:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ICKRT5d1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 797921F000DA;
	Tue, 22 Dec 2026 23:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797981611;
	bh=aVSomJgxKfedqqMoDOPWqdChnzZa3jG8hVqWq05ZQYU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ICKRT5d1dGn2QOwXXNnoHZV/ulGTvCA9q2g7YNYbNx6q2yD6PQfXVBN4CzZZpKPqC
	 dB3uXo1N+j+t+DfqkPli1TMAK2ArzpjRx/0YJpp+fFcV2kjBJcutbdnCheApvOceT8
	 wYS6z/9jCi/nlw81NZBMVsPgBo9+9uW/Y5PZV5trLgjHCAuciUiI9YRIv3jFhSeBRr
	 L2/ikrES1soOdZFqHBJNXwkoD6+FwN6MfRnSqtBfRD6KLsihNM6Xw3hBSDiid0wCvu
	 /vdK3Vu2uf/SVNUe059VBlE6WdmDaPtTg3mDSqzVlYHpdYi40E65S3Q3Ntl9ZJHVwP
	 8rTmiWhbk+BPg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB7F3808236;
	Tue, 22 Dec 2026 23:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798160999.1339459.2833918663763513762.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:20:09 +0000
References: <20261218094821.965419-1-bjorn@kernel.org>
In-Reply-To: <20261218094821.965419-1-bjorn@kernel.org>
To: =?utf-8?b?QmrDtnJuIFTDtnBlbCA8Ympvcm5Aa2VybmVsLm9yZz4=?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: ast@kernel.org, daniel@iogearbox.net, davem@davemloft.net,
 kuba@kernel.org, hawk@kernel.org, john.fastabend@gmail.com,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, edumazet@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, bpf@vger.kernel.org, sdf@fomichev.me,
 dtatulea@nvidia.com, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 10:48:16 +0100 you wrote:
> mlx5e_xmit_xdp_buff() calls virt_to_page(xdp->data) before it checks
> the memory type. On an AF_XDP zero-copy queue, xdp->data points into
> the UMEM vmap(), where virt_to_page() is invalid. The XSK path never
> uses the page, but with CONFIG_DEBUG_VIRTUAL=y on x86-64, the
> translation alone hits the VIRTUAL_BUG_ON() in __phys_addr(). Any XDP
> program that returns XDP_TX on a zero-copy queue triggers it in NAPI
> context.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: xsk: Don't call virt_to_page() on UMEM
    https://git.kernel.org/netdev/net/c/b35b81bfe7c9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


