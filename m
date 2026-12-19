Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687741;
	b=2dGcCFIOvY0xNc/3snB53DE2bw/PIoU6b7aEnV0pHPxOyyr0yBqimfblB/Zr7iyN3M4c
	 Pz0WpUUjoTE1loAUBw3gEhUEvHS+F1SczdGXc2wuyY+piLwB5xMZUKmYxQVUcdjjS7mMs
	 itodl3kix5WvFsfj4XGXoolQ+mrto7EKqne/BR1CYz27sW7UQdcCPjfs3vgYwiug9bXMo
	 l0I2rqagZ0RSlQUpDgvQM9z2Z2i/GcLdtCypHZ4Rp2Eoh9haxIs508tJNOmhf0eR/2C9T
	 9U2EoSJJ/eFoHK9siqsMU3cJuBMVVedP9gq1XvORfuOXCZ4IPuJphgkf6AV6xdq3EXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687741;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0TPdRMhvfPX7S8NUXxc6j4ZEqN4fpBIFeONiZFi5cBg=;
	b=T7fBCswwsNIgVZmncyJjlG/VK1Mb/xZWhh7vgHZNlMEbngu+GGmYcR2nIh2iiNLydhH1
	 seTJHZxCtTN9SvUCZGxcWrAMfDq2lDx2HhXHwFfw5Qeqsiho7kz00IXAJdItW2Su74EiY
	 nlo1xDmFE9K3i+bVc8utZZkD56LGKWxf6uaURC4MwYvjdWHdFuoNqrTkLtT9jcQuikQy9
	 HQm+9Pcv5BSb/P2w8fmjU3mnDtW6T/Sfsb+nPN7j8eAvkp8KG/1nIURMx2ghD8580A2dh
	 ZZYq8DC80N6nGYFAfAgslaWlBmgCJKEXxAgAW4SR+wQsu6BrsCmcTqXtaeIkpmZeJZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXD26i+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BF64606A6A5;
	Sat, 19 Dec 2026 13:42:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LXD26i+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248C01F000D9;
	Sat, 19 Dec 2026 13:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797687741;
	bh=0TPdRMhvfPX7S8NUXxc6j4ZEqN4fpBIFeONiZFi5cBg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LXD26i+K9tsFyUEp2gS6nf86PGwB7IvAzXP2gaoPMq9fixt721XYsO5gfa+Kthyz9
	 2NFiWjb61KZocNjpZInZFReWd+cWpkJ6LT/DkK6syNcuhgwo7qGjfJG0WKVpzABYVO
	 gMh5jCl3hKckIg8P7RjcMwFHqHSyTZP+cKRJ6I2ZF4oMoJt05WQUaCKZZ6Y1zuiIW+
	 pNJnE8tEba3JJY6vfNUvD6pGOTyaRJVd5NGPUiSyTgBJmY028KJp5zmy94LQEZG1Hl
	 4nVyJ70prb1JS+QIlU6ALJZ5cqwS/CWfUG7rZrDqigPGdjYvObwXgo5YTrJ5pyWMpW
	 2pRPn1geNsnFQ==
Message-ID: <sashiko-outbox-279500@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v3 14/15] selftests: net: xsk: Test explicit
 chunk return
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, bpf@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
In-Reply-To: <20261218133846.1145413-15-bjorn@kernel.org>
References: <20261218133846.1145413-1-bjorn@kernel.org>
 <20261218133846.1145413-15-bjorn@kernel.org>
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
Date: Sat, 19 Dec 2026 13:42:20 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] selftests: xsk: link-up startup race in
  validate_rx_full_returns()
- [Low] selftests: xsk: XDP_USE_SG set on TX sockets in
  xsk_configure_socket()
- [Low] selftests: xsk: too few packets in testapp_rx_full_returns() for
  64K pages
- [Low] selftests: xsk: TEST_SKIP aborts peer in
  worker_testapp_validate_rx()
- [Low] selftests: xsk: OOB Ethernet header read in pkt_dump() from
  __receive_pkts()
--

commit 0b8ad99097012c69e45b2d61c9c50d806ca16a88
Author: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>

selftests: net: xsk: Test explicit chunk return

This commit adds explicit chunk return (XDP_UMEM_EXPLICIT_RETURN) support
and the RX_RING_FULL_RETURNS and BIND_BUSY test cases to xskxceiver and
drivers/net/xsk.py.

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testi=
ng/selftests/net/lib/xsk/test_xsk.c
> index 2aadb95c61faf..f954d41dbaacd 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -325,7 +338,11 @@ int xsk_configure_socket(struct xsk_socket_info *xsk=
, struct xsk_umem_info *umem
>  	cfg.bind_flags =3D ifobject->bind_flags;
>  	if (shared)
>  		cfg.bind_flags |=3D XDP_SHARED_UMEM;
> -	if (ifobject->mtu > MAX_ETH_PKT_SIZE)
> +	/* A device with multi-buffer XDP may split any frame, see
> +	 * XDP_UMEM_EXPLICIT_RETURN
> +	 */
> +	if (ifobject->mtu > MAX_ETH_PKT_SIZE ||
> +	    (opt_explicit_return && ifobj_has_cap(ifobject, XSK_CAP_MBUF)))
>  		cfg.bind_flags |=3D XDP_USE_SG;

[Severity: Low]
Should this also check ifobject->rx_on?

Explicit chunk return is RX-only (as in xsk_configure_umem()), and
parse_command_line() allows -e tx -m zc -D.  Without ifobject->rx_on,
standard-MTU zero-copy TX sockets set XDP_USE_SG whenever the device
advertises NETDEV_XDP_ACT_RX_SG, which xp_assign_dev() rejects with
-EOPNOTSUPP if xdp_zc_max_segs =3D=3D 1.

[ ... ]

> @@ -1204,48 +1381,108 @@ static int __receive_pkts(struct test_spec *test=
, struct xsk_socket_info *xsk)

[ ... ]

> -		/* The complete packet has been received */
> +		/* The complete packet has been received. With explicit
> +		 * return, the first buffer may hold only part of the header.
> +		 */
> +		if (opt_explicit_return && first_len < PKT_HDR_SIZE)
> +			first_len =3D PKT_HDR_SIZE;
>  		if (!is_pkt_valid(pkt, umem->buffer, first_addr, first_len, pkt_len) ||
> -		    !is_offset_correct(umem, pkt, addr))
> +		    (!opt_explicit_return &&
> +		     !is_offset_correct(umem, pkt, addr)))
>  			return TEST_FAILURE;

