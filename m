Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326121;
	b=O3BULq2ewAhwp6VZYbvtewvisDmjBTNBkdUrbux9DjadOvatgxPP9JzwT9id2boJKcfk
	 sKlv5OB3DEFIt3iphgU03pF0uQ/KBhi6m6ENRUsH9U5BARJflpnWIzpBQJhUxQEqx6PNo
	 iNlFqsP7H1HI1nD9/YNMTwdJJBDrpdNgkc4o0VihBZ3+1QWrbykVphA1+A7r7AKjaGq/V
	 tGYszM6MJjjaL99v8y2hD5Ynx48M2wHZVjdDGgKrGsdbFZA2xxXFBVEgRcCZqXftx4PRb
	 sg0Ko7quYJJg8lsEJYGLdJkLlx03i/TeNVSiqyJKw7XQV17wN+OeM+d89VsSQQXGpSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326121;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HkfkLisldvRq23zgbguLn7bSJxGRJLliHek3+JOPaqs=;
	b=pz+Gw1OpY65eYiMMu1KCooSma5rAQq2VpWD26BCKZIWpd5DeonirZldG46qsJ80iYYcu
	 fgDWnBzR0ap1FN14MOB54mNJ+JY5T6QxULqwa4DIRjiutMNGmy6G+FEvFtvWydCzIv5AA
	 dRqv2gh0I4NS4nay7RaUmeFWD8/HBXPwPJm06KJQKGjaCRoA2Dscyv+Utc6mCfepWavrg
	 8zL1Lo6oUqorybZcKhP7J8jeehOBgEsAj5OsqfCri8IXnrKdtJW6P2JoLz6c73qASbD6B
	 QuzIOPm/F08KVi73o3Pg7gO6aPZjqvQYF70Hn+UDgUg1CPrRTU+fErbifAjt22Mz2RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmWLdHAY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF485606A6A3;
	Thu,  3 Dec 2026 19:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmWLdHAY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D8C1F000C2;
	Thu,  3 Dec 2026 19:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796326121;
	bh=HkfkLisldvRq23zgbguLn7bSJxGRJLliHek3+JOPaqs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XmWLdHAYAecJkzg89P+Qz/BHzY3S7zquj54U6EXO46WhYmEFKxdPpLbXYfm5fdoSk
	 SF9kZghAnxEPtI095aSseV9ac4TGS7Zvy+MqBqXE2NeFWGnAW0p0kmO1nKC7uWF+br
	 u6RXccV+7smTHBJkzgAUaNwBY5WBVGeUEDOHlsDcDVyu7blCc/a52x49Piv5FAiqjr
	 CTBa8MpEiw1O2UY5NZDNfe1ZUe/zaLCXkrHrIJVdvgExBiM53nQjfKh7irvBN5xU7X
	 sK8pHgm9hF21HB4oODEG0uTQ7B2G8ok63N3s7yLFneKFGP4A9Yf0lPU6JHvyETXfiP
	 tWzfsAN2ROPew==
Date: Thu, 3 Dec 2026 21:28:38 +0200
From: Leon Romanovsky <leon@kernel.org>
To: kernel test robot <lkp@intel.com>
Cc: Dragos Tatulea <dtatulea@nvidia.com>, oe-kbuild-all@lists.linux.dev,
	Doug Ledford <dledford@redhat.com>,
	Jason Gunthorpe <jgg+lists@ziepe.ca>, linux-rdma@vger.kernel.org,
	Tariq Toukan <tariqt@nvidia.com>, Yishai Hadas <yishaih@nvidia.com>
Subject: Re: [rdma:wip/leon-for-next 115/135]
 drivers/net/ethernet/mellanox/mlx5/core/caps_filter.c:78:2: error: no member
 named 'order_write_after_write_umr' in 'mlx5_ifc_cmd_hca_cap_bits'
Message-ID: <20261203192838.GW31440@unreal>
References: <20261202193036.kFGCXSSL-lkp@intel.com>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202193036.kFGCXSSL-lkp@intel.com>

On Wed, Dec 02, 2026 at 07:40:59PM +0100, kernel test robot wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma.git wip/leon-for-next
> head:   dbdfbc3279f441150311e80fe5fd1ddf175c4835
> commit: ff25d5711f4d3bc1cb7af7b19c5ca2d224f8c2f8 [115/135] net/mlx5: Add capability filtering in adversarial mode
> config: i386-randconfig-2200-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202193036.kFGCXSSL-lkp@intel.com/config)
> compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
> smatch: v0.5.0-9187-g5189e3fb
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202193036.kFGCXSSL-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/oe-kbuild-all/20261202193036.kFGCXSSL-lkp@intel.com/
> 
> Note: the rdma/wip/leon-for-next HEAD dbdfbc3279f441150311e80fe5fd1ddf175c4835 builds fine.
>       It only hurts bisectability.

Yes, mlx5-next did not include commit 82bf8589c13b ("mlx5: Rename IFC bits of
relaxed ordering fields") from the RDMA tree, which renamed
relaxed_ordering_write_umr to order_write_after_write_umr.

This is unfortunate, but it is not worth rebasing the entire tree and
introducing merge conflicts just to fix it.

Thanks
