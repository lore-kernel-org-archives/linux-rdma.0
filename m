Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152288;
	b=fVn6iEFVxSAZqVMIIy/IxKkIx6fTr7cIbsOECgT8tc2utQdbgWqh+hE3U84Zp6voVHeA
	 fAhNJ1ndij56l8Y/OfFdtAzjXSB2njHZlzQqdpQC0vLMoTwLK2qCApcYtdksVholbnK+v
	 v0RYtoEUZnjbOPWNhqk4bT990t9yNMwm/UPpm3e52iU5jnXYmTGvahscrX+Pq63ISPZ7+
	 u0l5sii50aSNpBCFaE/3ymNwXo2H8AbMOTf2Xca3IEpQx+UM8iPiHuLdGpWXz8UEB7PXJ
	 QXyOqbl2dyVq4OQxQvU6kLF0SJLNYLODj5f2yZs/4IPfEkG4P+xv7n/zfV0JMje2cPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152288;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=TxrJZWirhRuncmH45Aebldy63/QMTRpiQUyZlGa7f+s=;
	b=LbL3+zKLX2TQL4B2UE9dY/YLR5oTWmcdrZkT6Pl1hrUP46WbOotZKqYEWE9R8Jguj1Ii
	 +vs19MloeDzO4KLRtC1fozxu8dXxKOOFIGfPJZxTiC6kT3SJy9yIug11i3PAddWa4xpUY
	 riz3QLZJT4lxdQpqn+h4XiC4ROfNEiAy4hKSwsaZafjAI1XCstRhG2Lu/m9o1yGes4HnJ
	 0kdOhPVT9nW7mws5WeO0HSBQLu0IVkgem+1qfokR2dnayNssIeYpyEpo284nLHbxIjjUZ
	 YOKrF5Yh7Vc5rC3XfGP4sGuHS46SvVWdipIMhtmeKnkgPSSFb7Bqk7Xz7vZEnHNHETQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h61wVoYv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97372606A31A;
	Tue,  1 Dec 2026 19:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h61wVoYv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB2D71F00893;
	Tue,  1 Dec 2026 19:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152288;
	bh=TxrJZWirhRuncmH45Aebldy63/QMTRpiQUyZlGa7f+s=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=h61wVoYvfn2TZD7VySWjtm+CEJU/ZuTftIb+gqr2mgYE1G6L9eL3b5tr4HahEsq/I
	 L/8yYE8jNDNgqtxiFXxYqdPT3fg2YPMcIki8JZ2RJEWtHU7xoroekGjKPrDTsuXJkG
	 y+UK0w1yrC5wSbJcDXkHb89gJY7dWvpln03QcQhbMj6qI6oQCPtJJjYpxr39m86H54
	 zmYXhkjIPtoXqY5EIiEhoJrUNhPjxIV7D1ksP1fdSJMbnSHdqbzd3C0atP4n5D1QIY
	 zoxMWHLDgB+iWrMVSEK06zCEXRPIVkZTfWvWKX7xcW/L4QK5mEFVs/gtc7hlQcetkX
	 1zMcXFQs/AWCw==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, 
 =?utf-8?q?Habil_Eren_T=C3=BCrker?= <habilerenturker@hotmail.com>
Cc: Jiri Pirko <jiri@resnulli.us>, Michael Margolin <mrgolin@amazon.com>, 
 Parav Pandit <parav@nvidia.com>, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 syzbot+8c2fa00c27ecafd148f5@syzkaller.appspotmail.com
In-Reply-To: <20261128112149.7118-1-habilerenturker@hotmail.com>
References: <20261128112149.7118-1-habilerenturker@hotmail.com>
Subject: Re: [PATCH v2] RDMA/core: Fix slab-use-after-free in
 kernfs_find_ns()
Message-Id: <179615228464.442966.6046953854499027960.b4-ty@b4>
Date: Tue, 01 Dec 2026 21:11:24 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-d2b70


On Sat, 28 Nov 2026 11:21:52 +0000, Habil Eren Türker wrote:
> In drivers/infiniband/core/device.c, remove_one_compat_dev() unlocks
> device->compat_devs_mutex immediately after erasing cdev from
> the xarray. device_del(&cdev->dev) is performed outside the lock.
> 
> Function-ladder:
> 
> Thread A (nldev_dellink)              Thread B (cleanup_net)
> ========================              ======================
> nldev_dellink()
>   ib_unregister_device_and_put()
>     __ib_unregister_device()
>       disable_device()
>         remove_compat_devs()
>           remove_one_compat_dev()
>             mutex_lock()
>             xa_erase()
>             mutex_unlock()
>                                       cleanup_net()
>                                         ops_undo_list()
>                                           rdma_dev_exit_net()
>                                             remove_compat_devs()
>                                               remove_one_compat_dev()
>                                                 mutex_lock()
>                                                 xa_erase() /* NULL */
>                                                 mutex_unlock()
>                                                 return
>                                         net_complete_free()
>                                           kmem_cache_free(net) /* freed */
>             device_del()
>               device_remove_class_symlinks()
>                 kernfs_remove_by_name_ns()
>                   kernfs_find_ns()
>                     kernfs_name_hash()
>                       kernfs_ns_id()
>                         ns->ns_id /* USE-AFTER-FREE */
> 
> [...]

Applied, thanks!

[1/1] RDMA/core: Fix slab-use-after-free in kernfs_find_ns()
      https://git.kernel.org/rdma/rdma/c/3058bb50fd4494

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

