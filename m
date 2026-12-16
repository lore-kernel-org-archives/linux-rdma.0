Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464425;
	b=ja/DldEsrDgzMQr3QI2AcM3PC3CThTRM8lKf5X6cc+wjUsq+xA9H2IVdDtkATB87VO2T
	 EJnZ0tOcewKTxd/lLAEi6iJaHRKi9MPh4e2gl6SWV/YQDxmrsS6snrHSXfCWBDERza9Ao
	 BNs0NOuqlv3noAj33rj0m3c4AV9VLEe4rYd4UgkecwFRxxOsLenTdOnpuv6BSCoALOUkL
	 gB+64P3DSH/j6hV5i2wSGlejOk0T29b5MkRbeh2L6xfnlQgk1A8QI2peaTGqi3YlK2Puc
	 NbIxXPdktWS5BnLDx4cVA6p+kDoqNHyQgKPuZcpZDhFPTNa9s/OaQtebrxl4Pgysnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464425;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dfNB82UmZ0vVgngWlspl8KCF/PvH923OJQYdofEZ1zs=;
	b=orlCqXwqtlqgnix0jlxYIYFQtXM/BjYPMLQN3KWGFgfQg5ZrxLBETIjZq7bobB67cPSt
	 QLvwSAOfOR7UkRYO+c33AgSbROtRVhmpJ7xgUEOiT2jRpNZt0K0wDod6+RY7KNN9L3qzV
	 Lm9dHbixys7DNbiciJ41k1smBtZxMpqIBX5VwI3Lqja8lKnEl7+x4tR/gkrKNMFLMedZO
	 iJOOjPDX10oGOvkHRiHi+ZtvXvRZlSSLsnomsSbJYuW28OHbrszIt0JxtHRRnjgFKzJWa
	 rDaRew8dWqaxphXLYv4zA3Cra45Pz69kvZFRN6wO+zs5B4zcQ//CQbO3OQrt//XupSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahXjPpxi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 885B0606A320;
	Wed, 16 Dec 2026 23:40:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahXjPpxi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 729DB1F00936;
	Wed, 16 Dec 2026 23:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797464425;
	bh=dfNB82UmZ0vVgngWlspl8KCF/PvH923OJQYdofEZ1zs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ahXjPpxiLbKBJYc2AqtntPSKICSnbC1/eD7CeTlRHiibtpHM7TnWuM36BVoU2UOtv
	 MNCV8uW3ob0GV/0qEM/yWfilTc+0R2xIIXLepJU0/tUgM+Dljigd/OoJ/c6fBUXg+v
	 HXQYjD4ixqdPCu3LjEwt5Wv3O/yJE0cqS1N2+LyE03ty+vMbls0aH3l8vKQyQaGZp0
	 sBBk0guVaj3wp5V1LEZ7K/UkzpcRpOgOyb7weowwt3dbU0KeOnbKyAla5HzIgaWVdn
	 XM8svWpVxD/OTKocC3quB6kGoswLp+eKJ8Iw+/jHCVcoVZ6msGPH0oGQ67d602jzKc
	 lgMz+LG4UrbIQ==
Subject: Re: [PATCH net-next 3/4] net/mlx5: Export mlx5_fc_local_get()
From: netdev-bot+sashiko@kernel.org
To: tariqt@nvidia.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, netdev@vger.kernel.org, pabeni@redhat.com,
 willemb@google.com, agoldberger@nvidia.com, gal@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, mbloch@nvidia.com, moshe@nvidia.com,
 saeedm@nvidia.com, shayd@nvidia.com
Date: Wed, 16 Dec 2026 23:40:23 +0000
Message-ID: <179746442399.3147.8367646879511625676@kernel.org>
In-Reply-To: <20261215084011.817099-4-tariqt@nvidia.com>
References: <20261215084011.817099-4-tariqt@nvidia.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The commit message describes a double-free that cannot happen at
  this commit, and the new export has no modular user anywhere in the…

--

net/mlx5: Export mlx5_fc_local_get()

This patch exports mlx5_fc_local_get() from mlx5_core. According to the
commit message, an SD DEVX CREATE_FLOW error path needs it to give the
slave rule its own counter reference before that rule is deleted.

> net/mlx5: Export mlx5_fc_local_get()
>
> With SD, the DEVX CREATE_FLOW handler of a slave PF creates two rules:
> one on the slave that attaches to the counter, and one on the master
> that forwards to the slave. If the master rule fails, deleting the
> slave rule also frees the counter, and the handler then frees it again.

[Severity: Low]
Is this description accurate for the current tree? It uses the present
tense, but neither this commit nor the end of the series contains an SD
slave/master two-rule handler.

UVERBS_HANDLER(MLX5_IB_METHOD_CREATE_FLOW) in drivers/infiniband/hw/mlx5/fs.c
creates one counter and adds one rule:

    counter = mlx5_fc_local_create(counter_id, offset, fc_bulk_size);

On failure it frees the counter exactly once:

destroy_counter:
	if (counter)
		mlx5_fc_local_destroy(counter);
	return ret;

So the double-free described above can't happen here. The file has no
master, slave or SD logic.

Could the commit message say that this prepares for a later mlx5_ib change,
for example "A following mlx5_ib patch will need this ..."? As written, it
reads as though a live double-free exists and this export fixes it.

> diff --git a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> index fdbdcadef63ba..7e62fa83f3bb3 100644
> --- a/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> +++ b/drivers/net/ethernet/mellanox/mlx5/core/fs_counters.c
> @@ -605,6 +605,7 @@ void mlx5_fc_local_get(struct mlx5_fc *counter)
>
>  	refcount_inc(&counter->fc_local_refcount);
>  }
> +EXPORT_SYMBOL(mlx5_fc_local_get);

[Severity: Low]
Is there a user of this export outside mlx5_core? At the end of the series,
the only caller of mlx5_fc_local_get() is still inside mlx5_core:

drivers/net/ethernet/mellanox/mlx5/core/steering/hws/fs_hws_pools.c:
	mlx5_fc_local_get(counter);

That leaves an exported symbol with no in-tree modular user. Would it make
sense to send this export together with the mlx5_ib patch that needs it?

>
>  void mlx5_fc_local_put(struct mlx5_fc *counter)
>  {

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215084011.817099-1-tariqt%40nvidia.com
