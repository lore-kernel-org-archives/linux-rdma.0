Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985815;
	b=oGGKvJl72vozTx6zpeokP2q66yyvv2EjqxCfBGmXug7LKSVnF1CKa4rJKGF75nonlI6C
	 ouOyYnN3NAjN8E+cCg0mTJOaSNrImeH1bEdsCsngHa95JX5HZN7iS8wlGVaSVeJknjEgs
	 0WKbatzTUQxfCV4oV9sg6C9C9o/HwDCh0yPuEjlVQZyr9SpuShRVfmIQ41c1dFHvvFMdR
	 XBQem/pwKhm7mgrvP8BlxvfFNkjZT1vhgwQDsT55SBwVx7Ehx+C61q5kib9bgndMSmnAD
	 XlpV76rp+7S3cGzn10CIwm2DbAN3G4tCUkic0ghRVRJkpMaTa43wTfF9eP8Rcgvltrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wUY2dP2zhHKMj8333vH1nJh9shqBON3c1/CXtUzEPRA=;
	b=HxWRtVgyIrUFBMmhoW0fQl8JBN949xmYODw+WqTQqrI2W/29cceDiUseNFgjMQDj6f0Z
	 X09CIQhHT0TCRLhhBUGMxFnUVuvPXl9WJ38/7kICQz9srRhMq6j38rDOEFAsktxJwjz3G
	 ncV7zNqDjD+5QmgptIaHWHFEcl2F2EvXTIqODj2sSIuOlWQWv+7ymZN47lmRKgF1stAjX
	 vRYThcwwrAaS6OFAJyDWO+9eE/qp0YOdR4fbxUJqkVD8Wd5tZ8f5xMMZdNsPjsGTQcjlT
	 eA5rKuPyiZ9Mk5wSD1MwPvvnorecOGg66Kxlyv7w0FYVmMNyaxEw/V+px2uJ9EivSxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxE1y9dd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23BA9606A33A;
	Wed, 23 Dec 2026 00:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oxE1y9dd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1FDB1F000DA;
	Wed, 23 Dec 2026 00:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797985815;
	bh=wUY2dP2zhHKMj8333vH1nJh9shqBON3c1/CXtUzEPRA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=oxE1y9dd97Mir/B/HnOfBhxM+ijM5G60Wb8Na52yax09DXCQ00t7TgEd7jpiaQ6g+
	 4FsjUj1TJ8ch1R5TVhZj2oB0+44c7Z05jiMCSXxmchPJhv+g4NPykLhOKpAxUh8Qbq
	 8DmKh5lC0w6b45Xg3nz+ofAKS1aY6cAoNqpWGgBLIzky3E5KuhO1Ko+YpZrLPRKq7K
	 4RuY/ujs9llo6HrvFHgy+wpdkRjcsKqXSaNgOJ2e5SG0vQkPsJlhllmmntHXAdl/pL
	 LuBrEbeoaH+zIEu9ZQ+1AAW1HSyFLYFt35mOSWk+r9coRENZ0xdjBrmUhP0gI7uQf1
	 sheJPoTQiViLw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9CA83808236;
	Wed, 23 Dec 2026 00:30:14 +0000 (UTC)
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
Subject: Re: [PATCH net V2] net/mlx5e: Fix shared buffer size underflow
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798581350.1371170.3349348972433797489.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:30:13 +0000
References: <20261221093646.3176788-1-tariqt@nvidia.com>
In-Reply-To: <20261221093646.3176788-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, alazar@nvidia.com, eedmunds@nvidia.com, gal@nvidia.com,
 leon@kernel.org, linux-rdma@vger.kernel.org, msanalla@nvidia.com,
 mbloch@nvidia.com, moshe@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 11:36:46 +0200 you wrote:
> From: Elliot Edmunds <eedmunds@nvidia.com>
> 
> port_update_shared_buffer() computes shared_buffer_size as a u32.
> When the new headroom exceeds the current headroom plus both pools,
> it wraps, passes the "< 4" check, and the wrapped split is written
> to SBPR. mlnx_qos exits 0 with the pools reading 32709/32748 cells.
> 
> [...]

Here is the summary with links:
  - [net,V2] net/mlx5e: Fix shared buffer size underflow
    https://git.kernel.org/netdev/net/c/dae0e29a066f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


