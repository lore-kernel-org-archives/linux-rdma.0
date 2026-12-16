Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389409;
	b=wA2FvD245J7XjI+4/2UAhHEnBpHT00uMLzvRIc4Hy76KY7+POxFDkHJNTW8NKr1wyZnx
	 60YiTzPT3vLUrEzL2pMsF4OQcqzck/eNHdg4G1DHRKFM2CQ5ygOcIXM9SKSrswRdNnn/L
	 JCm51RhI1ZxmALhOQ43m/Od9Yc4RJvPX3yOeJGe5QbCzs+7VCAoamzWn0Rc/tRhtIzdre
	 1W0HFiAja52wxIs4PYJ3ykWwgJuh/d/qHexar5A4v2159BxiWF5UpRjqHaoO3O8wsry2p
	 p1PYsSreU1Mrie1pkx2ACKyaGi8VqX7CGN4F2z0c4X3w7UGvkKsZGCM0XSF+BsGs8fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=VYN8kcqGgKE1l8A6wJVhPs+8BoYZs7XdKaAZiybnH7g=;
	b=Qm1weaxHgYDeUUW3G/5rj2bVNUpeNKaKGOUqUTnxPP6yanYu1jNHv00MW3Fb40G9oatR
	 EZSRHzJgpBrBLH4BX3NH3dr0qI4LzGlB0d5bL0ZJJIFvfAx9TuJcpA8ZFya6oI73xtssg
	 4GWb8hZRHK2n1dnqk0DUM9nDcUh8Rzqz/LWwp0vir/uuRjef/v2lTyzfZ1qck+sbsP4JX
	 8qiE5/8Ex1QB2CtYMc2cWRzwtfDl8c3GGowYdBk1rseYV/3I1CQdLBbuB8ODXcgneFtQj
	 3kNzgRMi6KgAA5tmzLGf41nbBTo42FeDnI2v+oM5ZKW0O8KsWicK+eBDrt8e4KEb8jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZc7ZjVy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EE1606A321;
	Wed, 16 Dec 2026 02:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GZc7ZjVy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260011F01565;
	Wed, 16 Dec 2026 02:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389409;
	bh=VYN8kcqGgKE1l8A6wJVhPs+8BoYZs7XdKaAZiybnH7g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=GZc7ZjVyUQviNNAWi+NFiUiMFWR/aZIYm34rLpsoF37kHG8iwMsqtgAcJUZv1L0n7
	 4Bkvl3haNB9UocleER39hob9TOP6/OPHqwUxoX+Z+XtxRyGSov+DBhvLK8Rv+R2DJI
	 pQdzzk4jXIaSeJZGOkMWEmK2deAWlCv6Fi+jsBU1V4PuulrO+frHh6KvVbIbLOa6/M
	 MDTDOMeTjJVkQixMXFqy0cglYhOgldHKcuDtaF7T0cDddoTaOLHtAWWWR0ZXSZjMYI
	 V1pYONO3AOaUHAyxVSfArKwj/10+cIVj8dbWyGJ9KJw85yJ6AyS+DGczb2Fr13Kgyg
	 F9OrPsav2Gvbg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C91C392ED3E;
	Wed, 16 Dec 2026 02:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net/mlx4_core: Fix potential special QP
 allocation leak on setup failure
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738940764.815513.12702183110177913239.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 02:50:07 +0000
References: <20261210125107.180971-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261210125107.180971-1-liguangshuo@mail.sdu.edu.cn>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: tariqt@nvidia.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 eranbe@mellanox.com, saeedm@mellanox.com, talal@mellanox.com,
 linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 20:51:07 +0800 you wrote:
> Multi-function masters also allocate the special QP capability array.
> If later setup fails, the load error path only frees it for slaves.
> 
> Release the array for either role, as the normal unload path does.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net/mlx4_core: Fix potential special QP allocation leak on setup failure
    https://git.kernel.org/netdev/net-next/c/e1c2d0cedceb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


