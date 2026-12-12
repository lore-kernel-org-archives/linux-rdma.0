Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045019;
	b=tmjikG7GsgpD/Jz3M6WLjlnWoTUrAbFhYgzzLmumqrLCNNTQHs2JY3EGAs06uBy8xTuA
	 +Wlc/gRFx/MkECx8yArTbX0RIijk6EZzdP42QkQbbWkfmo1dmRqxpT9T1Uo7fGbzyFOGE
	 8nV3eF4OdQO7C5ytZSAIsnR4WE8Ug1tlMGuPScfrjnu2pwp1ckP4YYcfFBlR2Mxo7h8HK
	 XAcHV4zC/V/RHEhYR+pFwHcYhh05md5E0QyQRG7Y/jsR7Cm/JUIa4jvHBBav6tUsTN2OX
	 T+Hs9QUQsLmTiIy8WlCCe6ZtZvETOu+aYe4AULY4q+MFcQKgRFR/8U6DCOoss3qe65w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045019;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mjBa/NGoeCpQX3IPVdXhtPb5v1DpUy/TX3Wax+NSgk0=;
	b=hDGrvpB/TrxnBYqqvGR7gKUYq34nnbFksxfWVLXpnYAf5z1xDg2W/NOJP05zZXiS9xwl
	 w08p+yk0e9S2cVBHUrOC+NuxYqSDR4vu2D2/6yuIyRtrRStWjMofxQKCF5C+n6uE1+vbw
	 C6iYI7oQkOWmZ+ZClHFnN/DgZf/99rmQgiek7z7oSxnHk0FPFRrxvYNQl9zMaKNl5L2P1
	 BOlicFWo1N5QeiVbK0ofsJnn1FCjneQw0mnky6PGVWKYRgOWQ9GZeKZtu6pczT54ATKz5
	 RoGTsKi8p7Os0hP1iY4tAs7LvbQboGCcZKf1EEMR4y64lrcwQB/khEOO+5QD60K18Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fY/BUE09";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 256A4606A31A
	for <linux-rdma@vger.kernel.org>; Sat, 12 Dec 2026 03:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fY/BUE09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CFEB1F00936;
	Sat, 12 Dec 2026 03:10:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045018;
	bh=mjBa/NGoeCpQX3IPVdXhtPb5v1DpUy/TX3Wax+NSgk0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fY/BUE09s3khxYy4k4BguHpnMSfAZ1t958WQY7ztC129AvhIDeJXqnybYoF9xEkyj
	 kmnhLlN5oFsY0MCLxksjMoRnGU7BdCcJ7AyabBEEtOjVtTLWle1RQld2OzuHyHHWqT
	 ppIOWa1NMH0Yizo48uPlINNK1J7CvsaW9uoBxgG7eDVD6N1ivapgzi+8uNgGsuw89F
	 f8AcRqZ4YLTHKA80E3RazuAFwlNnDyWgp6jRfidWd7lYeR9B8Wnv9b0YgJpu2REYj3
	 ivieUbfWOsfQ7MZC4XlPFtoPtx3utk6W0z8f7GBvJmzOv2KoxGBRVNbEosc2QnWzKa
	 +cYjMGTMm/H+A==
Message-ID: <sashiko-outbox-264925@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH rdma-next] RDMA/core: Use the checked ndev in
 rdma_read_gid_l2_fields()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Weidong Wang" <weidongw@illinois.edu>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261211-kbug-l2629-v1-1-4db4ef27a31c@illinois.edu>
References: <20261211-kbug-l2629-v1-1-4db4ef27a31c@illinois.edu>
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
Date: Sat, 12 Dec 2026 03:10:18 +0000

> From: Weidong Wang <weidongw@illinois.edu>
>=20
> rdma_read_gid_l2_fields() checks the result of
> rcu_dereference(attr->ndev) for NULL, but then reads attr->ndev a second
> time for netdev_walk_all_lower_dev_rcu(). del_gid() clears attr->ndev
> while the GID attribute is still referenced, so the second read can
> return NULL and the lower device walk oopses on dev->adj_list.
>=20
> Pass the already checked ndev instead.
>=20
> Found by a static analysis tool.
>=20
> Fixes: 943bd984b108 ("RDMA/core: Allow detaching gid attribute netdevice =
for RoCE")
> Signed-off-by: Weidong Wang <weidongw@illinois.edu>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-kbug-l2629=
-v1-1-4db4ef27a31c@illinois.edu?part=3D1
