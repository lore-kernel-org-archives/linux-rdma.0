Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984012;
	b=RTr6V4I5De5Bk+c4fljXBdYJ68m49JBfc//DD6D5yzfD7BeER95y0drLhTze0Dnwcm4p
	 SZUR2pp7RPtfMruAzZmwDCh9398MFqxmQPzM1R2NjUFVldeGNzGBfZK5GIl+TRQjSexDn
	 e476q/IYHpunXJml8Rd4081OAXKCFGxTYYDTLvmWkjpTKIFrSOnXWC9J3CjUJuJEAeCFi
	 z7a8+bqZX1gJKXd7K28lrfuWGI1hW0NQtn2KXePFrngGkd4EU8JOUENdVflg24KdmY4nj
	 iVucQ6KWrCkp3FEqrd9/k1ESz3kHm7P7FXan7eoRGHGilpKyYQYDhFs9buVYcqviEBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dD8/lV0Qp6Bzzu4gnK8V0Ok4RL7jBn4wKAxOcxgJW+A=;
	b=v4LynDki6tSLf90lpUkIUHsPQpcY8hXwyx8/XhbE6ct1ZClaOO0yI/yhDRxMYSsmGtTV
	 o+YEG1+3SmABM/r/A29B3ehZS8UIsRJ9X4Y0NpJKjbduQKF3nSLXXO2JkNLkECxP7MN2Y
	 U445lbEFYmmxMr/XyQ2mJvZuhf0jtbjZua5Tul2eyF6DROtvjBGICGg1hcsp/RGg6GYOg
	 ii5PYPlwaHNPwApCNlzfZQ8DpoLviiGKF8KTvYl8BE4/klLtn/SjsLcDMHwqQH8i5/w4f
	 jAycOSC5YGrBJPBb4cHz1yPBUHM5eoMFxI7JR9nH/XRI9ncFdlrQTDLb6CdDf1GxS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFppleqN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2878E606A33A;
	Wed, 23 Dec 2026 00:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SFppleqN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B643A1F000DA;
	Wed, 23 Dec 2026 00:00:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797984011;
	bh=dD8/lV0Qp6Bzzu4gnK8V0Ok4RL7jBn4wKAxOcxgJW+A=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SFppleqNOPz8QxhdKxnU+y//GbCCHVtsu8wFxrDQpCOVT3wD4Swaz4XOsFORDejK3
	 RmGHdzj6kKtA1IDOoeT1mto3UIVfNSRzy0ocpxA4KgunEKxR7vi5xouK0ZKhHna04S
	 haUu17mkJFThgdso6IY03D8JQ58G0nlWCit9w1xHpu+OHsfzHcjJr/2H14EXPYn0k/
	 CTuPFDWBM/75NQs36fU85jNj9TDIJha5Pq7ijTitqMQJtIwaYv/Uw03BHy+Bf0bd6g
	 5MXLmcPZer3xxwovLIXxFqUH0C9qkp6JinaShMSR6ek5GTULIwA2Iu7QRHMUpyqPUs
	 txsPVBx4ieEoA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC5A3808236;
	Wed, 23 Dec 2026 00:00:11 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5e: Fix check of Socket Direct queue counters
 in
 ethtool stats
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798401025.1355307.2242559068683925584.git-patchwork-notify@kernel.org>
Date: Wed, 23 Dec 2026 00:00:10 +0000
References: <20261221100559.3191430-1-tariqt@nvidia.com>
In-Reply-To: <20261221100559.3191430-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, cratiu@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, saeedm@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 21 Dec 2026 12:05:59 +0200 you wrote:
> q_counter_any() increments the device index in the loop body, while
> mlx5_sd_for_each_dev() already increments it. The check skips every
> other device, so with Socket Direct the queue counter of the secondary
> device is never checked. If only the secondary device has a queue
> counter, rx_out_of_buffer is not reported in ethtool -S.
> 
> Drop the extra increment.
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5e: Fix check of Socket Direct queue counters in ethtool stats
    https://git.kernel.org/netdev/net/c/d7c4f02a852f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


