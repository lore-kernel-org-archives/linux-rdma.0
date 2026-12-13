Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183687;
	b=0SYKMsQeR7ETs2Y2/41Zebs7O7rqTlHRw9mlJDmXCVqXsfd5C/kArkBTrWvXtYSGCN0/
	 fWQlaDKuN7XcKt5KKk+BXVnMoevwSJbRjiBYKAEOZk+HX3ayJFBpJWDYHjXxbT0m4gvNO
	 z3HZbJI+PfaHTCK6oHDANjtO3q++zBAD/GNge/mOqbOwWayhaioQXnLzhvYZOx/yG3pej
	 WLNWDkTDIzDvlfoFWbTH2PDkKSJkYz95G2yfUEzrex2orxNtlfbNe4WbQPRkmpwAqRGmP
	 1P5d3brdjf6rAxa3tw63HM4MIGMIdtbqIrnmONIUH22D2UhIsOrqFjyNdk5Mvrx63GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183687;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oA9dmIBN3NTOK+YDZJ8XzdypNEkPVEjlXY3ttHzkUXc=;
	b=itWUntXb+/5bTtQM2cEsNhZGcQnr1aFH71adVGu9nkYz3GCJDAOJvBHpXdKpZwt3wbod
	 ster11NJ/MiRCpgeZnmQ/4jnGhx8k720FDkRgy3bBk4TWvBIxoX0umNAIsWQtdw77jsBx
	 IOnQ0X1CjhDgwtVHqnwA0EfkMx2KzsE90ZuWIlsAftFxm1rwps/DIlgPlc5ztpJVkI7g6
	 y5Eg5qQZsfvWvQBN5NC5V9IdtM7n43x+aMls+325Q6WB/X9Y0mhkGyYI1v4xxZWHSvqZ1
	 Hn4A7Dk+gooZ5WqD7iAMGA4UCjOTK0qxOwWN6jdkpa7ZSvAh4OTXyFQjgjiImgKK6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajG6OCg3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99743606A327;
	Sun, 13 Dec 2026 17:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajG6OCg3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31C621F01565;
	Sun, 13 Dec 2026 17:41:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183687;
	bh=oA9dmIBN3NTOK+YDZJ8XzdypNEkPVEjlXY3ttHzkUXc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ajG6OCg37t1SbqUKIkPzXlAZEnLuiMZ4GePhMWI0kWxFgHDuN1y181vbMTtNDLQmk
	 7Vi4a44uLZklMwEv8yo+777mUyPoRDJX0sb382bJsADcOm2ilJt30s8jefN1UKQHG8
	 jYpzdN5nTgQntkFH8oHpXpmDhLZDjJgvpj2PJEU+4CVgAmnb3fge+9xwkkSpJ253m/
	 3bVegu5XFQEpqmldhJIG/OHVJBo+AC1KwUOgPgRbKSnoJZT6YXJtOypr/3zzE9eGaa
	 EFJu6CjJk5+qcKQhKw24ZSIB1H4b4toE8Hrl58nrLqh2xCJMHv/+/6yi4SAWEAwpGa
	 B8+Y1m4UwY6eA==
Subject: Re: [PATCH net-next v4 4/6] selftests: forwarding: tc_flower: test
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
Date: Sun, 13 Dec 2026 17:41:25 +0000
Message-ID: <179718368578.3136.11518995470649365076@kernel.org>
In-Reply-To: <20261209160921.274900-5-acassen@corp.free.fr>
References: <20261209160921.274900-5-acassen@corp.free.fr>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In match_gtpu_teid_test()
  (tools/testing/selftests/net/forwarding/tc_flower.sh), the feature…
- [Low] selftests: forwarding: missing handle 101 cleanup in
  match_gtpu_teid_test()

--

selftests: forwarding: tc_flower: test the GTP-U TEID key

This adds match_gtpu_teid_test() to tc_flower.sh. It checks that a masked
TEID filter matches a TEID inside the block and not one outside it. It also
checks that a TEID key without UDP destination port 2152 is refused, and it
runs a probe filter first so the test is skipped when tc or the kernel lacks
the key.

