Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838874;
	b=5TyEdzEPZ6GZWmOQ7CoAAYR1+NQkg4QrxPCzT5Vb+eQ06KlIKZC2pe0Mg4vRa2SsklWT
	 ueolKUE7QGBhD/oHk5pODcAn7ZaeNcTJwXGlcHrS/zzPOxTwxYHy/MLuwZNfEdB7y+scX
	 fN7bo22agwM4giZX6NFdcz/cFRjWfAPiDAvLTdHXi1l+25V+qIWZL4EquIjtanlXPGrDr
	 8qVRjYAAdH4YWw5CULI+Di6+dPU9raScaU40iXstcHBnCs3NSFY55wkITOvGr8DfIbWXJ
	 VDUsx6gUTSLhHcChQfvtubFW9MxjkH7L4/SilYSvIdpXQsN20LmVPiQiBmge01AT0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838874;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TmpCAI3c9H9hQe0Upx4PhvVxzPQ76Hik7042WYzZ5PM=;
	b=LQT5TdB8p6UPNgL80IyIP1PE7GvhSN9PpV/FrXQDEYuOc0V4D80lxpIrXsXxAZwxqtKY
	 fjxqgL47NVdvmtnscsedvblM5UXS+6RZ9EBZfCsha5qtm6xWZuDXgge39DGP+S4Jk2sPL
	 ycsTrz175hPZs9tp8m2+HJG56bES7jiuP99D89mCOou6J6LhIYMo+TekosBBSUuQyj1CE
	 KpK0QQUFxA61PDBKykDf2BOSmbKXYpygJj5Pv2Fnm62lLN/ws4xEpMY0CZxmVdm9WKJMz
	 8p9x4Z5iyRGaEB9HfOeuHYAbbX4JcOhaGhkIWTqv8pE5hEsiyf09N+S4WioXHOz0Asg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5jQsYdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB8E9606A31A
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 07:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5jQsYdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E19651F000D9;
	Mon, 21 Dec 2026 07:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797838873;
	bh=TmpCAI3c9H9hQe0Upx4PhvVxzPQ76Hik7042WYzZ5PM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D5jQsYdOacMV3EQoxJp7SQDcO5u9m6/g9S0Qv6HwqS2M1Yhw/+2XuZL6EW7gWPTm6
	 i2uBj8FndPwqfCraTSvcvAOnVZJOQTeCxQe3rdMPYHm/MZkP5/QTLeObQUfgRJ+nRm
	 RySNIGsonbv5BL6JFDOTXch55a2kXZwkCA/LNN7WvRyWZKujWs8ssXayHZU0mkF9u+
	 peFU2kwt0ymTj4oIXjIyJM6OuybhffZg2IRLb/BxoW+SfKtaFxBs0lIaJDmXVuQhsK
	 4jhtn+0geDAbKeGDdhPo6DMSdOCUp8jh5yomUV0ScYWSTikC7E5OWb07O6msA9AG/J
	 74HWm4MB6x3qQ==
Date: Mon, 21 Dec 2026 09:41:09 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>, linux-rdma@vger.kernel.org
Subject: Re: [PATCH] IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()
Message-ID: <20261221074109.GA15982@unreal>
References: <20261219235046.3711200-1-sashal@kernel.org>
 <20261220194630.GK21659@unreal>
 <20261220211554.1399293-1-sashal@kernel.org>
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
In-Reply-To: <20261220211554.1399293-1-sashal@kernel.org>

On Sun, Dec 20, 2026 at 04:15:54PM -0500, Sasha Levin wrote:
> On Sun, Dec 20, 2026 at 09:46:30PM +0200, Leon Romanovsky wrote:
> > On Sat, Dec 19, 2026 at 06:50:46PM -0500, Sasha Levin wrote:
> > > Found with slockdep.
> >
> > What is it?
> 
> A static checker I've been working on. It builds the same lock class
> graph lockdep does, but from the source (through clang) instead of at
> runtime, so it also sees paths nobody runs with lockdep on. It isn't
> public yet.
> 
> > I don't know, you are adding extra lock to the module which is not very
> > actively used.
> 
> v1 did, and that was a mistake. I've dropped it in v2: it takes the two locks
> the completion already took, in the order the rest of rdmavt uses (r_lock, then
> s_lock). The send queue scan and the RNR retry take just s_lock, as before.
> Only a QP in the error state drops s_lock and takes both again to flush.
> 
> The inversion was reported in 2022 and again in 2025 and is still there. When
> it hits, two CPUs spin with interrupts off.

This merely shows that any real users, if they exist, are not affected.
I'll wait until the merge window closes before applying v2.

Thanks

> 
> -- 
> Thanks,
> Sasha