[Severity: Low]
Can is_pkt_valid() still read out of bounds in pkt_dump() when first_len
is smaller than 12 bytes?

Clamping first_len to PKT_HDR_SIZE avoids underflow in
frag_len - PKT_HDR_SIZE, but on a length mismatch is_pkt_valid() still
calls pkt_dump(..., true), which unconditionally reads 12 bytes of
ethhdr from first_addr.  With explicit return, the first descriptor can
be an empty head or a short fragment at the end of the last UMEM page,
reading past the UMEM mapping and risking a crash.

[ ... ]

> @@ -1611,6 +1860,141 @@ static int validate_rx_full(struct ifobject *ifob=
ject)

[ ... ]

> +	/* Lets the sender fill the RX ring on purpose */
> +	usleep(rx_full_wait_us);
> +	while (idle < RX_FULL_IDLE_POLLS) {
> +		if (kick_rx(xsk))
> +			goto out;
> +		rcvd =3D xsk_ring_cons__peek(&xsk->rx, xsk->batch_size, &idx);
> +		if (!rcvd) {
> +			idle++;
> +			if (poll(&fds, 1, 1) < 0)
> +				goto out;
> +			continue;
> +		}
> +		idle =3D 0;

[Severity: Medium]
Does validate_rx_full_returns() race with the remote TX endpoint's link-up
delay?

sync_endpoints() runs wait_link_up() independently on each host after
XSK_PEER_READY, polling ETHTOOL_GLINK every 100 ms up to thread_tmout.
validate_rx_full_returns() ignores thread_tmout and waits only
rx_full_wait_us (50 ms in RX_RING_FULL_RETURNS) plus 100 1-ms polls:

RX                                TX
sync_endpoints()
  xsk_peer_ready()                xsk_peer_ready()
  wait_link_up()                  wait_link_up()
    link up                         ETHTOOL_GLINK polls (100 ms each)
validate_rx_full_returns()
  usleep(50 ms)
  100 x poll(..., 1 ms)
  stats.rx_ring_full =3D=3D 0 <-- fails "the RX ring never filled"
                                    link up, starts sending

If the remote TX host takes two poll ticks longer to come up, both
er_RX_RING_FULL_RETURNS and er_STAT_RX_FULL fail with "the RX ring never
filled".  Waiting for stats.rx_ring_full (bounded by thread_tmout) before
draining would avoid this race.

[ ... ]

> @@ -1915,6 +2326,11 @@ int worker_testapp_validate_rx(struct test_spec *t=
est)
>  	int err;
> =20
>  	err =3D testapp_prepare_rx_endpoint(test, ifobject);
> +	/* A bind the device cannot take is a skip, which main() tells the
> +	 * peer of
> +	 */
> +	if (err =3D=3D TEST_SKIP)
> +		return err;
>  	if (err) {
>  		ksft_print_msg("RX endpoint setup failed at step %u: %d\n",
>  			       test->current_step, err);

[Severity: Low]
Should the testapp_validate_rx_endpoint() check below this also exclude
TEST_SKIP?

validate_bind_busy() -> bind_busy() now returns TEST_SKIP on kernels
without XDP_UMEM_EXPLICIT_RETURN.  Because worker_testapp_validate_rx()
checks if (err) after testapp_validate_rx_endpoint(), it logs a traffic
failure and sends XSK_PEER_ABORT before main() sends XSK_PEER_SKIP.

[ ... ]

> @@ -2231,16 +2692,50 @@ int testapp_stats_rx_full(struct test_spec *test)

[ ... ]

> +static int testapp_rx_full_returns(struct test_spec *test, u32 rxqsize,
> +				   u32 wait_us, u32 step_us)
> +{
> +	struct pkt_stream *tmp;
> +
> +	tmp =3D pkt_stream_generate(DEFAULT_UMEM_BUFFERS / 8, MIN_PKT_SIZE);

[Severity: Low]
Is DEFAULT_UMEM_BUFFERS / 8 (128) minimum-sized packets enough to fill
more than one chunk on 64 KiB-page hosts?

With 64 KiB chunks, 128 small packets fit in one chunk on a striding or
packing driver.  If the device still holds that chunk when TX finishes,
no descriptor carries XDP_RX_CHUNK_RETURNED and validate_rx_full_returns()
fails with "no chunk came back".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218133846.1145=
413-1-bjorn@kernel.org?part=3D14
