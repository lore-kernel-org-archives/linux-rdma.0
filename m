Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663730;
	b=sC9xW6t6wZ8g6K22/n4BT5hr+3dpfeur7xAXV5noRVA54WK3TQcIcbAPO+i3rBYYDNUY
	 kGglNUdM6D/KYGICNiO6K43RH/wM+WzXFDtqlSEj2gGPHncbusX7iA66sB/DWJNZhc8xY
	 K3Wm6aWWtPoM8yxux+6+bREluj2rYcqHDhXNdXYaP6zBzMsTFQejksu6vgEXpcCmQ2N+D
	 0bJTyZJyKrTiEM4ExNFGC8y08JpivX6QDGzI4asFHp2v8gauXvBRmEsi5sbZgOCPqt9F0
	 lrDFEZXo371+jrBu3430k83d/ousdtQN7AX99pmU2bNL7q9FZHLMdwGfJ3sNDDlFRIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663730;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ganPMhtx+sxkLnH0HQPuF7IdRORFOxiZ33xdMFVOnOo=;
	b=I79X4opnDw1qW1Tv+WL9bIGRdLqGBa4vpVCrcMrAJuSS+0NW/81IxFIGqVMYV3+DryBH
	 FnARrgGcUN0iUyg0gOS0ZLI+Ga3vn57rvIocwdF1xVXqFEBQFZOyUaEiWc2xGx+/Vamiv
	 F13OOWn6pBw92FG3lrM7Eee1VosUZu9Rav0GPAof15idyV5jbPkCZPIWLBP0WFIgl6Bqu
	 FGlsB6EWL4utte2xjNMyTlS//AVp5UC9hXnwIG9mRbOibXhvMiE3kbkoaZNa5oSKBRLth
	 h2T+CJnIW0yrX99Bth3dEUnHlPNLa/j8yq6SHE1DiEbjJP7yY/ypOk1rbCtnNAM7rgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF9D2lCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F421606A330;
	Mon,  7 Dec 2026 17:15:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IF9D2lCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D5EB1F00936;
	Mon,  7 Dec 2026 17:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796663729;
	bh=ganPMhtx+sxkLnH0HQPuF7IdRORFOxiZ33xdMFVOnOo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IF9D2lCUl+QsqDN8i76TvXc2S7D639rsVle4wViXIDbrgnxuCD3DPL4equnKrTDp/
	 z6mswBFiWJ24EhBV15trRmXbivZmNEN/bOuvdC3wuR0lMXGPWfdRIE9iVCI8to6iLo
	 f9WqKFrss6AscNRj5WtossXJqIjjzjv+6EpMYCKYqAF3wIp7LjOLEyvew3TkTZCN8d
	 ovWbHkFaFHd2iKcoFR9wAxBpWnKOVgEX+N7eGeTP3m/snRK9cu5gjgispKQkO65bYl
	 vbwdXEhZ9ehCTuvYj06grmjLR3v4f7T+CK7yM+RhEh937gyAhnBvZCgzWSNjoB0ah9
	 AMKLZ4YFiRycw==
Message-ID: <sashiko-outbox-254570@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v6 3/3] selftests: net: check TCP IP IDs across
 tunnels after GRO and GSO
Reply-To: sashiko-reviews@lists.linux.dev
To: "Julius Bairaktaris" <julius@bairaktaris.de>
Cc: linux-rdma@vger.kernel.org, bpf@vger.kernel.org
In-Reply-To: <20261206165742.2696132-4-julius@bairaktaris.de>
References: <20261206165742.2696132-1-julius@bairaktaris.de>
 <20261206165742.2696132-4-julius@bairaktaris.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 17:15:29 +0000
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] selftests: net: unaligned 32-bit accesses in tcp_fixedid.c
- [Low] selftests: net: race on RESULT after async kill in capture()
--

commit 9cb1d41edbaf44d93ca942151c1ee4b6d34eb85e
Author: Julius Bairaktaris <julius@bairaktaris.de>

selftests: net: check TCP IP IDs across tunnels after GRO and GSO

This commit adds the tcp_fixedid selftest to verify that IPv4 IDs of
GRO-merged and software-segmented TCP streams are preserved across IPIP,
GRE, VXLAN, 6in4, and netdevsim-offloaded ESP tunnels.

