Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918983;
	b=MJTK6u2mcgAniFdHDJAhwoC3fkVwTSoMDVDuEnFkFq+1Abiwo33EaJ8hYxcGd2Ie0gsp
	 cSQGBMOLGDBPeo3sZ/m6zSqUXSWYUrfEj79KeMFBeYg5XrQ+MQFwnmrQ8kZTxife+dQGm
	 sxZpl+sA8L4MerN0rlXsKDRP6/E2sYRUC5JkJsFRTRtIDXfAWrG706xni95IRao+Y/NKL
	 y/j3BYNI7tXa8vx4ysXjMRW95FlhPRLUlIMTfaIq/xOLA28IP8ggkaAqwmEaMf7knURnD
	 /x4esalpSdNJtp8wYknouXS5eXzCO6+rPvmpZecJ/qjYzEg49JY1v5zpu9aGgfxZk1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918983;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tsEpv9g7eqOdsEWNu5ojT+dRmkBCxXCRgLUDkYDl39Q=;
	b=HVoUlKl1aZC4hOivLCfGyzZsWlbVdzSs122/7dU9WV7p4igYzhPT44Was4audae80q/8
	 0NDpAL846EL394yx5etREhyK5mQquLvXhUr5d/MzarrXBd9ffsTL2Nn39sM8ZhDwjpBLP
	 8WPAB7b33OPSXPg+Lj+BeH+oiHSI9ReA2uCeo0tWgIuiw4Ir9DeC/fqUvX7BhzA4cfTcv
	 iyS6bgQaDLGGXWm5YmknW/s2F7TPjlz17Zgj8xpvOmLJ7WKJrIWUTXUippUs4EQPnVYIK
	 EVAXYbyshzAnALCXahViJThFWz+SZRHBWZDRQgCpPYjddD4AHLgpLmGnYH0TFNYtCeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeqCTnAk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D48606A32D
	for <linux-rdma@vger.kernel.org>; Thu, 10 Dec 2026 16:09:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GeqCTnAk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F531F0092B;
	Thu, 10 Dec 2026 16:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796918983;
	bh=tsEpv9g7eqOdsEWNu5ojT+dRmkBCxXCRgLUDkYDl39Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GeqCTnAk09wYOxFnmDhQl5fK7Vv7TALuIuVPMroxhn4gHWa3/2g2oYPyb7HHNmw+x
	 Xzos/CPvGe1VmRYxozkc/5iCI8Pkyf1z2qC4E0tuf7x8krWeStLPd8hXpzmofjprAO
	 D8nzYzFkf6VUaQ6H5L+73iaBaDULZGKrpCwQhLPl6oY+yCl4MVXsYDQXNjKhpPpBRu
	 3lxIrPbjOk0EX0gjosgzBKtURQpA0j85j4plaSVCDexqBXNWjkOpehKFC6xjxRhybb
	 T9/4dRjeTTzuw7NpHo9vOKkaoUcA9U0waOeXRNm5+dbhDkb0o28OQjVo93I34FmxZu
	 xkdg3lOK3C2yw==
Message-ID: <sashiko-outbox-261553@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v4 4/6] selftests: forwarding: tc_flower: test
 the GTP-U TEID key
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Cassen" <acassen@corp.free.fr>
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261209160921.274900-5-acassen@corp.free.fr>
References: <20261209160921.274900-1-acassen@corp.free.fr>
 <20261209160921.274900-5-acassen@corp.free.fr>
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
Date: Thu, 10 Dec 2026 16:09:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: forwarding: missing handle 101 cleanup in
  match_gtpu_teid_test()
- [Low] selftests: tc_flower: match_gtpu_teid_test() bypasses
  log_test_skip()
--

commit 4d912e5e38af8ac134905beea27aa2c049620f17
Author: Alexandre Cassen <acassen@corp.free.fr>

selftests: forwarding: tc_flower: test the GTP-U TEID key

This commit adds a GTP-U TEID matching test case to tc_flower.sh,
covering masked and exact TEID matches as well as rejecting a TEID
filter without UDP destination port 2152.

> diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/=
testing/selftests/net/forwarding/tc_flower.sh
> index b58909a931129..9fbfb8b29deb3 100755
> --- a/tools/testing/selftests/net/forwarding/tc_flower.sh
> +++ b/tools/testing/selftests/net/forwarding/tc_flower.sh

[ ... ]

> @@ -280,6 +281,63 @@ match_vlan_test()
>  	log_test "VLAN match ($tcflags)"
>  }
> =20
> +match_gtpu_teid_test()
> +{

[ ... ]

> +	if [[ $ret -ne 0 ]]; then
> +		echo "SKIP: tc or the kernel lacks the GTP-U TEID key"
> +		return 0
> +	fi

[Severity: Low]
Should this call log_test_skip() instead of echoing a skip message and
returning 0?

Without log_test_skip(), EXIT_STATUS stays at ksft_pass instead of
ksft_skip, so kselftest/runner.sh reports a pass when tc or the kernel
lacks gtpu_teid support.  Calling log_test_skip "GTP-U TEID match
($tcflags)" with the skip reason fixes the exit status and output.

> +
> +	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		$tcflags ip_proto udp gtpu_teid 300 action drop 2> /dev/null
> +	check_fail $? "Accepted a TEID without UDP destination port 2152"
> +
> +	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
> +		action drop

[Severity: Low]
Should pref 1 handle 101 be deleted after check_fail in case the negative
test unexpectedly installs the filter?

check_fail() only records the failure in RET and continues, so the next
tc filter add reuses pref 1 handle 101 and fails with -EEXIST.  The
remaining packet checks then run against the unintended gtpu_teid 300
rule instead of the masked 256/0xf00 rule.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209160921.2749=
00-1-acassen@corp.free.fr?part=3D4
