Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835594;
	b=Rq0zx+Y7h0cl4GnWkGF5X8tZgRot+KSFGa8dQhma3MOF9s8k2Nis8WNRrSL/HD62Qequ
	 lLj+hI2FUUgMCwtgahvlrh92Xnji1S4vs/GKSv9vBQCM5woF/o7gBc3/mzJs3I+Bycl7O
	 5vHssGmBWugmlXSmeFTdLharup7lXOpVTI+fHmE0JQKsc08imI1rnvpkgpV52W1bhq+WB
	 QppdpKvu8FP8mWd94UKKoZiiqE5oJ5AKZ+JCKLZQADvRJm3+LVDd47CsnxI5hBJjeOdtj
	 tWzYr4BQH5x3ftxSzTi4rn7Xbr0g+qg5YhVeOlUedahke//R0OtkhPkaFQgP//9oLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AyXS/n8FGTP1S/G1D8E2jg67mSkicO6igR7vxwMP5a4=;
	b=p9dmpkQUS0CZmg9d59YWUikvqdSXnrUi9f45TG1kYiPh0cWKwmnSvTD4UXpQzx3Funf1
	 F+yc6lWPgrTirJPO6KhjnxU0heDiaM3ecGoQDfRGzGmr/5uMFI3/BxDPCc9ey9wrpHXwE
	 VxHHjEObkvWlPWqE/VV4BW1x04GP6H36hdtjy2Eh+P+TwHphehqKo+AEBxAQSd2/WLv+0
	 woRI2/eHpNeqNI1jBojeKE2Iaj8+fSRYuRFI/T+0JgNzOja0hvObn2iUMMPASNmkyxcnh
	 phikCYpNrXzUWYHoopZIzRrEWheVMX9kLdwD9rgylUm3tvRgcMIamXI8HL1bWRj8qIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsVnXpSI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB6B6606A338
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 06:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IsVnXpSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DF871F000DC;
	Mon, 21 Dec 2026 06:46:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797835594;
	bh=AyXS/n8FGTP1S/G1D8E2jg67mSkicO6igR7vxwMP5a4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IsVnXpSII5DdtiaSFuyR/QxdBXKqtChR58SOt58dXvIBOIUeWHEqudSgBbb0BlLDA
	 914+rB/2ZIc7UqEuDykpHR8jFxWSxnqhJbuTjfNXs4D5GO5l0eRxUL5o8g/8DYu5xt
	 zNBJMTSFnkkZI9WkVheTuWm5R7WsDZQKC//ki8ekr6vrJBSJt2I9kQrOAunzOw5IYs
	 6aXhHQ6gOhRmXMjKWngzJL40ew5dV5PFLOuGP1iaiUvpjAAkZ631ZGL8bMOxFP2fNl
	 ipmQYTXZPqS4YweE8z0maIuHwHdR3og0UvFBWlIEDt+OlamT+wqmDrcXinRd892N1Q
	 kRjXvqRxhpuug==
Message-ID: <sashiko-outbox-281032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net/mlx5e: kTLS, Count decrypted packets merged by
 HW GRO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261221063812.2993330-1-tariqt@nvidia.com>
References: <20261221063812.2993330-1-tariqt@nvidia.com>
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
Date: Mon, 21 Dec 2026 06:46:33 +0000

> With HW GRO (SHAMPO), mlx5e_build_rx_skb() runs only for the first CQE
> of a session, so mlx5e_ktls_handle_rx_skb() accounts the whole skb as
> one decrypted packet with the bytes of its first packet. The
> rx_tls_decrypted_packets and rx_tls_decrypted_bytes counters then report
> HW-GRO sessions and a small part of the decrypted bytes.
>=20
> Call mlx5e_ktls_handle_rx_skb() for the CQEs merged into a session as
> well. A merged CQE has the decrypted state of the session and carries
> no resync request or TLS error, so only the counters are updated.
>=20
> Verified on ConnectX-7 that with HW GRO on, the counters match the
> received packets and bytes of a fully offloaded stream.
>=20
> Fixes: 92552d3abd32 ("net/mlx5e: HW_GRO cqe handler implementation")
> Signed-off-by: Tariq Toukan <tariqt@nvidia.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221063812.2993=
330-1-tariqt@nvidia.com?part=3D1
