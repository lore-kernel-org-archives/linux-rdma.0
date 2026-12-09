Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783332;
	b=DSoKnJcMnv+kiswUMz+vZc9YCZzuoWE1AnO47trSEL1KYh6YP7/k4Kjj6bLSGD1vKtir
	 X1sZvQGr1cUGPrad2jMmt67zYuBsgc8A9CvjSpkeYfu8k+Zlj3PlhDxEfUWJpFIMCPgCg
	 nLCExk/eORkWauuRI7SMNume30pQ68lDc0G+Z3c0almNTbywoLUoTX+iRsaSDJEt3OqnE
	 a0wBviwLY5YUkAFbIXZ25Yzieh5FL6RuqHUpCp0/kPjaxX3X7YFFjiasxbXlfHIv6/L/T
	 TYATx9VDhHT9h72YircBddHmJjnDYdH9t/+NeqMznsEXT0Pqe/L4h4WdI9lrAxge5JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783332;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sfird6ZChDQqW+iqRapuDTkJ8rj4WKOV36SshxNIx84=;
	b=Y8+ioL+/oWHa+kkRB3mvDDoaUx25pJeSrwSu6mknoFVhRjAF2NWOBXnDPPUz3VQpu9uw
	 tSnFj7XYItpUycjb3KYIRbWi5D9jV/bVZajxcnliUPi6FAdGuJUkcPA0Ku9pBwXOUeqjv
	 PtD4C+whFyzxlyRQ8mgyrD21g9j+xDjXHvQSY7P4viCvUs3OXu1DeM5slfceqSBXyV2FO
	 /bd8fqkPuWDpSZHYSGiPEWAGNaJ8WX9rQQkOTBYS6sd+IfMKc4ITC3vCWYlAhSeKUmMK1
	 o2l8yxgEcvX5XzbU6JBL/qH05fDgEd55UF5fpBxaYr42CDRDculgGo4/6taVcFl/MiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRAgoj3m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22792606A31D
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 02:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HRAgoj3m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD1F61F00936;
	Wed,  9 Dec 2026 02:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783331;
	bh=Sfird6ZChDQqW+iqRapuDTkJ8rj4WKOV36SshxNIx84=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HRAgoj3me8cUFSP2PSVkoEiDfgahI+v/WP1O329hy/W1gTU4QHo03LG6VGqJT0Yok
	 IUtpwdOrlUCrV9h2pkbTBE6Aas2Cos7yWInJUa+i5Z2rXC8up7vKzO776OE6mUjLe+
	 +cnkwysUvIaa+JujnRPs6Cx2g1Wt3doERlX8HUGYaRTaysL9obsOM297oWUKgKYQoG
	 hMYVcnB25yoUOY2rhlsmX2lpg68YQpfh795ijJDdLkkUJEV2zn8sT2AOYww9MWK9LB
	 RuKZaH/DAkojEqbQsV3xTuhFQlzqCcoUUI7yLrfA5WafDbX/X+Va/gNv4cIuYAzsNp
	 BOv1dCjb7yhxw==
Message-ID: <sashiko-outbox-257890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next] net/mlx4: fix error propagation in
 mlx4_load_one()
Reply-To: sashiko-reviews@lists.linux.dev
To: mdshahid03@gmail.com
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209021836.8543-1-mdshahid03@gmail.com>
References: <20261209021836.8543-1-mdshahid03@gmail.com>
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
Date: Wed, 09 Dec 2026 02:28:51 +0000

> From: Mohammad Shahid <mdshahid03@gmail.com>
>=20
> Several error paths in mlx4_load_one() can jump to cleanup
> labels without setting err to failuare value.
>=20
> When mlx4_check_dev_cap() rejects a VF configuration, its
> return value is not propagated at two call sites. As a result
> err can remain zero even though device initialization is
> being aborted.
>=20
> Similarly, When SRIOV_VALID_STATE() fails in the non-SYS_EQS
> path mlx4_load_one() jumps to err_sriov without setting err.
>=20
> Propagate the return value from mlx4_check_dev_cap() at both
> call and set err to -EINVAL when SR-IOV state validation fails.
> [ ... ]
> Fixes: de966c592802 ("net/mlx4_core: Support more than 64 VFs")
> Fixes: 7ae0e400cd93 ("net/mlx4_core: Flexible (asymmetric) allocation of =
EQs and MSI-X vectors for PF/VFs")
> Cc: stable+noautosel@kernel.org # untested fix to unlikely driver error p=
ath
>=20
> Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209021836.8543=
-1-mdshahid03@gmail.com?part=3D1
