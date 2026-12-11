Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960886;
	b=dRjeKdgHK4UfFH43Hy9sICsP4viFqk0v70wNEBm7EaimQobXr+/OPER38W1XyqF1pJEM
	 3Q694ulM3LexLMs2xPmi7bb5/5vDgEDko576P5I3zvEOcqfBUSDnrO4NNYMxxBL0vIQBV
	 D3PS6OVFWibMpaA8WtpRZSpitf5OnfQ77EOziTNK3T6oQQ1rP8kTzal8j0BWBSEqlZUpt
	 H9c9D+kaPzSgDW9UWV7G2x1r2W8FVdXL0PvBE+7i3OVTA+n4tCWWiQ1lGu6tIKHJbDfcO
	 sqSaBM9sNH5Js02m9JKS9c1cY2G2iJnsWNsEDLjYSzXa+uxFQl53ec+duX/VwYhSkLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960886;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PurKvRR/4sdV2m0sVSF5piTzRQt+ymfBAAm7fR2/OTE=;
	b=3erI7RNATyUM0x6EOv7nAyDqtFOg4yqMpPpEeYjVqF9WH8Ye4OqOQu3oLLwKKvCbaIGC
	 P2jf+F5VmxCZV4sGVrLswMyRALjVtSK8MLW+ekhA1dp23OFL5o+dZGt+Cuh9qpHmxd9HX
	 Yas3YrPCYFKEO6EjHO4l1hDftdqcFtPGjf9M0Qps8aFCjlrsW+LJ11qEa+CrB2LeS7T0B
	 NNksgencLKHxev961fx/c2y2SBaSKk2hP+4CMOeK+UVB1wTu7uRXaAk7s/+SMDuL6Jjj3
	 S+uu4C5hEI3rSYsDKVY7nhQ7aRpE3D/Qzunvgaa9NyKRvp2H/VF/cqTZjwQ+/oW1L+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFggWEsV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4822606A31D
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 03:48:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mFggWEsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8691F0092B;
	Fri, 11 Dec 2026 03:48:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796960886;
	bh=PurKvRR/4sdV2m0sVSF5piTzRQt+ymfBAAm7fR2/OTE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mFggWEsVF6z3dvsRa4xp2HUKnkGOvFL+JEGTZdcd/SMMNs/EYxWf609AeUHNuwc2r
	 nWyvnqwRcq8rORn0dBj1dIgrMhglXiqF3aVSr9D8Xnevx3Tkghy0geZj8/1+4n1cfC
	 Y2VnBhxSCTZCf0U4YEiN7oFNPFs2pbzktitA7vBvb/YK8yIR9PDBcTIR8fcs+9SaoA
	 Xs4t8FK8XuMbiHnX/LdCq5X7JA34an18DEae1hxn0dSm5g81WjObYT0kj4mvj0ivbL
	 xFSUOTmpGO4pm880fG+cCGqSr3Y97BqCCQ/N0ABQw4F9CLovhAcEr1HIMyg6J705tL
	 pxGPppkY/Hziw==
Message-ID: <sashiko-outbox-262531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] lib/irq_poll: Fix list corruption with preemptible
 softirqs on PREEMPT_RT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayi Zhang" <zhangjiayi1014@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211032956.1256337-1-zhangjiayi1014@gmail.com>
References: <20261211032956.1256337-1-zhangjiayi1014@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 03:48:05 +0000

> Since commit 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock
> on PREEMPT_RT"), PREEMPT_RT kernels without
> CONFIG_PREEMPT_RT_NEEDS_BH_LOCK no longer serialize softirq processing
> on a CPU. irq_poll_softirq() runs with interrupts enabled while it reads
> the head of the per-CPU list and calls ->poll(), and it can be preempted
> there. If IRQ_POLL_SOFTIRQ is raised again in the meantime, for example
> by irq_poll_sched() from a completion handler, another task on the same
> CPU can run irq_poll_softirq() from local_bh_enable().
>=20
> irq_poll_softirq() assumes that nothing else works on the head of the
> list in that window. The second run finds the same irq_poll at the head
> with IRQ_POLL_F_SCHED still set and calls ->poll() on it as well. When
> both ->poll() calls finish below their weight, both call
> irq_poll_complete(), and the second list_del() finds the entry already
> deleted. With NVMe over RDMA on rxe this happens right after the first
> [ ... ]
> Fixes: 3253cb49cbad ("softirq: Allow to drop the softirq-BKL lock on PREE=
MPT_RT")
> Cc: stable@vger.kernel.org
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Jiayi Zhang <zhangjiayi1014@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211032956.1256=
337-1-zhangjiayi1014@gmail.com?part=3D1
