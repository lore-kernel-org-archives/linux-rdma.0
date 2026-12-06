Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796533205;
	b=sVBWuy+EAgTgcOMwmJ0wQR8bBOlVLUqHmWHmnq28fbAQd7VbXMTrRZbyExFxQo2Fn9Cb
	 is0G8Fm+GDbHcscVjYZfeWSr3GwDDBiGHpCFPY8Z5nSag4Zw2UkaaR127n9nUNgTi0wRU
	 NM1CXa6BPWRNwQUUvWVHTsFiBm4tSQaU2d+4ZTbry3OoZzr6CUl3JUpUFnAME3p5LoZvG
	 SK6LK0RzSIS+DZxCtjtuB67JRz6M0EwEeGJzQNR7eAbUzO74QnQDj2DvoZ5O2X77ozMnv
	 rQJwRuCCPYZo7NvwVEnBzpCqVN3SlgqpMr8g36QwNt/CVZVzTG839b/LaBBh+r9kX4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796533205;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=N9YbpaMJfjGDDS194wbEIdExtVl3dBRVg1fd7CpZkFo=;
	b=OXsnCg5lO9kIsalwEvheY5Qdn3sGGM6Ey06S4l+xOWEfhrIR0gWru+SvRE817i8NSQ6M
	 fJqdYY9ZavmxY4LnMINAFaVFEA0pQm4CoHkn7JknHlGRFj221+9YeLRFxQAkQMIwDBu6k
	 1t/62JCeOnntfBJxt/r1pmtV6ztvSAwezYEYKeZU6iwS6eB0Iy/5PNZAqF28Fux8I75TO
	 WvKNX0QlXuoZ5U5liRUeDRmS9BMuTDKmUCI40H/LMTyqyaYq/sQy7R3LSRmioj5/B7x78
	 DXErmobFfq9iGEZ2FC2AdnxNLP2b6jo3QstYXCXekYqaAYYGs58xr+SnnjkqmybFfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQtBciZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5A8606A31F;
	Sun,  6 Dec 2026 05:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GQtBciZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687801F0092B;
	Sun,  6 Dec 2026 05:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796533205;
	bh=N9YbpaMJfjGDDS194wbEIdExtVl3dBRVg1fd7CpZkFo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GQtBciZMERJujSbo8rVnVC8F2W0y3V3RqORTcWJBWfYWCLVNiL026GMGGwVAya11O
	 cC16uiok3cDrI1+heUkxjQsYh3/oBrttw42ghlX9l/t+lRJHQFKpT96rMID3mzBOq0
	 T8ksjiRgJqDYvPPMgkqM4LXK5A/oh/1PdxxExKMgib//CaX6uoJ8vmD6T2iVw7YltK
	 4ELTMe5C/jQPhbquKWAw9RR2E1vFuvTtvdZ3GqUdnylNe3gCw8aFBDEs0ilUjyibQu
	 I+kAXBjbJbA/cdKZ0DD04s7MdtkQQdHF2P2r5qT6i7Z3Za5nz5XbzDg/MB+xVZKVSb
	 4LqQPE1Sv0ZGQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B7A3808236;
	Sun,  6 Dec 2026 05:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: Fix RoCE steering use-after-free on eswitch
 mode change
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653320415.2487300.14328030847600222874.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 05:00:04 +0000
References: <20261202122656.3434304-1-tariqt@nvidia.com>
In-Reply-To: <20261202122656.3434304-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, maorg@mellanox.com, markb@mellanox.com,
 mbloch@nvidia.com, saeedm@mellanox.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 14:26:56 +0200 you wrote:
> From: Dragos Tatulea <dtatulea@nvidia.com>
> 
> mlx5_rdma_disable_roce() uses roce->ft to tell whether RoCE steering was
> set up, but mlx5_rdma_disable_roce_steering() frees the table, group and
> rule without clearing the pointers. The pointers in dev->priv.roce
> survive a devlink reload.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: Fix RoCE steering use-after-free on eswitch mode change
    https://git.kernel.org/netdev/net/c/6902a2bb708c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


