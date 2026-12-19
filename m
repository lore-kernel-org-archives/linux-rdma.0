Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797721270;
	b=X0bTt0XtkJ9ly1hP0x+IvAgIvEDKkFJzWBbZJq5k2mvlTtvxorCI3DcO04IQ27Hgla4d
	 JnPUyHMJxB8iDqqDvCLIb2Bw/NdLk21+CNgSORB2WESj189f9Gil1ZbKa+gpCzcL+3lEQ
	 BDHCwf0H3D1W8Yxxgv2KPu7EEwVdmKZkIIlvf5X/f7AfF50mXm+NDoUaAhdBijh9lzOFn
	 4pCQKKHmHleyF8+XgD3kg+YJ1SSsR7INA/ktwOkx0M6I66amqFruCPtaF3jE9n1nwcHrL
	 jY3GdFcSpczd9AjMTFG+xXLCVb0KK9dDYp2SZnjpSoqWBysAUZc5HnhQ4Cj6b7l/IWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797721270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7uGC1CAJEmzIzzKQ5GZYW0KYByUAOYqgsvgCu1OiMZM=;
	b=YzWbllEN0IuTLqKs2EaFk8dGoXq3hmi1CMIdj4NT/d930+bN0sStytbiZ0MYITNyOuRW
	 Ibm+gqhyfBFzFgz868hD4tCr+mfz3Cib3L6bx0U53bdBkUieQw4MxKAODMsLLY56Ztete
	 8evURuBH4jgPCeYFeZ5SwSSVyQvzxr2Mh506+7UuUeedU7Fy+FkjloC9iO2A23QWX3PIU
	 xj5wzVv+/3qC6Jlthhyw0Tum9NKuxSni6pD76zq4dDmCE6wrMxCwXy8qO2I0jR00lamTW
	 Q5gdzzaQJynNNf2Y3JcVekBTxsPl4QCGITS+oaxOy6xyAmqw7hhMgD7nS2aNiBOLYUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC7ASvQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0F9606A32F
	for <linux-rdma@vger.kernel.org>; Sat, 19 Dec 2026 23:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RC7ASvQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D627F1F000D9;
	Sat, 19 Dec 2026 23:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797721270;
	bh=7uGC1CAJEmzIzzKQ5GZYW0KYByUAOYqgsvgCu1OiMZM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RC7ASvQ1dbpUaePK9KkDcREYT0a/dJEQKy2qTyUc2y6pDr2wQwFi0iBw6vPfIIxuY
	 oZCOpfJoeRqPOGdq7rsNfUinbNqpG9KDDUsPlNsWB1VTMykp7F/4BWoSoQsRottJd+
	 Ly2BtWsv17VTxZAN0ES0DRBiD1ZBrTVq1D7y4zsL4wHm0QfB2ntePaOkimKShwOM1x
	 APpG80LBLfI2QXE891raUWQ7xXXTsJjnep7a6IbFuNXR7WIEQq4O13VBe1ENa2qV/i
	 hiJeYJhN+yROxfuBcQ5e8At4VglXYNFnLfhfJ72aguNAa0pVoZsJPwSpEKxpDNJzJR
	 y9X5qjUXoh+6w==
Message-ID: <sashiko-outbox-279911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/erdma: fix PCI region leak on BAR mask mismatch in
 erdma_probe_dev()
Reply-To: sashiko-reviews@lists.linux.dev
To: "David Maximiliano Hermitte" <davemadmaxxx@gmail.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261219225725.31568-1-davemadmaxxx@gmail.com>
References: <20261219225725.31568-1-davemadmaxxx@gmail.com>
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
Date: Sat, 19 Dec 2026 23:01:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] RDMA/erdma: missing Fixes trailer for PCI region leak in
  erdma_probe_dev()
--

commit ce638cfec10d90e7d431b1d9524d864735c64c3b
Author: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

> RDMA/erdma: fix PCI region leak on BAR mask mismatch in erdma_probe_dev()
>
> In erdma_probe_dev(), pci_request_selected_regions() is called before
> validating that bars =3D=3D ERDMA_BAR_MASK. If pci_request_selected_regio=
ns()
> succeeds (err =3D=3D 0) while bars !=3D ERDMA_BAR_MASK, the function jump=
s to
> err_ib_device_release, bypassing pci_release_selected_regions() and
> leaking the requested PCI memory regions.
>
> Check bars !=3D ERDMA_BAR_MASK before calling pci_request_selected_region=
s().
>
> Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>

[Severity: Low]
This looks like a bug fix for a PCI region leak in erdma_probe_dev().
Should this include:

  Fixes: d55e6fb4803c ("RDMA/erdma: Add the erdma module")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219225725.3156=
8-1-davemadmaxxx@gmail.com?part=3D1
