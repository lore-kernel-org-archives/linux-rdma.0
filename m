Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185208;
	b=xJkh/tODSe5Hp/KyongQNhtGikBBOe7Y1W6I4JOmWP55Rg5d9Da7Ds1ne2veNd+bAbzh
	 9cHUm/IJ+svjvVI5lHvaCyiLzaf71c7mQYrrH+nDYox7abG7u6cvEwRbD03LyopQtlOYh
	 JbPiTVWDmcTZ8OfVGxSmm2nDIteTwPvd+YozyYukI3wTyqyHBsp+ff1DVf2RN5WLeNFk5
	 5BuJOdGYfE6jhB7SGk14T8SAzvVD/X5LOV04o6UUTxW9k6MJQb2xL4k9uaQPrPXZ5CsPp
	 7p57Z1RvL1M6+5Rtuv/kpw0frv36s/1xS9RnTcoqyaOaP2KLlv/76p0EbsCRa0FobqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=QemmhweHtuc5VpxTaoUiKjb4c/Gf8v1F0G3lgnOyd3Y=;
	b=KhEThhvmjMdcKymUkZpopzaZPI7fUQASuR7KaaJb2uo6FMNw18Ko19+QlO0ZlU1ffEiK
	 oBZidxd3X7H1L4w0nAHX5+UjANuV4v/tEOBK6Tlq/FFgCK3h6UL5+OqfkIhZfkX6ePg34
	 lwDNSxAtUHJXCoxeHwV7XnQUA/MEmo3LcnKJtCq1ObA5ZgBZy9Tl6dyW0klGL/iRYoRDm
	 7IQ1U4n6zK+0lG1sp9hJZMK08nm59wlFagLq77U9iH5O+GGfOkM2HGCdJg5Z/NePQGUP5
	 0VORyse5krpcEbUxlX59QjEhsIK12qqXXCjWQjsmQ5/8Z3tXOvImb7VVO5jqVeNihEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1nDvtbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFCD7606A322;
	Wed,  2 Dec 2026 04:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X1nDvtbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E19E1F00893;
	Wed,  2 Dec 2026 04:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185208;
	bh=QemmhweHtuc5VpxTaoUiKjb4c/Gf8v1F0G3lgnOyd3Y=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=X1nDvtbrRJco7JcFS3KFtY2CnwN5A5a1kuECQDaPAPK7UsDWxEq6wpVMVCoISkk4k
	 oPMnuzj8hbFDdxx5UnZMxBXKZRXyap3YEmrbEkYrn0D7XbuNGeT3GRtrFG9CmSOKRr
	 ObKIKye/dE0gHptJ6OhZeH/9PkoqyaaGDLfwl528ggF1QwYvH/2clADf8fxY8G96+k
	 pe6QooryV3SfLqcZAicbUCQF409ITM3Lfg5gblEbld4fYlDGfwBjGDKGjXFSGL8Mft
	 UlAP3T6cIQY0bmkteoRIKGPQI79ukbbotHa2RsKIATY5nugJ+b94IP/NeuKBcbvCW0
	 OIkwblEwW5OXA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346F1380821E;
	Wed,  2 Dec 2026 04:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net/mlx5: Fix left shift overflow calculating
 sf_bar_length
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618520700.1177297.12241661834034360879.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:07 +0000
References: <20261126210849.766754-1-tariqt@nvidia.com>
In-Reply-To: <20261126210849.766754-1-tariqt@nvidia.com>
To: Tariq Toukan <tariqt@nvidia.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, amirtz@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, parav@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com, vuhuong@nvidia.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 23:08:49 +0200 you wrote:
> From: Amir Tzin <amirtz@nvidia.com>
> 
> If the log_min_sf_size firmware capability is >= 20, the calculation of
> sf_bar_length overflows [1]. Use BIT_ULL which cast the calculation to
> unsigned long long.
> 
> [1]
> [] ------------[ cut here ]------------
> [] UBSAN: shift-out-of-bounds in
>    drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c:346:27
> [] shift exponent 34 is too large for 32-bit type 'int'
> [] Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
> [] Hardware name: Nvidia BlueField-4/BlueField-4, BIOS 26.07.3 20260708
> [] Workqueue: events work_for_cpu_fn
> [] Call trace:
> [] show_stack+0x24/0x50 (C)
> []  dump_stack_lvl+0x80/0x140
> []  dump_stack+0x1c/0x38
> []  __ubsan_handle_shift_out_of_bounds+0x154/0x260
> []  mlx5_sf_dev_table_create+0x4e0/0x4f0 [mlx5_core]
> []  mlx5_load+0x108/0x3e0 [mlx5_core]
> []  mlx5_init_one_devl_locked+0x3d0/0x820 [mlx5_core]
> []  probe_one+0x444/0x618 [mlx5_core]
> []  local_pci_probe+0x4c/0xe0
> []  work_for_cpu_fn+0x28/0x58
> []  process_one_work+0x178/0x430
> []  worker_thread+0x310/0x430
> []  kthread+0x114/0x130
> []  ret_from_fork+0x10/0x20
> [] ---[ end trace ]---
> 
> [...]

Here is the summary with links:
  - [net] net/mlx5: Fix left shift overflow calculating sf_bar_length
    https://git.kernel.org/netdev/net/c/0f8829325889

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


