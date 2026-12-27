Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798357356;
	b=w7qxp1te+ox8oyxLLBhRsGqGnYCYzzRzdCsXW+1sbufom2pfc3L4E+jvLKtS1kIehe5i
	 SQHBlnf6QbHT7hwIdYn1lo0Yl1lb/uAgezc2INYRToOutFs5RhxanXnlBmEDvRX8JyVJ6
	 tEj8rY5FHu4TUAVWqlk2k/1UzWQna+SBXlPZ1Xae1eq5CizDN83y0KfEMUt3FoudBUZRv
	 hPIaln5OY3m24QhV23Qej1T2cMDBMR8xNawO7PIge8mJfJhaF5n1fsX5gzvqpsQ+rWUR+
	 ywLkDAmUzbDlaxU1SEqXCDo/T+wEm4GUq/fOjatB/T2hv54m6YwwLNiq2PinxD7PXxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=THtabAkHXM70GDigXpfzNAap0Odb9/bb2P/EDiaZOVM=;
	b=NFmZftvNNbwgQnHt795bJzv8pn3mccCCRL7rUkwg8veDbC5k7WHOWGf7SBY1mbQSnBbd
	 3ejEG/PqIlvJ7yBF8o2sRNxOvQ6iDHomZOo9/kp+z4OCY2sTPr5TBcQIkxHzHCflgl8lq
	 sXbkWktbVF3MVzncWKPCNpAA2tumyj6S9YlCfbU7dLtvNFrB77lC2ninkYHnzOfZ2z6xf
	 /LTRoAATycD9YOp823uWhMHqUgTQpT/vor38yjSl+eIMdEZoRdBY3CROpOCtptvmGAPLC
	 B8J4Qz5YxsgHyZbzU5yAOnejr+eyHCjeSCYAp+VA+eCsuIKOaO+w18Ln4eZwbf/v0OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgQe60kD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A82D606A31A
	for <linux-rdma@vger.kernel.org>; Sun, 27 Dec 2026 07:42:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AgQe60kD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C2C01F000D9;
	Sun, 27 Dec 2026 07:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798357355;
	bh=THtabAkHXM70GDigXpfzNAap0Odb9/bb2P/EDiaZOVM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=AgQe60kDg8DLJQ2n+WKDYp4VpzERPnwB10P313P0Ec5WC5847zdae7lHkaZaBuVUw
	 35cDj/cemPsQEj4+CI/CFJ4VOp7/NtYnhvC4X/lY4nJ0q73UKQDjB5eUlVgUK36A2F
	 XHa8pULsE4e/5PcpdSh20urRfXKK5gbDVjt//GBk9/c2T7aQIhQv5ZSy5AkU9apUuC
	 G1dhviQN2UfaC7KRQhOB9Cy39o11o0j+WVMjuRozRbfRGnlYXlt/tKafLYYN+rZ1Uq
	 gDkVMd5yUfwUwAXYdUh6KfT2ys8dMMafIN/dz+rhF79hGPQ7HFsEnr+MMPEcC7al+S
	 EgCri7xeG0iAw==
Message-ID: <sashiko-outbox-289466@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] RDMA/usnic: Serialize final PF put with discovery
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jaeyeong Lee" <lee@jaeyeong.cc>, linux-rdma@vger.kernel.org
In-Reply-To: <20261227.bug84.82ad9fa4fddab480@jaeyeong.cc>
References: <20261227.bug84.82ad9fa4fddab480@jaeyeong.cc>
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
Date: Sun, 27 Dec 2026 07:42:34 +0000

> The last VF can drop a PF's vf_cnt to zero before
> usnic_ib_undiscover_pf() acquires usnic_ib_ibdev_list_lock. Concurrent VF
> probe can still discover that PF in the list and increment its zero
> reference count. The release callback then removes and frees the PF
> while the new VF is using it.
>=20
> Use kref_put_mutex() so the final decrement and list removal are
> serialized with discovery. Derive the PF directly from the kref passed
> to the release callback, unlink it with the list mutex held, and release
> the mutex before unregistering and freeing the device.
>=20
> This issue was found with static analysis.
>=20
> Fixes: e3cf00d0a87f ("IB/usnic: Add Cisco VIC low-level hardware driver")
> Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227.bug84.82ad=
9fa4fddab480@jaeyeong.cc?part=3D1
