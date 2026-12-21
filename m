Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856763;
	b=kYdSv+zo++V/9zaLTKe+GODKmKefHnxHasM9P8xjDpCesnCzjvp0AGKgEsYU/MtZcyXQ
	 9mb+EHnI3HQMhJAhobZZMVlGkkwT7+ghIG21D8+12ovp/RqoFsLaig5R3vZ3q388ciXJ0
	 U7ywzw5mm81AU/SRo4R5OvyMxYgblfM4ZETXYuoOVGOLWBTVpCY5PZV2Ysz1fbtFRt1aQ
	 ngNLWoviXtqHeYPFnNPOewBYP+7tcw/BopSKQnXmUXH3TLDSqxC+yjTjinlDFTha6b6Dh
	 dW0lT94NMcf+ARvkfM7vF63PAEpDYrfljpqE75fPruwFDdojmDjJJqUMN3XNjOXsxLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856763;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=BxTZfupQPsUUAlrYo5uz7Jgo2u7CmAU+MPbNd9K4r5E=;
	b=0slO7L/maRHR19bXE/iAPjC8/OzU6ifehSBfU2N2/yn5qmlw+FtzX7NJi5KjDaeM48Uq
	 bE3LRS1PipIcdjNx4RZyBPP4XiCXOl7sJpMPhWHL5PHY0znSfUVJ3Pbzl3AlXTyyXCnh/
	 XufYrKQvhhQ8kgHuvcvNeq/15omZfpDwzCWw4hUyNe0/c+naSicy/VT4j0mSiLrosR1CA
	 psz45xFxBa/PGzrGZjwemat3aZMDnRajISuD8yMRZfFwGcbxfIwKJ8QnpFKrfU57632Kq
	 s1MkiTRnlYVdBBr0BQPaL9JGhlySbPycbv0QdCnVmQwVekcOyiyGd9LR802aopEolCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpot9il+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4ABD606A33B;
	Mon, 21 Dec 2026 12:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mpot9il+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 093E21F000D9;
	Mon, 21 Dec 2026 12:39:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797856762;
	bh=BxTZfupQPsUUAlrYo5uz7Jgo2u7CmAU+MPbNd9K4r5E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Mpot9il+OkBPbrtkUS4g+xjeAaY6EgF9uhC5KlufAT33mUNihnhJsncz48JIJULnG
	 8h1Nx7ZWyAZ4Vsb4JbmLZmJTIbptdJevaAQ9IbtllYaiT1sZIO3WmhGZPJl2Bcy9ZF
	 jnK9rnmmJeK8Cwc64ZL4/CFvf+rcVc5W1HOg+eKa4PSUTmMJJZsWFDq14zCkMaOj5M
	 SduLb1rl1dDthNFne7nMZKp61WCGsu1fnMqZid2HTeJio7F/Q7osD/Abp6SsuftNVV
	 oObe0YjFccvtiUChuH5RCuLfThhtDY0AOHboOtdfQEd8csb22kInsop917nJnzbCGQ
	 AEkzmOmT+qwzA==
Subject: Re: [PATCH net-next v6 5/7] selftests: forwarding: tc_flower: test
 the GTP-U TEID key
From: netdev-bot+sashiko@kernel.org
To: acassen@corp.free.fr
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 12:39:20 +0000
Message-ID: <179785676054.3147.17891206958424323338@kernel.org>
In-Reply-To: <20261217100953.1155893-6-acassen@corp.free.fr>
References: <20261217100953.1155893-6-acassen@corp.free.fr>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In tools/testing/selftests/net/forwarding/tc_flower.sh,
  match_gtpu_teid_test() is the first test in the script that calls…
- [Low] In match_gtpu_teid_test()
  (tools/testing/selftests/net/forwarding/tc_flower.sh), the negative…

--

selftests: forwarding: tc_flower: test the GTP-U TEID key

This adds match_gtpu_teid_test() to tc_flower.sh. The test checks that a
flower filter on a masked GTP-U TEID matches G-PDU frames inside the
mask, and does not match frames outside it, other GTP versions or short
packets. It also checks that a TEID filter without UDP destination port
2152 is refused, and it skips when tc or the kernel lacks the key.

> diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/testing/selftests/net/forwarding/tc_flower.sh
> index b58909a931129..24dbbce84275a 100755
> --- a/tools/testing/selftests/net/forwarding/tc_flower.sh
> +++ b/tools/testing/selftests/net/forwarding/tc_flower.sh

[ ... ]

> @@ -280,6 +281,79 @@ match_vlan_test()
>  	log_test "VLAN match ($tcflags)"
>  }
>  
> +match_gtpu_teid_test()
> +{
> +	RET=0
> +
> +	# The test only needs the software match
> +	if [[ $tcflags == "skip_sw" ]]; then
> +		return 0
> +	fi
> +
> +	# An old tc does not know the key
> +	tc filter add dev $h2 ingress flower help 2>&1 | grep -q gtpu_teid
> +	if [[ $? -ne 0 ]]; then
> +		log_test_skip "GTP-U TEID match ($tcflags)" "tc lacks the key"
> +		return 0
> +	fi

[Severity: Low]
Does this make the whole tc_flower.sh run exit with SKIP on any system
whose tc does not know gtpu_teid?

log_test_skip() in tools/testing/selftests/net/lib.sh is:

log_test_skip()
{
	RET=$ksft_skip retmsg= log_test "$@"
}

log_test() merges RET into EXIT_STATUS with ksft_exit_status_merge(), and
skip ranks above pass. This check runs in the default skip_hw pass, so it
is not limited to devices that offload tc.

The other capability checks this script uses, such as
check_tc_mpls_support() in forwarding/lib.sh, only print and return:

		echo "SKIP: iproute2 too old; tc is missing MPLS support"
		return $ksft_skip

So before this patch, a clean run of tc_flower.sh exited 0. With this
patch it exits with ksft_skip (4) even when every other test passes. That
lasts until iproute2 learns gtpu_teid.

The commit message gives this reason for leaving out the skip_sw pass:

  A skip there would mark the whole script as skipped on every device that
  offloads tc.

The same whole-script skip still happens in the skip_hw pass with an
older tc. Could the commit message mention this?

The commit message and the docs patch in the series, which uses gtpu_teid
in tc examples, also do not name the iproute2 change this test needs.
Could they name it?

> +
> +	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
> +		action drop
> +	check_err $? "Refused a TEID filter"
> +
> +	# An old kernel accepts the filter and drops the key
> +	tc filter show dev $h2 ingress pref 1 | grep -q gtpu_teid
> +	if [[ $? -ne 0 && $RET -eq 0 ]]; then
> +		tc filter del dev $h2 ingress protocol ip pref 1 handle 101 \
> +			flower
> +		log_test_skip "GTP-U TEID match ($tcflags)" \
> +			"the kernel lacks the key"
> +		return 0
> +	fi
> +
> +	tc filter add dev $h2 ingress protocol ip pref 3 handle 103 flower \
> +		$tcflags ip_proto udp gtpu_teid 300 action drop 2> /dev/null
> +	check_fail $? "Accepted a TEID without UDP destination port 2152"

[Severity: Low]
Is this assertion sure to reach the kernel check?

stderr is thrown away and only the exit status is checked. A refusal from
the tc parser therefore looks the same as a refusal from the kernel.

iproute2 already refuses spi without ESP/AH and l2tpv3_sid without l2tp
in userspace. If its gtpu_teid parser does the same here, the request
never reaches fl_set_key_gtpu() in net/sched/cls_flower.c:

	if (key->basic.ip_proto != IPPROTO_UDP ||
	    key->tp.dst != htons(GTP1U_PORT) ||
	    mask->tp.dst != htons(U16_MAX)) {
		NL_SET_ERR_MSG(extack,
			       "GTP-U TEID requires UDP destination port 2152");

In that case the test would still pass if the kernel check were removed
or broken. I could not check the iproute2 side, because the series does
not name that change.

Would it help to match the extack text, or to use a command line that tc
accepts and only the kernel refuses?

The full-mask part of the check (mask->tp.dst != htons(U16_MAX)) is also
not tested. A filter with dst_port 2152/0xff00 would cover it.

> +	tc filter del dev $h2 ingress protocol ip pref 3 handle 103 flower \
> +		2> /dev/null

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217100953.1155893-1-acassen%40corp.free.fr
