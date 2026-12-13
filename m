Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200181;
	b=q3C+VDLBeM0ycOZOYkQoekPvj9uotfHHpi0KEnj0U0DrHNezZUXo9R0KOgfeaJqOL4Sm
	 X038f0fZP6mvcv+xx9igt/h2XvwcVmpN7Zk7gXNInyxpwcOfy53wn6UBLuw/h/PY10nh3
	 XAlGZUHQatonGEJp5K3mJz484CJ6WS7qqtaGmzYJv5nTacRz8VyU8dOt8dtoByIW53NWt
	 G26XG7VvtGqkAHPxesQJetTlCBj/FAsRden9PSjmGxnMbFak4jEmXL+a/s3YDK6hVy0dp
	 cZbPdNU8Uq/n6tVMjEjwuIyBKPvnXowNHM0s93qG4AVa8nEmysgkMJOVbknFT7zANRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200181;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=58XgLIjeajHHsh9tdEVXqDUOdEYsOAVeTB5Nd8yajDo=;
	b=BdS233uKZzsGmQ4t9Wr/f3uimAYi9TVDWnNm2ly6gVN8orFZEmP60RNd4XFRUAQQoOuY
	 utHe1e1A3ptbvcUtoXFiVek8CBVt4HYrfAz3ml3wVYvps0rjwKpjvaLDafjsUBHop1wgi
	 QbBsLdxC/EkoH/+N6dZc0waPxqNL98LqwEhbpy07Fh8NUiw3ptxUT4GOVh3v6UkNtSZNC
	 NQ20XI9GRJIRwyWgcNeFONqPhdlcDVJRYQbrT6W3YNGY6nGJH64ks7/auRDdVuEgmjBvr
	 COa0ha8Sramswvbpsmoine0VRStqCI75joBLQrhzqWumR/j5zzBo0ioLzvzQpxg+DAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=UHj624hH;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB0B606A31D;
	Sun, 13 Dec 2026 22:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDB0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=UHj624hH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797200178; bh=X5K32DjGxJTnnVufZysUS7jmGSFApkY0tH87mUfVkis=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=UHj624hHblCvQkcSyhHM4hor2buNU3s0i1UKBqxNATX1oXrZKX0cC/VnDfMeJq2S1
	 CtA8vM6S0lYPlXj1sO9QAKmNt9NGHEiaejEiuqNuxC5aUmAa4PWU5zoh2pDN5Gugmi
	 sAX1PB9Ol5mPO8z6D4iVDaORE+iLL4or4OKzpVAIEKxPtxzMXqvUZ0c0cAaDho9wSs
	 /heJ90S5MOBy1xN7BLfqRsZDDgwIOINnbbsPAwIy8doO71uzxakMNC6IkqhPHJr4Rr
	 mtXs8CIIai/K4cWqjI6hJQW6efvGO4PYEbowcKmupYEXGI59QAMqtBmjKzWtXbXoDz
	 PKA6dH8Gwp0Sg==
Received: from [0.0.0.0] (unknown [213.228.1.188])
	by rcs.proxad.net (Postfix) with ESMTPSA id 15DED44C011A;
	Sun, 13 Dec 2026 23:16:17 +0100 (CET)
Message-ID: <71a67455-9d73-492d-a202-068d765e72e3@corp.free.fr>
Date: Sun, 13 Dec 2026 23:16:16 +0100
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net-next v4 4/6] selftests: forwarding: tc_flower: test
 the GTP-U TEID key
To: netdev-bot+sashiko@kernel.org
Cc: saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 jhs@mojatatu.com, jiri@resnulli.us, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, jianbol@nvidia.com,
 donald.hunter@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, dsahern@kernel.org, idosch@nvidia.com,
 shuah@kernel.org, netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261209160921.274900-5-acassen@corp.free.fr>
 <179718368578.3136.11518995470649365076@kernel.org>
Content-Language: en-US
From: Alexandre Cassen <acassen@corp.free.fr>
In-Reply-To: <179718368578.3136.11518995470649365076@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/13/26 18:41, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> 
> Can this probe tell a missing feature apart from a broken one?
> 
> The probe ignores the exit status of its tc filter add and throws away its
> stderr. Only the grep on the tc filter show output decides whether the test
> runs or is skipped. Three different cases end up on the same path:
> 
>    - an old tc that rejects the gtpu_teid keyword
>    - an old kernel that ignores the unknown attribute
>    - a regression in the new kernel code, for example fl_set_key_gtpu()
>      wrongly rejecting a valid filter, or fl_dump_key() no longer dumping
>      TCA_FLOWER_KEY_GTPU_TEID and TCA_FLOWER_KEY_GTPU_TEID_MASK
> 
> In the third case, wouldn't the test report a skip instead of a failure?


In v4, yes. v5 will probe tc through its help text, like
check_tc_fp_support() in forwarding/lib.sh. A kernel that refuses the
filter will then fail the test. The dump still decides for the kernel,
because an old kernel ignores the unknown attribute. A kernel that stops
dumping the key would still read as an old one.




> The probe also expects iproute2 to print the masked key as exactly
> "gtpu_teid 256/0xf00". The kernel only dumps the raw attributes, and the
> commit message does not give a minimum iproute2 version. If the printed
> format is different, would the test be skipped on every run?


v5 will only look for gtpu_teid in the dump.



> Both the skip_sw early return and this skip return 0 without calling
> log_test() or log_test_skip(). tests_run() ignores the return value of each
> test, and EXIT_STATUS only changes inside log_test(). As a result, no
> "TEST: ... [SKIP]" line is printed and ksft_skip never reaches the exit
> status. Would something like this work instead?
> 
> 	log_test_skip "GTP-U TEID match ($tcflags)"
> 	return 0



For the probes, yes. v5 will use it there. Not for the skip_sw pass.
ksft_exit_status_merge() ranks a skip above a pass. One skip makes the
whole script exit with ksft_skip. Every device that runs the skip_sw
pass would then report tc_flower.sh as skipped. The test does not use
the hardware and stays out of that pass.



> [Severity: Low]
> What happens here if the negative check does not hold? Suppose a
> kernel regression lets cls_flower accept gtpu_teid without UDP
> destination port 2152.
> 
> check_fail() only records the failure in RET and then returns. The
> unmasked gtpu_teid 300 filter therefore stays installed at pref 1
> handle 101.
> 
> The next tc filter add uses the same pref and handle. tc sets
> NLM_F_CREATE | NLM_F_EXCL, so tc_new_tfilter() rejects it with -EEXIST
> ("Filter already exists") and the masked 256/0xf00 rule is never
> installed.
> 
> The test is already marked as failed at that point, so this is not a
> false pass. But the cleanup does not hold up in that case:
> 
>    - the later tc_check_packets calls on handle 101 run against the
>      gtpu_teid 300 rule instead of the 256/0xf00 one
>    - the output gets an extra RTNETLINK error, which hides the real
>      cause of the failure
> 
> Would it make sense to delete pref 1 handle 101 right after the
> negative check, with stderr discarded as the probe already does?
> Another option is a separate handle for the negative filter, removed if
> the add unexpectedly succeeds.

v5 will take the second option. The masked filter now holds pref 1
handle 101 before the negative check. The negative check uses pref 3
handle 103 and removes its filter.

I checked each case in QEMU: an old tc, a key the kernel ignores, a
refused filter and an accepted negative filter.