> diff --git a/tools/testing/selftests/net/tcp_fixedid.c b/tools/testing/se=
lftests/net/tcp_fixedid.c
> new file mode 100644
> index 0000000000000..65ad0e1dbe9cc
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_fixedid.c

[ ... ]

> +static int do_tx(int fd, struct sockaddr_ll *sll)
> +{
> +	unsigned char buf[ETH_FRAME_LEN + 128];
> +	struct iphdr *oiph =3D (struct iphdr *)(buf + sizeof(struct ethhdr));
> +	int b, s, i =3D 0, n;
> +
> +	for (b =3D 0; b < bursts; b++) {
> +		for (s =3D 0; s < segs; s++, i++) {
> +			uint16_t id =3D fixed_id ? FIXED_ID : INCR_ID + i;
> +			uint16_t oid =3D fixed_outer ? FIXED_ID : OUTER_ID + i;
> +
> +			build_eth(buf, dmac);
> +			if (vxlan) {
> +				struct udphdr *uh =3D (struct udphdr *)(oiph + 1);
> +				uint32_t *vx =3D (uint32_t *)(uh + 1);
> +				unsigned char *ieth =3D (unsigned char *)(vx + 2);
> +
> +				build_eth(ieth, inner_dmac);
> +				n =3D sizeof(struct ethhdr) +
> +				    build_tcp(ieth + sizeof(struct ethhdr), i,
> +					      id);
> +				memset(uh, 0, sizeof(*uh));
> +				uh->source =3D htons(VXLAN_PORT + 1);
> +				uh->dest =3D htons(VXLAN_PORT);
> +				uh->len =3D htons(sizeof(*uh) + 8 + n);
> +				vx[0] =3D htonl(0x08000000);
> +				vx[1] =3D htonl(42 << 8);

[Severity: Medium]
Can these pointer casts cause unaligned 32-bit accesses on strict-alignment
architectures?

Adding sizeof(struct ethhdr) (14 bytes) to buf places oiph at 2 mod 4 when
buf is 4-byte aligned, so 32-bit writes in build_ip(), build_th(),
build_tcp6(), and vx[0..1] hit unaligned addresses.  On architectures such
as sparc64 this causes SIGBUS crashes, and fails under UBSan.

The same issue occurs on the receive path for VXLAN frames: find_tcp()
advances the 4-byte-aligned outer l4 pointer by 30 bytes (UDP, VXLAN, and
inner Ethernet headers), leaving do_rx() reading th->seq from a
2-byte-aligned struct tcphdr pointer.

Aligning oiph to 4 bytes in buf and using memcpy() for unaligned 32-bit
fields such as vx and th->seq would avoid this.

> diff --git a/tools/testing/selftests/net/tcp_fixedid.sh b/tools/testing/s=
elftests/net/tcp_fixedid.sh
> new file mode 100755
> index 0000000000000..f161ec9aa2119
> --- /dev/null
> +++ b/tools/testing/selftests/net/tcp_fixedid.sh

[ ... ]

> +capture() {
> +	local f=3D"" o=3D""
> +
> +	[ "$3" =3D fixed ] && f=3D-f
> +	[ "$4" =3D fixed ] && o=3D-F
> +	[ "$4" =3D incr ] && o=3D-O
> +	: > "$RESULT"
> +	ip netns exec "$1" "$TX" -R -i "$2" -c "$TOTAL" -w 3000 $f $o \
> +		> "$RESULT" &
> +	CAP_PID=3D$!
> +	if ! slowwait 10 grep -q ready "$RESULT"; then
> +		kill "$CAP_PID" 2>/dev/null
> +		echo "not bound within 10 s" > "$RESULT"
> +	fi
> +}

[Severity: Low]
Can the background receiver overwrite the timeout message in RESULT?

capture()                         tcp_fixedid -R
slowwait 10 times out
kill "$CAP_PID"
echo "not bound..." > "$RESULT"
                                  printf("ready\n")  <-- writes at offset 0
                                  (terminated by SIGTERM)

Because the receiver's stdout is redirected with > "$RESULT" (without
append), it holds an open descriptor at offset 0.  If it prints "ready"
after echo truncates RESULT and before SIGTERM terminates it, the first
6 bytes are overwritten, turning the diagnostic into "bound within 10 s".

Waiting for CAP_PID to exit before writing to RESULT (for example using
kill_process from lib.sh) would avoid this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206165742.2696=
132-1-julius@bairaktaris.de?part=3D3
