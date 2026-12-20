Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797728174;
	b=VqMYJ+oxbylBkooPErll3g8sE6rxQBKypUHKBKqkmKufK7yPcGG9t6oy7AQ3DYsiTDvp
	 vF8htM57WDCW+dSB04rLfF9/zpe0JmnRe6+X/0CI3NE840cDODFUTNi6MsNojY//h+FNM
	 ivLmI//qw3Lj4OtifKGAJ3pDOfUUr8VHH/9VAMlErw81ORvEgt3ZgJ0BUYZkYB9uYOk5Q
	 H9S/lXzMSJFMYekf7rvfSLkMOu8891ITZ9hhSOzg2tJDTMvi2ldaUET+lBwNy/Hc6Rjs+
	 YndFR6hPmBzL3S3HMttRFV3slxXiEirhRnkzWtC6tl2YP1QFM8c7MeSsbzc1o3ZtTAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797728174;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jNRU1eslwLFvGdEYKxq9ix58cijvSio593QWaHJNLcE=;
	b=zwfoA+y+zvc0rk+M8Tk6qo9VHinOeFKgqfE60m1IHKKGqKJgBXTLkQoVmSSgoPCSi3K5
	 cTpXvDXGiinkkHSBSkCJj572HRor/bNaR6RRJINZTdIVPP88n5KsplhCapmVaGLj/zZUq
	 o1N2yXdfH5lKL0heo5qHoJ6fW8wRchoVJWWtEkQXCGUjfojDPPLImxbaW1r+SuGAgopV8
	 cr9M6z+ttIh5JF+c9PNOhlvYzimdmo1qrYgxL4qu9nnyHpii1UQgs5mWU81PM9x5atXz6
	 WjruIWMekNk+r2NGx568suRmJ1e6RJDD0dV1Yf8AHVfEsqHyaMqE6uwuGGruYmnjrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijvk1cZ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F41F0606A688;
	Sun, 20 Dec 2026 00:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijvk1cZ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B44B1F000DE;
	Sun, 20 Dec 2026 00:56:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797728173;
	bh=jNRU1eslwLFvGdEYKxq9ix58cijvSio593QWaHJNLcE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Ijvk1cZ+4/EIjNRoBB7UohQRaGouTQgJBh4bwsCq0hs4NTPnTcAHl03rNlox9KAqo
	 7XX+sfy/O21ZRAIxE6U9kubbwJosAgOLUtwNfsizA4pCI+DA3BtsSVDAPNhU5mfSAc
	 mY+XjW88tKjq25/XgbUfM8MWi5GoU12OHSBxdMFUgumKYnVqv5jbzQhd9Dd2gWHAcK
	 OP9U75sjoRk6e0RlCQ8RioUkztuhCuQSUywZHY5XDjUNI/01JCkSvr6T+60ZVijf0a
	 TTOT857fNL9uSyTfGMDzGW4MCswcO6+2TUiV9dvKUIYOIPYw5SBLxLNJXe4woEdNh9
	 PbiAYYu1imJpA==
Subject: Re: [PATCH net-next v8 3/3] selftests: net: check TCP IP IDs across
 tunnels after GRO and GSO
From: netdev-bot+sashiko@kernel.org
To: julius@bairaktaris.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 andrew+netdev@lunn.ch, dsahern@kernel.org, idosch@nvidia.com,
 ncardwell@google.com, kuniyu@google.com, steffen.klassert@secunet.com,
 herbert@gondor.apana.org.au, ecree.xilinx@gmail.com, andy.moreton@amd.com,
 alex.austin@amd.com, linux-net-drivers@amd.com, saeedm@nvidia.com,
 tariqt@nvidia.com, mbloch@nvidia.com, leon@kernel.org,
 linux-rdma@vger.kernel.org, alexei.starovoitov@gmail.com, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 john.fastabend@gmail.com, sdf@fomichev.me, nhudson@akamai.com,
 mboone@akamai.com, ameryhung@gmail.com, izaiahsun@gmail.com,
 zirajs7@gmail.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, shuah@kernel.org, bpf@vger.kernel.org,
 ipsec@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Sun, 20 Dec 2026 00:56:10 +0000
Message-ID: <179772817057.3147.6948755512723406091@kernel.org>
In-Reply-To: <20261218102241.3268842-4-julius@bairaktaris.de>
References: <20261218102241.3268842-4-julius@bairaktaris.de>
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

- [Low] In tools/testing/selftests/net/tcp_fixedid.sh, capture() waits
  for the receiver to print "ready" (`slowwait 10 grep -q ready…

--

selftests: net: check TCP IP IDs across tunnels after GRO and GSO

This adds a selftest that sends TCP segments with fixed or incrementing
IPv4 IDs from a packet socket. GRO on a veth merges them, and the merged
packets are forwarded into IPIP, GRE, VXLAN, 6in4 and netdevsim-offloaded
ESP paths. A packet ring receiver then checks that the IPv4 IDs coming
out of software segmentation match what the sender wrote, or are unique
or incrementing as expected for new outer headers.

> diff --git a/tools/testing/selftests/net/tcp_fixedid.sh b/tools/testing/selftests/net/tcp_fixedid.sh
> new file mode 100755
> index 0000000000000..efa43c719523a
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_fixedid.sh
> @@ -0,0 +1,536 @@

[ ... ]

> +capture() {
> +	local f="" o=""
> +
> +	case "$3" in
> +	fixed) f=-f ;;
> +	none) f=-N ;;
> +	esac
> +	[ "$4" = fixed ] && o=-F
> +	[ "$4" = incr ] && o=-O
> +	: > "$RESULT"
> +	ip netns exec "$1" "$TX" -R -i "$2" -c "$TOTAL" -w 3000 $f $o \
> +		> "$RESULT" &
> +	CAP_PID=$!
> +	if ! slowwait 10 grep -q ready "$RESULT"; then
> +		# it must not write "ready" over the message
> +		kill_process "$CAP_PID"
> +		echo "not bound within 10 s" > "$RESULT"
> +	fi
> +}

[Severity: Low]
Is the receiver waited for twice when it does not print "ready" in time?

kill_process() in lib.sh already reaps the pid after killing it:

tools/testing/selftests/net/lib.sh:kill_process() {
	local pid=$1; shift

	# Suppress noise from killing the process.
	{ kill $pid && wait $pid; } 2>/dev/null
}

However, every caller of capture() then waits on the same pid
unconditionally. For example, run_encap() does this:

	wait "$CAP_PID"

run_decap(), run_encap_decap(), run_6in4() and run_esp() use the same
pattern.

With bash 5.x, a second wait on a pid that has already been reaped prints
"wait: pid N is not a child of this shell" to stderr and returns 127.

The verdict is still correct, because RESULT holds "not bound within
10 s" and check() reports "no result from the receiver". The stray bash
error does show up in the test output, though.

One option is for capture() to clear CAP_PID after kill_process(). The
callers could then skip the wait when CAP_PID is empty.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218102241.3268842-1-julius%40bairaktaris.de