> diff --git a/tools/testing/selftests/net/forwarding/tc_flower.sh b/tools/testing/selftests/net/forwarding/tc_flower.sh
> index b58909a931129..9fbfb8b29deb3 100755
> --- a/tools/testing/selftests/net/forwarding/tc_flower.sh
> +++ b/tools/testing/selftests/net/forwarding/tc_flower.sh

[ ... ]

> @@ -280,6 +281,63 @@ match_vlan_test()
>  	log_test "VLAN match ($tcflags)"
>  }
>  
> +match_gtpu_teid_test()
> +{
> +	local ret
> +
> +	RET=0
> +
> +	# The test only needs the software match
> +	if [[ $tcflags == "skip_sw" ]]; then
> +		return 0
> +	fi
> +
> +	# An old tc refuses the key and an old kernel drops it
> +	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		$tcflags ip_proto udp dst_port 2152 gtpu_teid 256/0xf00 \
> +		action drop 2> /dev/null
> +	tc filter show dev $h2 ingress pref 1 | grep -q "gtpu_teid 256/0xf00"
> +	ret=$?
> +	tc filter del dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		2> /dev/null
> +	if [[ $ret -ne 0 ]]; then
> +		echo "SKIP: tc or the kernel lacks the GTP-U TEID key"
> +		return 0
> +	fi

[Severity: Medium]

Can this probe tell a missing feature apart from a broken one?

The probe ignores the exit status of its tc filter add and throws away its
stderr. Only the grep on the tc filter show output decides whether the test
runs or is skipped. Three different cases end up on the same path:

  - an old tc that rejects the gtpu_teid keyword
  - an old kernel that ignores the unknown attribute
  - a regression in the new kernel code, for example fl_set_key_gtpu()
    wrongly rejecting a valid filter, or fl_dump_key() no longer dumping
    TCA_FLOWER_KEY_GTPU_TEID and TCA_FLOWER_KEY_GTPU_TEID_MASK

In the third case, wouldn't the test report a skip instead of a failure?

The probe also expects iproute2 to print the masked key as exactly
"gtpu_teid 256/0xf00". The kernel only dumps the raw attributes, and the
commit message does not give a minimum iproute2 version. If the printed
format is different, would the test be skipped on every run?

Both the skip_sw early return and this skip return 0 without calling
log_test() or log_test_skip(). tests_run() ignores the return value of each
test, and EXIT_STATUS only changes inside log_test(). As a result, no
"TEST: ... [SKIP]" line is printed and ksft_skip never reaches the exit
status. Would something like this work instead?

	log_test_skip "GTP-U TEID match ($tcflags)"
	return 0

The check_tc_mpls_support() and check_tc_erspan_support() helpers in
forwarding/lib.sh also just echo SKIP, so the silent skip follows an
existing convention. Two things are new in this patch: the probe relies on
the dumped text, and kernel regressions get reported as a skip.

> +
> +	tc filter add dev $h2 ingress protocol ip pref 1 handle 101 flower \
> +		$tcflags ip_proto udp gtpu_teid 300 action drop 2> /dev/null
> +	check_fail $? "Accepted a TEID without UDP destination port 2152"

[Severity: Low]
What happens here if the negative check does not hold? Suppose a
kernel regression lets cls_flower accept gtpu_teid without UDP
destination port 2152.

check_fail() only records the failure in RET and then returns. The
unmasked gtpu_teid 300 filter therefore stays installed at pref 1
handle 101.

The next tc filter add uses the same pref and handle. tc sets
NLM_F_CREATE | NLM_F_EXCL, so tc_new_tfilter() rejects it with -EEXIST
("Filter already exists") and the masked 256/0xf00 rule is never
installed.

The test is already marked as failed at that point, so this is not a
false pass. But the cleanup does not hold up in that case:

  - the later tc_check_packets calls on handle 101 run against the
    gtpu_teid 300 rule instead of the 256/0xf00 one
  - the output gets an extra RTNETLINK error, which hides the real
    cause of the failure

Would it make sense to delete pref 1 handle 101 right after the
negative check, with stderr discarded as the probe already does?
Another option is a separate handle for the negative filter, removed if
the add unexpectedly succeeds.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261209160921.274900-1-acassen%40corp.free.fr
