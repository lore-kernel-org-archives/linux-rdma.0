Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136819;
	b=jgGMUyYp03rSm5NrzY9828J4tn9Gb7yvp5Fyv6sZhAmhzBEWCwQ0fWdVXaUiDy7HRNGU
	 Ta0baj40IHi6v7KzdQoLBs5HkVn3TqZ0rkNPgstrOR91jE97rmlNZt6cARmBozhxKWGKK
	 2NCNJWBicOO8IG3d2ouBTW7hjneUyqFf8qCbTc2wAaYo3kYpy+82sX2+JBzWwv/XTLZzx
	 QynTPgpA6pFXjlvuiCvlWXQQX5isvCu5WE0Gmd1dfwFkQis9yjDgp+ysPr1mccVZfdcgH
	 4vsjVBGYu0L7kuDzSnqdm4OnDt0cf5/a74o2jTlYA/V46KDmp7sdW8nizsXAUR5Ysmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136819;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=frJMbNBPgkgULrur/obUVaJ0NGWNfEg0EdnjnWCFjP0=;
	b=HRcmRPy1r5RIX01/cPhpufwtdY1RR2O40oQA5tluoeLU7l8FSKopT7KDNTScTCKvFFdO
	 iAKvE+8dCJfLnTAIzO6WeHba4tsGJz9DiDOHxCwLd/tIhR+cMHkT/rALSIcP/m9R/cioG
	 8G33KAyaqvIwztzCc7MhquFvWLxgOy3mBq7q3F/bGb3IuQT5RIU9s7uxT5HloPadLeoVX
	 9TJFmEVI+0xEce5zxLna2AORy8HIe3C8ygiqoojy1i+5MtRgBeXtLXfEJ+5jDb7JW91Xf
	 Jp30GPRETPEt35NkMxqhdKpa1ySy5XCp+AElJkPVlyt6LqEfEhAmVagsjM4asuJcBzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="A0/YAwae";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85283606A69A;
	Sun, 13 Dec 2026 04:40:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0/YAwae
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2513B1F00936;
	Sun, 13 Dec 2026 04:40:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136819;
	bh=frJMbNBPgkgULrur/obUVaJ0NGWNfEg0EdnjnWCFjP0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A0/YAwaeH6/pH45kN2SFm8kR+adKla6QJHTR3Uc5kguZvzQrES1a8qc6pwMNjfbIT
	 mQqlmJQ3wt3jXkoXQCFOp2/8sqiki+yfaUakR+/rGgD1rV5qcK6SfiniJuwatY2hyo
	 uGOLTe5F80rFOcUANHlhWd79VCtvEEhaETFU6sTOKTx5dliVeHCBvkl/QiIMSIXhLa
	 jEPOZd6/oPk/fbqbgMRVF6z5En5Ml5kXooO33Lm0fFiJRAKz1Ng2Bkga9zqAXKMOp/
	 O3hlWV2O/IPzf///3trHUtAcd3MLIAqrqoyt58gqp2nenUK6SjIlYVNG8xGS9kEIBa
	 U6wvJPU2KuUwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C93D3808236;
	Sun, 13 Dec 2026 04:40:19 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net/mlx4: fix error propagation in
 mlx4_load_one()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713681764.1630761.16390397784380304504.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:17 +0000
References: <20261209021836.8543-1-mdshahid03@gmail.com>
In-Reply-To: <20261209021836.8543-1-mdshahid03@gmail.com>
To: md shahid <mdshahid03@gmail.com>
Cc: tariqt@nvidia.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable+noautosel@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 07:48:36 +0530 you wrote:
> From: Mohammad Shahid <mdshahid03@gmail.com>
> 
> Several error paths in mlx4_load_one() can jump to cleanup
> labels without setting err to failuare value.
> 
> When mlx4_check_dev_cap() rejects a VF configuration, its
> return value is not propagated at two call sites. As a result
> err can remain zero even though device initialization is
> being aborted.
> 
> [...]

Here is the summary with links:
  - [net-next] net/mlx4: fix error propagation in mlx4_load_one()
    https://git.kernel.org/netdev/net-next/c/5d3c93171e62

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


