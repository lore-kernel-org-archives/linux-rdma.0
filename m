Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798905166;
	b=XmLBpv+WJWg8WPjKxzhdLl+KU9y4X9dXZoPz4w8GsMhCtgkvGqmLRG1dTqplVHt0oocQ
	 Ic7Pr2htH9kyZbqSTR9/AA38Yfo+uaeZ8eVvPgcyVMPgSoFVl1zfzhCWKN7kT+RW1Ks/z
	 E7hnqsmWozKrjp1jJTA71YRigEEFgW13T1o2eTDH/ujOps+9z/d85fmYmpNl4sZYcItym
	 KEtVq9AkHh1vY7XM3ZVMd573tqIGcn9AQ5QTbv1M58Ya7PqHvYUGv3gjwz5/kNiKQqouW
	 OF5tdN+Z14o9767lNaTX7+zzrgtNvOewW8kPo5sN7hLIYeV57oYK+Z2TaZkL9nL8aNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798905166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=inIAaW+z4YRwUOKDdogEGbbXWznUoNx4SmEcql+Skbc=;
	b=Du0uHq1ihKMjoZHqA6KNB38mu8fbKF4CznF24T7bPIxc/vxXwyDIqjjE+odmLTTZJeYG
	 PVPd9sW7yS0kFGG5wdPpxkWwmfZPfnLPKHmItO+Ln6V23yuzTv6Lj6YA1vvZ3w1/SHsPo
	 /NFJh5f1XwYnm3lnUUfc4JT/Zr+srOMKXA2mKGZ/Z1ldW2gsgR4FCjUxy5rK0ymC9XfHW
	 +mRIjYg8mImCF613WnDKIplrreXXZTJ//8OvHg0CkugFZGFF00iy+cED/lRKPRTnb7K72
	 E8Px1btlU2Ty2iK1F8q7ZB+o2PGCrr87uPWMVcOPNmZxoZIizAkwkkWND1GoVuhDiyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQtnrTmr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 438DA606A31F
	for <linux-rdma@vger.kernel.org>; Sat,  2 Jan 2027 15:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PQtnrTmr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1391F000C4;
	Sat,  2 Jan 2027 15:52:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798905165;
	bh=inIAaW+z4YRwUOKDdogEGbbXWznUoNx4SmEcql+Skbc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PQtnrTmrnmnUB5FjVVivOVhQROuKmd9MxfQ4/sNPGDy7i8XIjQ8Rkvh3gSUsyzg6D
	 SvtkuQmd6c3TRGg9VfiXccShVRLoRRUlrOkAZbbHyQGNcH7j6CKaxrIB5k6NxIITvU
	 lbsKsyniCnMXtV+fwtWfZHVWyTq02y14lcwqJvxKqL81uarX4E/N0jz2R+EmWdE5Gs
	 FZDakGzyfnfb/B7BBMa1aKA2705ZHet1kC32aH4cCGV8cR6VQnhvyjYz1dy0lLlr78
	 AZAeTn36q10pn+Vp8V8FN9nRkkuvNE85z7l1zxrK0xralIRlssFLtIeNUgoAn26KWL
	 pun3B26OX5pHg==
Message-ID: <sashiko-outbox-295601@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/mlx4: Free proxy buffers of all proxy QP types on
 error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Haoxiang Li" <haoxiang_li2024@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20270102154705.1634067-1-haoxiang_li2024@163.com>
References: <20270102154705.1634067-1-haoxiang_li2024@163.com>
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
Date: Sat, 02 Jan 2027 15:52:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/mlx4: missing Fixes trailer for proxy buffer leak fix
--

commit f41d69b2796092c9c3829a699c5dfa2b4b966367
Author: Haoxiang Li <haoxiang_li2024@163.com>

> RDMA/mlx4: Free proxy buffers of all proxy QP types on error
>
> create_qp_common() calls alloc_proxy_bufs() for three proxy
> types, but the error path only frees the buffers for one case.
> Use the same check as the allocation and destroy paths.
>
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>

[Severity: Low]
This fixes a proxy buffer and DMA mapping leak in create_qp_common().
Should this include a Fixes tag?

  Fixes: 1ffeb2eb8be9 ("IB/mlx4: SR-IOV IB context objects and proxy/tunnel=
 SQP support")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270102154705.1634=
067-1-haoxiang_li2024@163.com?part=3D1
