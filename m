Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797141054;
	b=OvylfR9xNTfVYeH2/vAIirqfYynoFC93iCjvULF3AasKrQkzFwOg2hrA79ff72t75xJW
	 qQULMmxXMQy8hicKWocRsO7G+bJrWHV1SXQ5xo5VGWzxvGEBfG6KkV5YoBErzrH84JHaL
	 yKc9MzDvawXjwXziX80ZaLV9kAhH5cu0lNdKnpNON1gCa6bTjoeRjFg/vY+TSHwK55m4P
	 8JwNGth3FpnhclcWRMhQfHHLNNZ2xbQ3z4inakfrPqq+aYWeXbY2RaNXUrDCUeUrwBWg4
	 83LZIcnPAVQsN4i9SN7Q49FnX1bYADm9U5JCkhLAdRsm+hIoXFttIp2e0rVm+6fYMsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797141054;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=C088+eXJh9i76v8xpdVu3klyKM84T1INNOK4qa43vuQ=;
	b=2dzi6luLYflov3VAloqZV7K+gAwHNGJ0qKsulufEWMxagmXSwkOZ6CCEdEW6j5JgaER7
	 sJ0GRi9gVkuLIcOwI79QCzgffArpqgBs1wc7Eq5YDcsS7WDXKKH1pa51uBdQKNuDFGWkV
	 AC83dEPEm/mNlVrAisMQCUhxwXpZQ11efcdaFQ9RnYKUznrBCs7HtfoeLwiAijcJsEPQd
	 0Vk32VKnGjWNQvly4AzwEbxpL6qdFYSAgl1/1wowFGdKhKTXi/EQrZIhlCUwkkg3YSEh3
	 ziXNyf51volAgZ/qfr6epcnY6mT7ba8hrxte3wEmAfV8Ics6xx9bqPzCCAkbcb/h59g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYqh4fj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D449606A31D
	for <linux-rdma@vger.kernel.org>; Sun, 13 Dec 2026 05:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QYqh4fj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 459021F00936;
	Sun, 13 Dec 2026 05:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797141054;
	bh=C088+eXJh9i76v8xpdVu3klyKM84T1INNOK4qa43vuQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QYqh4fj4YE3tUsSA8x8TpiS+kRGx86UNMpyHhQYbzwoMLoavIZnIcVGY24vNlZf9v
	 KoFOlFiSf+5UiUbW/fxGB/KUtmLKU0HCNGwLncLO9jwyNVlfoikiQbMjKiV0gzYKSZ
	 YuIrhMXRK9eRWknsrrZ3/gRVow2XWprFekncY/E9LczvCC5SzDsVMbxuWjGIkGiL2e
	 6ikCVKGW+ke8JOzIqb+ut3aYG6GV2mjR2uyCFBq16LEHjVNr36Z07qc05LHLyCv6ou
	 PFmkZcg4QWkDqKbcPMDJKfLsQSh9/3YLOscLtbr3hTE9efD9oy0TYi3CpURtgUj3ht
	 jOdGEHYjqEmsA==
Message-ID: <sashiko-outbox-266330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx5e: TC, Fix CT label mapping leak in
 NIC flows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wanhui Fu" <fuwh1120@163.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261213054248.926697-1-fuwh1120@163.com>
References: <20261213054248.926697-1-fuwh1120@163.com>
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
Date: Sun, 13 Dec 2026 05:50:53 +0000

> mlx5_tc_ct_match_add() takes a reference to the label mapping if the
> masked CT label is nonzero. mlx5e_tc_del_nic_flow() does not drop this
> reference when the flow is deleted or when flow setup fails.
>=20
> Call mlx5_tc_ct_match_del() in mlx5e_tc_del_nic_flow() as done in
> mlx5e_tc_del_fdb_flow().
>=20
> Found it by a self-developed static analysis tool and compile-test passed.
>=20
> Fixes: aedd133d17bc ("net/mlx5e: Support CT offload for tc nic flows")
> Signed-off-by: Wanhui Fu <fuwh1120@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213054248.9266=
97-1-fuwh1120@163.com?part=3D1
