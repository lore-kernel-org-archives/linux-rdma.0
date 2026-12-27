Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798330210;
	b=rB+t+icWdXif6u5yjvz1SXvWoAC4p7jOfiIwyuQ1zZuYmmpeEKdu5BFZLy8qGJ2TdB+9
	 kcqBQFf5ToaLVIWxENc2b/DSQiO1lCWXNBE+azGYy7ESSqKU4YmO+b3GGfRhpD6y7qWRg
	 tPlV8NRqoRBHUSuO/iG3mxQpvXza3NrgIER4tTdQLwlaIBXENGp5OMTpqlVLD49cEdILw
	 I2ztrXuJhl5/htjJgbehF2Nn3NWHU/N6f7XnO5+H4dvRY5jtyg0Up1y1kaGVNPuCTKc9J
	 nBxPnksQaV3y9nSWxdv1cwAPh6UCzxRWJPCTZF6cHpP+hAdpk8SEVYevLn+pRtOBgzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798330210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=opulnbIn8iCzlarhRMHE2tA+JbpqCNCDEo7wLy5RVbs=;
	b=nUS3jj3SU3VMxSENmmFzZGfYfms5sW5Xom9iAK0cfBzqm85FxOFuQcodW0iG/30isVW3
	 /TrIQEjlkiP3QHhjzKYk+fCg82FqNr10STah0NuVka8ieKej7VhrxQkssI+SATzQTwXef
	 Di88HjnclVOEbiea0Jxcdx883fbsNentWmziATMQmjpdurvqYj8UcPRke+/Vl/cfWGXlt
	 UFs1PMx0mPHewb5mC9Ph/PwHLMpIV1gWCV5JZ3F2MotAZLH517vVllgGs50vk6c2m4ye9
	 VAxWNAFUj2sMgkML+zolUs1N0PPXNmSVkM6Zz/ZceqJWaSpveQR8z2X7fZXGyyn78fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfvHYmQx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A96D606A686;
	Sun, 27 Dec 2026 00:10:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AfvHYmQx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BC11F000D9;
	Sun, 27 Dec 2026 00:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798330210;
	bh=opulnbIn8iCzlarhRMHE2tA+JbpqCNCDEo7wLy5RVbs=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AfvHYmQxuXVe1AYaRrL4QyPTJ1I5DB3cTx3UcRnILkdj62tJWYB6+eQHJmxVZdztc
	 /pVdtHbETUnl4CT8xCZ/JFeu9yvaKpxzJUTu9Dedi3Li7DHN+ZQ9Q/+kyTsK0NzDyz
	 eRPEuC/wxWaZoS7nVQ8FVPKYwKg/0ozL5lNBrC6WvgezA5DST6C+bOml6BI+2jP2qh
	 n59CQVzLMoZ7JUztPPfEv6BSDjIUVsjMDKy2bZtZUxEiPD5lDfazRXKE49UBMFQudC
	 9NNxE0FWicMrgMqoiUZiLqjsyZ42iSj1ETZsrPOtxBjWhFVKmjDG1l/JaFTEoXU/1T
	 fm20T73gvkxZg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D08392653D;
	Sun, 27 Dec 2026 00:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: SD, probe the primary's eth adev only once
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179833020854.1086393.11469911746034925889.git-patchwork-notify@kernel.org>
Date: Sun, 27 Dec 2026 00:10:08 +0000
References: <20261221100800.3192090-1-tariqt@nvidia.com>
In-Reply-To: <20261221100800.3192090-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com,
 shayd@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:08:00 +0200 you wrote:
> From: Shay Drory <shayd@nvidia.com>
> 
> The eth driver of an SD group is probed on the primary's auxiliary
> device by whichever member binds last and finds the group ready. When
> the primary and a secondary probe at the same time, e.g. with async
> probe, both can bind before either checks readiness. The primary then
> probes its own adev under the device lock, and the secondary, which
> waits for that lock and still finds the group ready, probes it again.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: SD, probe the primary's eth adev only once
    https://git.kernel.org/netdev/net/c/38b0ef4766eb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


