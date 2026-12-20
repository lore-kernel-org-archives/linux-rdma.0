Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797801356;
	b=1hl6DuVa0dx4WY5tKhtX4sdeAYGTB7+VGKkKDGhBSffYOzHDkguOTR2NhvspmLrIFyw2
	 nGlX3X+wT+UNi2TxPHHc0XjxFnVzFAnAGlATy5imCmPO4gPE8YrQUsNfHStVFHUAbwZnu
	 teKweYAK2WW1IdrJ2xvRrcN+ZBh1YK/Wj1lagbrqy47syD2yekuIAhgZPnGQmFxsXXaYQ
	 JhbNn4Q0HYmUTsTIMON3SR+IUX7mNjg9EPuNQF+HIeu5IWnT4bSnOMGGAfxDBkuEOG/iO
	 K22UbvbGzzCAD7QCADtK7qGpAyZnOq+KCkhrjPyhHeectRezmj6cMk/yXHwTHoBkFrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797801356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RHOwlW+BQokiTM+rp71IKKo+gxyAPnH8NGCV1KfzGSU=;
	b=k/2Tn143SBfzYFxWrrR+4dwdazJBiac3KMtA+0WMAw43Ie58+5fpGJ8vzMolo9nVT0NB
	 Xhe1vuKPnfpZ6mMMn90VwMciCHYKDRw8Rbn95CORTiOUWpSrMUJYalFI2CJyJIR3mnex/
	 pjCYYtMvMT2JdI/E/Q2zUfnqRbYCdz2BgxrsibqjibSLEdUum/J2HupDO1GVpcY7zAEg/
	 MBxgzVdUpvb2nlao22K190XzdaHz7f8XKU4hru1KDCT/XU0jv4Nm+9m+6LlK7Mj9kQ7Bh
	 MuWPytqmwiYRDvrWIkt5THdn+iBNjnDMux4/KwPnZozUrxn9Z9ToHSW+m8mQPqigIGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+0fExkD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE462606A32F
	for <linux-rdma@vger.kernel.org>; Sun, 20 Dec 2026 21:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+0fExkD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF4EB1F000D9;
	Sun, 20 Dec 2026 21:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797801356;
	bh=RHOwlW+BQokiTM+rp71IKKo+gxyAPnH8NGCV1KfzGSU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E+0fExkDsIt1dqf2/Rt2LwxLVZSNkPU+eAsA5GwuSoif1QdUMLdoURaWsZx/y7NAC
	 qqfgqnt/ASYCwupDuohTN4YCoCJAmUZ1PGizCNlZqpSMrNFN506UQtHKYfemaUnIkU
	 UjtaPbiNHAC4DuN7WnQkJ/wTX7TFg+hL7A1mXzeRLfLPFiHS1AcM1CfJ0VtoSkS0vo
	 z+d7XXcyi1MlK4kCaSbx4ihZoYE9HKx5jY+Gn6BDrOCNDjcLLNZ7jypq72nBHtL5WT
	 PxjlNI5rc9LE9R2zEW1pibzcIOEMBJroFedALmG6Pih5GbbiROpat9+eO6KMWHy75z
	 j4gVQg/Tju3uQ==
From: Sasha Levin <sashal@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Dennis Dalessandro <dennis.dalessandro@cornelisnetworks.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	linux-rdma@vger.kernel.org
Subject: Re: [PATCH] IB/rdmavt: Fix lock order inversion in rvt_ruc_loopback()
Date: Sun, 20 Dec 2026 16:15:54 -0500
Message-ID: <20261220211554.1399293-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220194630.GK21659@unreal>
References: <20261219235046.3711200-1-sashal@kernel.org> <20261220194630.GK21659@unreal>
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

On Sun, Dec 20, 2026 at 09:46:30PM +0200, Leon Romanovsky wrote:
> On Sat, Dec 19, 2026 at 06:50:46PM -0500, Sasha Levin wrote:
> > Found with slockdep.
>
> What is it?

A static checker I've been working on. It builds the same lock class
graph lockdep does, but from the source (through clang) instead of at
runtime, so it also sees paths nobody runs with lockdep on. It isn't
public yet.

> I don't know, you are adding extra lock to the module which is not very
> actively used.

v1 did, and that was a mistake. I've dropped it in v2: it takes the two locks
the completion already took, in the order the rest of rdmavt uses (r_lock, then
s_lock). The send queue scan and the RNR retry take just s_lock, as before.
Only a QP in the error state drops s_lock and takes both again to flush.

The inversion was reported in 2022 and again in 2025 and is still there. When
it hits, two CPUs spin with interrupts off.

-- 
Thanks,
Sasha
