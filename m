Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762323;
	b=pL1pLtALiTCyV2t3Zq0NgHZdFNB6ycbTbdy99rLHXoapDpBsOUhOwA/wVlXDwJlfcKZg
	 bqv5Ta1rj8BpLEwskLeYFF4ou8E4n6QU6/9npyx9REIDiRlHVQ86GZ+T0Ojum9xnmi8Vo
	 7lMJYfXjYrlh8YqleB35TWD4g4NSqBZCcpJAs2Ou96EBl+F2wFwq/PK6prv8X9+QCXAO/
	 zyFcjlotOBR4TFLEAKgAF8xgqxoUU9sK5hyYOAcXrcXy3klH5tW4QcAQ4hb+x3njWr+KR
	 xO1YGpz712wz4twijJ3aFsNu4mwc9wciywfOKIDw/fZ8a+Y7fBiSxEsC2P0NyZ5iJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762323;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dp9aAILlm2y4Fxc45gEg5WdET32Aw1GQD2wjc3spDxI=;
	b=pLq4WHi/Hws6uOiB4Gol+QCJPaNrgT7OvLlYA97yUywFkOJL6qSNDnHCiOAqq/p/ghqZ
	 uHrXMrLyTcQmaP9v3jSCk5PSO2UPkVfRTfNxz9hfVKI2t3ZEeOcp6pVZwXDebLYQdI5IL
	 Ygj63k8hKG5CQT1p+qmhND0NVbaYklsb/H0Us1h9IuVx2MhFYmJLCTBYuE8G/3QUmzAdc
	 9zBSkVminfmvp73TBbpDjYZkUbIS1EFtiApbbswbIv99CBDquU0WrWS4YHiwEAXDp2vEp
	 a1Icg/+gMLUtwuNIuLNl4/mYE+lmDW195AlM+BB756U0ft9meb5z6OufwEsxdKOm8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXQzxgpA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D3DE606A687
	for <linux-rdma@vger.kernel.org>; Tue,  8 Dec 2026 20:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PXQzxgpA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C5A351F00A11;
	Tue,  8 Dec 2026 20:38:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762322;
	bh=dp9aAILlm2y4Fxc45gEg5WdET32Aw1GQD2wjc3spDxI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PXQzxgpA0Eju3fntp7hlEnn1ixXHMz0pYaIaD5VqTiqOE+QyMKj4C2xp8Hkw04fUM
	 6N71pC08mUYH/whCuvOlkNBdZj+OftK5NgzJPMrc0O+QHSIiEjjDjmSTLrStT9hGK8
	 5NCoYI+rGSgvlNfc5A9IHz3s3UwNpWxFCoJ3x1iNaMK4N0Q+cAtJVtUGuvw9PIRc5C
	 UHGJ4jOSjueI3Hi4fiP2Pb0V5jIkyI2e+kkDWT4vhZctK7asFUpC4/5hKDMUsPjCwQ
	 Tnlnc2ihl1EORAgSD1vkZVeJsBM4sl87iWAttZNrjX7Vs9rTW2XAUW4I1O2joit5xA
	 qqAFyQcPoPobg==
Message-ID: <sashiko-outbox-257438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next V5 7/7] selftests: drv-net: Add PSP HW GRO
 conformance tests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tariq Toukan" <tariqt@nvidia.com>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261207203614.1309090-8-tariqt@nvidia.com>
References: <20261207203614.1309090-1-tariqt@nvidia.com>
 <20261207203614.1309090-8-tariqt@nvidia.com>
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
Date: Tue, 08 Dec 2026 20:38:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests: drv-net: psp_gro enables PSP before gro_lib
  disables LRO
--

commit 0a42784b6f495f20b665cb47d80c212c03db5295
Author: Cosmin Ratiu <cratiu@nvidia.com>

selftests: drv-net: Add PSP HW GRO conformance tests

This commit adds PSP hardware GRO conformance tests in psp_gro.py, reusing
the existing gro test binary via gro_lib.py with a new common_args paramete=
r.

> diff --git a/tools/testing/selftests/drivers/net/psp_gro.py b/tools/testi=
ng/selftests/drivers/net/psp_gro.py
> new file mode 100755
> index 0000000000000..0f82fd0102ead
> --- /dev/null
> +++ b/tools/testing/selftests/drivers/net/psp_gro.py
> @@ -0,0 +1,127 @@

[ ... ]

> +def _run(cfg, test_name, protocol, versions):
> +    """Sets up, associates and runs one gro test case under PSP + HW GRO=
."""
> +    _setup(cfg, max(versions))
> +
> +    run_test(cfg, "hw", protocol, test_name,
> +             common_args=3D_psp_args(cfg, versions))

[Severity: Medium]
Can calling _setup() before run_test() fail with -EBUSY when LRO is initial=
ly
enabled on the test interface?

_setup() calls init_psp_dev(), which enables PSP via dev_set() before
run_test() disables large-receive-offload in gro_lib._setup().  On mlx5e,
accel_psp_fs_create() rejects enabling PSP with -EBUSY while NETIF_F_LRO is
set, causing every test case to fail if the interface starts with LRO on.

The same ordering also breaks LIFO defer teardown: the deferred ethtool
restore runs before PSP is disabled, causing mlx5e_fix_features() to warn
and strip NETIF_F_LRO instead of restoring the interface state.
test_psp_after_reconfig() has the same ordering.

Disabling LRO before enabling PSP would avoid both the setup failure and the
inverted teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207203614.1309=
090-1-tariqt@nvidia.com?part=3D7
