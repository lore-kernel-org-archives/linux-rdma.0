Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357728;
	b=jHyxvyx8FToK+Y3DzqVc7GtijzCRVSxISKgSAF8LDAIz3FmNQdB6uBc8yufqkpJO+uAl
	 /rAXwfayCeY73qHDrwrwnfViWIh3ietZFb/C7dIMLh45B/pqU0Mma9IOsY0OPtlUYAFrC
	 XDkkAaA/GNV3MO51Pql2pfQfp/i+xO5H2Sns0YqpQpR59X1DuX9lbpmKRPs3l78TeNYFS
	 519s/ttM3IiIZ/CCFpoJxmSUbTNs4pI0yxiZ/V1ZKGQDbZJcwYApjzlix8UKKW+YBcJAs
	 B61wgnW5pbzONjudXz3kRN8XTKGm8MZ8cSANCCI10N81WVL962OPArUTl1z3SQWtIoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DiusNjVI9s44dtj/v4Joj9hQWOMcPE/V+fDrJXQ3Cvc=;
	b=CIWVz22o+weUVdAoxhRZKLQC0flSAnCJPDBP22TQ74n3yqcfYMNVdXMLfXduNrPkkfxT
	 ariiK0MEgplpN8DcSa29kk+YBMODbKCmC3Y6JPlH4HJm+vMyFVh/WmPiTNYFGBSw+yA6W
	 K0k93ht+xJtPhj4hnwFIyNFA4j3Yle8I3/7i1sVAG5L9sQTn1sv3YWUIOa784t2KssVWS
	 RKMlzlDymE4wJ2Sq68Ix3KUXGjks3iXh/EGDh6Kjd3eHUNRYvwV6iQJRgEbYulgLtI8sI
	 yMd1OJyX1IGzKiCMtecp5beTGVkssuI+XPMYNYiAHSGp25DyKE7+ZmwrAsaBbld/AEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjVtk04F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346AC606A331
	for <linux-rdma@vger.kernel.org>; Tue, 15 Dec 2026 18:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kjVtk04F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 003291F00936;
	Tue, 15 Dec 2026 18:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357728;
	bh=DiusNjVI9s44dtj/v4Joj9hQWOMcPE/V+fDrJXQ3Cvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kjVtk04FJU9WEz9ysecdVjSYVLtIJbsYvDH/5qEIiboKI3r33UwZMK0gB4BZPGnCo
	 xAGKh5eSEVWyo2DL6mMG0B95DE2SQ/Kq7Z4GGIb8WJ6stUbEFbRAZxghX7JBHcjRZ0
	 gIF6IiO1bAjgi8N+CzL11Cv1TEM4Zmrl+tUXFRGNiIQUojoeoLbicCV+Bmhhq5Vqq7
	 t7uIzw45bnhYiWoMwD9DAPDLHbHKoCYdFhBjJFHNud1H0ljuZP/zIRIs+VlRi8Nswb
	 VnYFIx+6aYojCV3Sv6GZycwuez8NtLi5Yem0nyV0+6UREP0HNmG9WtKnbemyKEJK8T
	 fF9YZ//acH08w==
Message-ID: <sashiko-outbox-271203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 0/6] tc flower: tunnel key partitioning for
 RX queue steering
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261214180145.1290933-1-acassen@corp.free.fr>
References: <20261214180145.1290933-1-acassen@corp.free.fr>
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
Date: Tue, 15 Dec 2026 18:02:07 +0000

Sashiko has finished reviewing this 6-patch series:

- Patches 1, 4, and 6: no issues found.
- Patch 2 ("net: flow_dissector: add a GTP-U TEID key"): 3 potential
  issues (2 Medium, 1 Low)
- Patch 3 ("net/sched: cls_flower: match the GTP-U TEID"): 1 potential
  issue (1 Medium)
- Patch 5 ("net/mlx5e: TC, match the GTP-U TEID in NIC flows"): 1
  potential issue (1 Medium)

Detailed reviews have been sent as separate replies to patches 2, 3, and
5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214180145.1290=
933-1-acassen@corp.free.fr
