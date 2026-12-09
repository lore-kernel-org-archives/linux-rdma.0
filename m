Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793645;
	b=aTO2LsG7kdD5Whv3I16yuogExbvgLCOp/MqrM8q3KxSvRl785ZH+OfUrCT9ahOh0LeE8
	 ySElATBqc5ZKW6ciVhZ+s95gAP3D+Ay4atvTjYmJpnvW2hud9+JQtfn39/+11RaLnCx/D
	 LDFx1ho+e3o/WmHdCTbyAJZEkwp8Ww4Idm8shiv3kWf+uQYJASiRgWnLxI/4mgj3CsKkI
	 Zpo27l/oCGEIBWOmvYOB8QFHsHDCZod+FSAjb7egLgMPiGZ3AxSgWnT3kOeK8zHNEhzrU
	 Wwe/pdTPHr7DfP3VFfcnMHXqqOsNStS0anH0MRqF+MRaz6Tflxb/ZaFH+TK4NSTY4lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793645;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=K/XzcYqm6nEgufJWR1BPwndJSCqan+yZDJf5n32ge5E=;
	b=sn+99QDRNEw9s2KxVebiXETY4ARyJQuhQ6Hu67a4pYRLguSuoQHwne8JayLaq2pVnDcR
	 3KiH076HCTdD0wxzaKw3D0Bcf4L+yJpks7gQulV45iNneCkqEF3/X6XRe5xIJPgQA2HoZ
	 Z+LNFRx0wB50toJkFo15pTPgzxejZSEnLd7SdTHFjMLCSYPKsIZa2sPNbeanq15x+A8NF
	 Bw6xfGE0EVo5AXJXHi+BIKV3ECSMPI5wDcwkI61WmiOFHmHqwnbnJUEhHglMN6BpcqJee
	 b8AZy1W0vbpu2FTqkcKzTefGUSFISg7TA0G8Ghpf2NKw8JX1IeZWX8i24uAvZDT8lkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGLmwaIp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB59606A681;
	Wed,  9 Dec 2026 05:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGLmwaIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD561F00A06;
	Wed,  9 Dec 2026 05:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793645;
	bh=K/XzcYqm6nEgufJWR1BPwndJSCqan+yZDJf5n32ge5E=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YGLmwaIptUC4qWcEi+HWPTdCb24WrmSfnPSOof98ZLG/7ws5K3Sq9nsjBamayUmSn
	 4wUsXh2KSWgJtAD7K6cA1tZSX9OsaPtz571gxauP8jT0X20BBUPXdVQEurhw8KDUCL
	 kagGdtHm6Yj6n0pdQCpwMwXNrc3NXxcndhCu3+hx2glrBHJgPzrSiHDXvZx+8LOzvc
	 lmDGHWbdiIFiHQc7htcOlYcJ/UkCzUGA+9p2d6SyGYnLZAENL0/4o/DKvjvBBNsZ7r
	 6GCMazTFpkvHY5P5gATgvEO3OV5x1ivDnI70escOxkCLQ1nEUpcdaPNHfNVFhheKLx
	 /R9lKW8lUk6rQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BE93808236;
	Wed,  9 Dec 2026 05:20:44 +0000 (UTC)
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
Subject: Re: [PATCH net V3] net/mlx5: Detach auxiliary devices on attach
 failure
 during load
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679364340.1636849.15563771226215989912.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:43 +0000
References: <20261202122425.3433355-1-tariqt@nvidia.com>
In-Reply-To: <20261202122425.3433355-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, dtatulea@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, noren@nvidia.com,
 saeedm@nvidia.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 2 Dec 2026 14:24:25 +0200 you wrote:
> From: Dragos Tatulea <dtatulea@nvidia.com>
> 
> The device attach phase fails in mlx5_load_one_devl_locked() when
> the first device fails to attach. The error path doesn't detach
> the remaining devices that successfully attached.
> 
> Fix the above condition by properly calling detach on the error
> path.
> 
> [...]

Here is the summary with links:
  - [net,V3] net/mlx5: Detach auxiliary devices on attach failure during load
    https://git.kernel.org/netdev/net-next/c/a18be7d79cf7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


