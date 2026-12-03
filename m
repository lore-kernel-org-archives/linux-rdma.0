Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272811;
	b=bj3LmQfE6fvmG3rQXbDhLTRBAZMO6Phdueko9HWfKHmt210ztOVfua84KkZxP4x0IrF9
	 oLryzRUzyGegyGpDKpYEMGSt5utWy7ghVc+vucdF2W4bZsQY1pxgUdn/dGsDkqbv00X/q
	 Y+WyWSei/rI+W2A5eJe1nRoZioR4Zk5i/k5RZ8s37RTbAIb3yuLbLFo8gvVG8gxNf5HRN
	 mUJHWV94VX5Rh+hFifrIo1WNL5EznXqgjypcpQ1lXWA9O8dwFx6s+c6ffZM6CDUGLrHnl
	 Vgf0DUtYVOK0xyVWkdzT2DSQgggCvBTHEMfJ883hg1yvLiZno/BTp2rgxPzDRXCDKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272811;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gfnc2vDfH8tVydGDwhkB7Id1h0A7syXmB0qrKhOz7fE=;
	b=IjqngFofnKpxJ6FC3tXqoyRUt4y9JDSCoGrX/7lp/0nEX88mou1wwCKGFgq9S0Aiv20j
	 UIWxYIro2M+EzEFIu34Lhd+ttCDv63n2jE1BBODSTFeMj8DcrD4zmq7IeRBIPKsPDEN5S
	 NTS3sOza3MbvxnAv381lujPuRYMhyTMBEUYdNtsxaRaq7p4V/j5eOspzy/wS6h6rArxa5
	 gB/iLzeVtLB5SyDshwl1cqfYFVSGcjzO8G/SCI9ZC2Z/Ug+XOkiR/dpxAoIfUEyNUhnji
	 Mcfy8SYelISOeBYfZ9KX6whJ/FwCw1CPCg+ji5Rbkuk1JyDgRRwCHQ4SOdGRaFEg3tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz9UY+Ep;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0480606A684;
	Thu,  3 Dec 2026 04:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kz9UY+Ep
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8A571F00896;
	Thu,  3 Dec 2026 04:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272810;
	bh=gfnc2vDfH8tVydGDwhkB7Id1h0A7syXmB0qrKhOz7fE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kz9UY+EpFwuAgixmFzMoLPMd2j5opKxgm+/Kst+C3yX5EBoAEpiRS7zGAhzKRxyPt
	 dLaBjVi2A+uf15HtMEkUePtbXTTf3bgBTlQKmXEboGJLm7Shwu91k7L4Cmhcm9ihZH
	 spYhl/cJHDbo3wDcGAx5r/hJSXt9ERTnhlvbKVr3IWdzJ+j1+rwei8FLbnUeN4gTdI
	 U53bO3tu1cjnlDbLePHZ5uB+hszSzLuiGgrFobYATOpcBSwDRbK5HOoc4mX/0mmVvC
	 laCGzOlcecuwRn0VUCovIo7wk7zb+nFdrFbrK7s/9wv9o0Zqn675Ns1I63gZHGGhb7
	 Tqu6S5v+HtubQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8053808236;
	Thu,  3 Dec 2026 04:40:10 +0000 (UTC)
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
Subject: Re: [PATCH] net/mlx5: Free the table after storing failure in
 mlx5dr_domain_get_recalc_cs_ft_addr()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627280924.2359732.7508204986263120904.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:09 +0000
References: <20261126132229.4028110-1-fuwh1120@163.com>
In-Reply-To: <20261126132229.4028110-1-fuwh1120@163.com>
To: Wanhui Fu <fuwh1120@163.com>
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, kliteyn@nvidia.com, muhammads@nvidia.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 21:22:29 +0800 you wrote:
> If xa_store() fails, the entry recalc_cs_ft has not been stored in
> XArray. Therefore dr_domain_uninit_csum_recalc_fts() would not destroy
> this entry. Just call mlx5dr_fw_destroy_recalc_cs_ft if xa_store() fails.
> 
> Found it by a self-developed static analysis tool and compile-test passed.
> 
> Fixes: c0e90fc2ccaa ("net/mlx5: DR, Support csum recalculation flow table on SFs")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>
> 
> [...]

Here is the summary with links:
  - net/mlx5: Free the table after storing failure in mlx5dr_domain_get_recalc_cs_ft_addr()
    https://git.kernel.org/netdev/net-next/c/f9051caa1eae

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


