Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885560;
	b=xavFlgWKzCdXgDVQzlCGRlsyoFVXdBCPlf0dJuZ96ogIIA4WjaSsa+jzo2hwJGiyoE9T
	 fAzzYzA0QZnEjoHA7U3aUoTokeNC27wysXWEuHamma7GOitoi6CwEZVwtOdhM5WeAip8+
	 hinILaKQaH4Xvw014ZEGTI7BPt55SwJL3KFrjI7C6n3f3vVDamVpPutInVM7ik5f/ixKt
	 VuVhnYPfcPigq1mRLW3Fpt9D8MFVedw6VuqqMQ9ibGn93+lf/QQJ165k73ZXUW3HSdFD3
	 Dh21SUrjDX1RJZLY34TXb2ZmRqgQxeYV3L0URJ8IPtCFo8FOuZuGx8ymtEjc04WdIAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885560;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=N1S+N4cbpUylcSOBQP9MDaVzbUo60pr35dpe0AxHPMI=;
	b=2PjvqTqWi2VFaxYlRLvXPu8SYcgf1j/4husREdC1y9++XFZivAbcO0+zQNzZCXySWpNq
	 JQ2jFjRg9QtmlHAUX2YPegRd4RiFvEOjOxRRur9VADCbS7S1k+bFo6esOwy1JqyzmIpDv
	 FOBqtH+3PMJI380eK1pMtfrsN6Z6byJknKCKchkDloSnN71Lvi/tQ0mCo/DjW+ZTx4FgZ
	 rPc2wNjPKcduKI+RPLI5SspeCk8RXBDdz/1OHWzqa+KCxILmve8cxLfsf/4ebCJH6suaw
	 Pwf4j/X39ni3wtx8Nsp7Wd13s08o48bo9sf9D2CXJetRN1yUdG3jCM+crk9qeOQaVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V0R/lVeL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CF5606A695;
	Mon, 21 Dec 2026 20:39:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0R/lVeL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDAC81F000E8;
	Mon, 21 Dec 2026 20:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797885559;
	bh=N1S+N4cbpUylcSOBQP9MDaVzbUo60pr35dpe0AxHPMI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=V0R/lVeL4XEmgs1t+eLhCQVq0pe1As78/qnIsVaomHXpWfZE9VCEJa7Gqjo1se1xv
	 cWI5U9lNbRH6xu1MhHY0u23h/IUtzT7QZoemMlf4yZTjhIhcyU72VaFPK6FDCicxgh
	 tHpTm4aB28uT15C18f13GXh2p8nS8AW44u0Ewiwv0iOpiaDDN2OMkRvxHE4M8E4T7/
	 U16UxdGV7R0i8cB4UL2GAwlc6uSAd3KFSIh/Oi1jAtAgsAktuqhhm6JQWb77ggOvjE
	 /PIlRPLoWvRcEiWADdX9GCn2kBJHuCpX3GBeTuvCrg2JvuPyxLuNLzM8c/aEifQ94O
	 yFFszjNiYQ3ZQ==
Subject:
 Re: [PATCH net-next v3 14/15] selftests: net: xsk: Test explicit chunk return
From: netdev-bot+sashiko@kernel.org
To: bjorn@kernel.org
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, donald.hunter@gmail.com,
 magnus.karlsson@intel.com, maciej.fijalkowski@intel.com, corbet@lwn.net,
 saeedm@nvidia.com, leon@kernel.org, tariqt@nvidia.com, mbloch@nvidia.com,
 andrew+netdev@lunn.ch, alexanderduyck@fb.com, daniel@iogearbox.net,
 razor@blackwall.org, hawk@kernel.org, ilias.apalodimas@linaro.org,
 ast@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, netdev@vger.kernel.org,
 bpf@vger.kernel.org, stuclar@meta.com, ripatel@wii.dev, horms@kernel.org,
 sdf@fomichev.me, almasrymina@google.com, dtatulea@nvidia.com,
 skhan@linuxfoundation.org, rdunlap@infradead.org, kernel-team@meta.com,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mike.marciniszyn@gmail.com, dw@davidwei.uk, cuitao@kylinos.cn,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org
Date: Mon, 21 Dec 2026 20:39:16 +0000
Message-ID: <179788555641.3133.12554739644946765865@kernel.org>
In-Reply-To: <20261218133846.1145413-15-bjorn@kernel.org>
References: <20261218133846.1145413-15-bjorn@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 8

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] selftests: xsk: link-up startup race in
  validate_rx_full_returns()
- [Low] The commit message says only that "xsk.py reruns rx cases as
  er_<case>".
- [Low] The commit message says "-H checks the headroom", but xsk.py
  never passes -H to xskxceiver.
- [Low] Under -D, `__receive_pkts()` takes `addr % frame_size` of the
  first descriptor of each packet as the device headroom.
- [Low] The `_get_cases()` docstring in
  tools/testing/selftests/drivers/net/xsk.py still shows the `xskxceiver…
- [Low] The comment above the hw_* test arrays in test_xsk.h still says
  "A hardware run gives that role to its zero-copy endpoint." xsk.py now…
- [Low] Under -D, `__receive_pkts()` no longer runs `is_offset_correct()`
  before reading metadata.
- [Low] selftests: xsk: XDP_USE_SG set on TX sockets in
  xsk_configure_socket()
- [Low] selftests: xsk: TEST_SKIP aborts peer in
  worker_testapp_validate_rx()

--

selftests: net: xsk: Test explicit chunk return

This adds a -D mode to xskxceiver. In that mode the RX endpoint registers
its UMEM with XDP_UMEM_EXPLICIT_RETURN, uses page-sized chunks and refills
only chunks flagged XDP_RX_CHUNK_RETURNED. It also adds the
RX_RING_FULL_RETURNS and BIND_BUSY cases, has xsk.py rerun every rx-role
case as er_<case>, and makes cleanup retry an XDP detach that fails with
EBUSY.

> diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
> index ebde81fa5140b..f56fc8cda3090 100755
> --- a/tools/testing/selftests/drivers/net/xsk.py
> +++ b/tools/testing/selftests/drivers/net/xsk.py

[ ... ]

> @@ -134,6 +145,9 @@ def _get_cases(cfg):
>          for direction in roles.split():
>              case = Case("zc", direction, int(test_id), name)
>              ret.append(KsftNamedVariant(f"{direction}_{name}", case))
> +        if "rx" in roles.split():
> +            case = Case("er", "rx", int(test_id), name)
> +            ret.append(KsftNamedVariant(f"er_{name}", case))
>      return ret

[Severity: Low]

The commit message says "xsk.py reruns rx cases as er_<case>". This adds
an er_ variant for every rx-role case, but several of them always skip
under -D.

er_SEND_RECEIVE_2K_FRAME, er_SEND_RECEIVE_UNALIGNED,
er_SEND_RECEIVE_UNALIGNED_9K_PACKETS and er_UMEM_HEADROOM set a 2K frame
size, unaligned mode or a frame headroom. explicit_return_umem_ok() rejects
all of these in __testapp_validate_traffic():

    if (opt_explicit_return &&
        (!explicit_return_umem_ok(ifobj1) ||
         (ifobj2 && !explicit_return_umem_ok(ifobj2)))) {
            ksft_print_msg("-D needs page chunks without headroom\n");
            return TEST_SKIP;
    }

xsk.py also still reserves huge pages on both hosts for the two UNALIGNED
variants, even though they then skip.

er_STAT_FILL_EMPTY, er_XDP_PROG_CLEANUP and er_XDP_SHARED_UMEM always skip
under -D, through testapp_stats_fill_empty() and skip_second_receiver().

Could these be left out of the er_ matrix? As it stands, every NIC run gets
about seven skips that can never pass. Real skips, such as a device that
cannot back the queue with a provider, are easy to miss among them.

Separately, testapp_stats_rx_full() now goes to testapp_rx_full_returns()
under -D:

    if (opt_explicit_return)
        return testapp_rx_full_returns(test, DEFAULT_BATCH_SIZE,
                                       200 * 1000, 0);

So er_STAT_RX_FULL runs a variant of RX_RING_FULL_RETURNS, not the classic
STAT_RX_FULL check. Could the commit message mention both of these points?

[ ... ]

> @@ -392,12 +426,13 @@ def _test(cfg, case, busy_poll):
>              "-t", str(case.test_id),
>              "--udp-port", str(udp_port),
>              "--max-frags", str(max_frags),
> -            "--timeout", str(xsk_timeout)]
> +            "--timeout", str(xsk_timeout),
> +            *(["-D"] if case.mode == "er" else [])]

[Severity: Low]

The commit message says "-H checks the headroom", but xsk.py only adds -D
here and never passes -H.

parse_command_line() sets opt_headroom only for -H. In every automated run
it therefore stays 0, and this check in __receive_pkts() can never be true:

    if (headroom < opt_headroom) {

Is that intended? Right now the er_ cases only print the least headroom
seen. A regression that delivers RX buffers without the expected headroom
would not fail any automated case.

[ ... ]

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
> index 2aadb95c61faf..f954d41dbaacd 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c

[ ... ]

> @@ -1204,48 +1381,108 @@ static int __receive_pkts(struct test_spec *test, struct xsk_socket_info *xsk)
>  		print_verbose("Rx: addr: %lx len: %u options: %u pkt_nb: %u valid: %u\n",
>  			      addr, desc->len, desc->options, pkt->pkt_nb, pkt->valid);
>  
> -		if (!is_frag_valid(umem, addr, desc->len, pkt->pkt_nb, pkt_len) ||
> -		    !is_offset_correct(umem, pkt, addr) || (ifobj->use_metadata &&
> -		    !is_metadata_correct(pkt, umem->buffer, addr)))
> +		if (opt_explicit_return) {
> +			/* The device picks offsets; metadata precedes the
> +			 * head
> +			 */
> +			if (!is_frag_valid_drv(umem, addr, desc->len,
> +					       pkt->pkt_nb, pkt_len,
> +					       pkt->len, test->adjust_grow) ||
> +			    (ifobj->use_metadata && !nb_frags &&
> +			     !is_metadata_correct(pkt, umem->buffer, addr)))
> +				return TEST_FAILURE;

[Severity: Low]

Before this patch, the short-circuit ran is_offset_correct() before
is_metadata_correct(). is_metadata_correct() reads sizeof(struct xdp_info)
bytes in front of addr, which is 32 bytes given aligned(32):

    void *data = xsk_umem__get_data(buffer, addr);
    struct xdp_info *meta = data - sizeof(struct xdp_info);

    if (meta->count != pkt->pkt_nb) {

With -D, only is_frag_valid_drv() runs first. It only checks that the
buffer fits in the UMEM and in its chunk.

Suppose the kernel under test posts a first buffer at an in-chunk offset
below 32 in chunk 0. Can this then read before the start of the UMEM
mapping and crash xskxceiver, instead of failing the case cleanly?

A similar read happens further down in __receive_pkts():

    if (opt_explicit_return && first_len < PKT_HDR_SIZE)
        first_len = PKT_HDR_SIZE;
    if (!is_pkt_valid(pkt, umem->buffer, first_addr, first_len, pkt_len) ||

On a length mismatch, is_pkt_valid() calls pkt_dump(..., true). That reads
the 12 MAC bytes at first_addr, whatever the real length of the first
buffer. If a short or empty first buffer sits at the end of the last
chunk, can that read go past the end of the UMEM mapping?

A correct kernel never takes either path, since xsk_mp_rcv() drops a packet
when metalen > headroom. They only show up when the kernel or driver under
test misbehaves.

> +			/* Empty heads are counted on their own */
> +			if (desc->len)
> +				count_drv_shared(umem, batch_chunks, batch_n++,
> +						 addr);
> +		} else if (!is_frag_valid(umem, addr, desc->len, pkt->pkt_nb,
> +					  pkt_len) ||
> +			   !is_offset_correct(umem, pkt, addr) ||
> +			   (ifobj->use_metadata &&
> +			    !is_metadata_correct(pkt, umem->buffer, addr))) {
>  			return TEST_FAILURE;
> +		}
>  
> -		if (!nb_frags++) {
> +		if (!nb_frags) {
> +			u32 headroom = addr % umem->frame_size;
> +
> +			/* The first buffer keeps the headroom of the
> +			 * device, as native XDP has it. Its offset in the
> +			 * chunk bounds that headroom from above: userspace
> +			 * cannot see where the device starts a buffer.
> +			 */
> +			if (opt_explicit_return) {
> +				if (headroom < drv_rx_headroom)
> +					drv_rx_headroom = headroom;
> +				if (headroom < opt_headroom) {
> +					ksft_print_msg("[%s] headroom %u < %u at %llx\n",
> +						       __func__, headroom,
> +						       opt_headroom,
> +						       (unsigned long long)addr);
> +					return TEST_FAILURE;
> +				}
> +			}

[Severity: Low]

Does the first descriptor of a packet always carry the device headroom
under -D? xsk_mp_rcv() in net/xdp/xsk_mp.c only posts a head descriptor
when there is linear data or metadata:

    head_desc = hlen || metalen;
    n = nr_frags + head_desc;

Take a device that puts every byte in fragments, such as the mlx5
nonlinear RQ that the commit message names. With a program that sets no
metadata, such as xsk_def_prog, the first descriptor the socket sees is
frags[0], at skb_frag_off() within its chunk. That offset carries no
headroom guarantee.

On such a device, can -H fail a correct kernel? And without -H, does the
"least headroom" statistic report a fragment offset rather than the device
headroom?

[ ... ]

> diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
> index 872e15206b486..383250d6f86a5 100644
> --- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
> +++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h

[ ... ]

> @@ -336,6 +344,9 @@ static const struct test_spec hw_rx_tests[] = {
>  	{.name = "XDP_ADJUST_TAIL_SHRINK_MULTI_BUFF", .test_func = testapp_adjust_tail_shrink_mb},
>  	{.name = "XDP_ADJUST_TAIL_GROW", .test_func = testapp_adjust_tail_grow},
>  	{.name = "XDP_ADJUST_TAIL_GROW_MULTI_BUFF", .test_func = testapp_adjust_tail_grow_mb},
> +	{.name = "RX_RING_FULL_RETURNS",
> +	 .test_func = testapp_rx_ring_full_returns},
> +	{.name = "BIND_BUSY", .test_func = testapp_bind_busy},
>  };

[Severity: Low]

This isn't a bug, but these two entries shift the ID of every hw_tx_tests
and generic_tests case by two. The docstring of _get_cases() in xsk.py
still shows the old xskxceiver -l output:

    33: BIDIRECTIONAL

BIDIRECTIONAL is now ID 35. Should the docstring example be updated?

[Severity: Low]

The comment above the hw_* arrays still says "A hardware run gives that
role to its zero-copy endpoint." xsk.py now also runs every rx-role case
with an explicit-return drv endpoint as er_*, so that sentence is out of
date.

Also, RX_RING_FULL_RETURNS is listed as a regular hardware rx case, but
testapp_rx_ring_full_returns() starts with:

    if (!opt_explicit_return) {
        ksft_print_msg("Returns take RX slots only with -D\n");
        return TEST_SKIP;
    }

xsk.py passes -D only for the er mode, and creates that mode only with a
NETIF. So rx_RX_RING_FULL_RETURNS on hardware, and the skb and drv
variants on veth, can only skip. Is that intended, or should those
variants be left out of the matrix?

[ ... ]

> @@ -325,7 +338,11 @@ int xsk_configure_socket(struct xsk_socket_info *xsk, struct xsk_umem_info *umem
>  	cfg.bind_flags = ifobject->bind_flags;
>  	if (shared)
>  		cfg.bind_flags |= XDP_SHARED_UMEM;
> -	if (ifobject->mtu > MAX_ETH_PKT_SIZE)
> +	/* A device with multi-buffer XDP may split any frame, see
> +	 * XDP_UMEM_EXPLICIT_RETURN
> +	 */
> +	if (ifobject->mtu > MAX_ETH_PKT_SIZE ||
> +	    (opt_explicit_return && ifobj_has_cap(ifobject, XSK_CAP_MBUF)))
>  		cfg.bind_flags |= XDP_USE_SG;
>  	if (umem->comp_size)
>  		cfg.tx_size = umem->comp_size;

[Severity: Low]
Should this also check ifobject->rx_on? The rest of -D keeps explicit
return on the receiving side. xsk_configure_umem() sets
XDP_UMEM_EXPLICIT_RETURN only when rx_on, and test_init() keeps
XDP_COPY on ifobj_tx. Here, XDP_USE_SG is also set on a standard-MTU TX
socket whenever the device has XSK_CAP_MBUF. That capability is
NETDEV_XDP_ACT_RX_SG, a receive capability, and says nothing about what
the TX side needs.

parse_command_line() only requires drv mode for -D on the rx endpoint,
so xskxceiver -e tx -m zc -D is accepted. Take a NIC with xsk-zerocopy
but xdp_zc_max_segs == 1. xp_assign_dev() refuses a zero-copy bind with
XDP_USE_SG and returns -EOPNOTSUPP. A standard-MTU case that would pass
without -D then fails at bind time.

xsk.py runs the remote TX endpoint in skb mode, so the automated matrix
does not hit this. It shows up only when xskxceiver is run by hand.
Would it be better to set XDP_USE_SG under -D only for the receiving
socket, or to reject -D together with -m zc on the tx endpoint?

[ ... ]

> @@ -1915,6 +2326,11 @@ int worker_testapp_validate_rx(struct test_spec *test)
>  	int err;
>  
>  	err = testapp_prepare_rx_endpoint(test, ifobject);
> +	/* A bind the device cannot take is a skip, which main() tells the
> +	 * peer of
> +	 */
> +	if (err == TEST_SKIP)
> +		return err;
>  	if (err) {
>  		ksft_print_msg("RX endpoint setup failed at step %u: %d\n",
>  			       test->current_step, err);

[Severity: Low]
This covers a skip from testapp_prepare_rx_endpoint(), but BIND_BUSY can
also skip from the validation step. Without -D, in the skb, drv and rx
variants, validate_bind_busy() probes with XDP_UMEM_EXPLICIT_RETURN.
On a kernel without explicit return, xsk_umem__create() fails with
-EINVAL. bind_busy() then returns TEST_SKIP, and that comes back
through testapp_validate_rx_endpoint().

The check after testapp_validate_rx_endpoint() in
worker_testapp_validate_rx() still treats any nonzero err as a failure.
It prints "RX endpoint traffic failed at step 1: 2" and calls
xsk_peer_abort(ctrl_peer). main() then sends xsk_peer_skip() as well,
so the control channel carries XSK_PEER_ABORT ahead of XSK_PEER_SKIP.

BIND_BUSY is a single step, so the TX peer has usually finished and
exits without reading the abort. The case then mostly still ends up as
a skip. But the log shows a traffic failure that did not happen, and a
peer still reading the control socket would see -ECANCELED instead of a
skip. worker_testapp_validate_tx() already leaves TEST_SKIP out of its
error path. Should the traffic step here do the same?

[ ... ]

> @@ -1611,6 +1860,141 @@ static int validate_rx_full(struct ifobject *ifobject)
>  	return wait_rx_stat(ifobject, false);
>  }
>  
> +/* Explicit return: packets that find the RX ring full are dropped, never a
> + * return, as the ring keeps room for them. Waits @rx_full_wait_us, and then
> + * drains one batch every @rx_full_step_us until the ring stays empty. Each
> + * return must come outside a packet and after a data descriptor of its
> + * chunk, and carry XDP_RX_CHUNK_RETURNED. At least one chunk must come
> + * back, and every chunk with data must, but for the few that the device
> + * still fills. Those come back only once the device lets go of them, or
> + * without a descriptor once the queue leaves the UMEM, which the test
> + * cannot see.
> + */
> +static u32 rx_full_wait_us, rx_full_step_us;
> +#define RX_FULL_IDLE_POLLS	100
> +#define RX_FULL_SLACK		16
> +
> +static int validate_rx_full_returns(struct ifobject *ifobject)
> +{
> +	u32 i, idx, idx_fq = 0, rcvd, nb_fq, idle = 0, chunk, fills, tries;
> +	u32 returns = 0, back = 0, outstanding = 0, nr;
> +	struct xsk_socket_info *xsk = ifobject->xsk;
> +	struct xsk_umem_info *umem = xsk->umem;
> +	bool in_pkt = false, ret_only;
> +	const struct xdp_desc *desc;
> +	struct xdp_statistics stats;
> +	int ret = TEST_FAILURE;
> +	struct pollfd fds = {
> +		.fd = xsk_socket__fd(xsk->xsk),
> +		.events = POLLIN,
> +	};
> +	__u64 *fill;
> +	u64 addr;
> +	u8 *seen;
> +
> +	nr = umem->num_frames;
> +	seen = calloc(nr, sizeof(*seen));
> +	if (!seen)
> +		return TEST_FAILURE;
> +
> +	/* Lets the sender fill the RX ring on purpose */
> +	usleep(rx_full_wait_us);
> +	while (idle < RX_FULL_IDLE_POLLS) {
> +		if (kick_rx(xsk))
> +			goto out;
> +		rcvd = xsk_ring_cons__peek(&xsk->rx, xsk->batch_size, &idx);
> +		if (!rcvd) {
> +			idle++;
> +			if (poll(&fds, 1, 1) < 0)
> +				goto out;
> +			continue;
> +		}
> +		idle = 0;
> +
> +		nb_fq = count_chunk_free(xsk, idx, rcvd);
> +		tries = 0;
> +		while (xsk_ring_prod__reserve(&umem->fq, nb_fq, &idx_fq) !=
> +		       nb_fq) {
> +			if (++tries > RX_FULL_IDLE_POLLS) {
> +				ksft_print_msg("[%s] FILL stays full\n",
> +					       __func__);
> +				goto out;
> +			}
> +			/* The queue takes FILL entries in its NAPI */
> +			if (kick_rx(xsk))
> +				goto out;
> +		}
> +
> +		fills = 0;
> +		for (i = 0; i < rcvd; i++) {
> +			desc = xsk_ring_cons__rx_desc(&xsk->rx, idx + i);
> +			addr = xsk_umem__extract_addr(desc->addr);
> +			if (addr >= umem_size(umem)) {
> +				ksft_print_msg("[%s] %llx outside the UMEM\n",
> +					       __func__, desc->addr);
> +				goto out;
> +			}
> +			chunk = addr / umem->frame_size;
> +			ret_only = !desc->len &&
> +				   !(desc->options & XDP_PKT_CONTD);
> +			if (ret_only && (in_pkt || !seen[chunk])) {
> +				ksft_print_msg("[%s] misplaced return of %u\n",
> +					       __func__, chunk);
> +				goto out;
> +			}
> +			if (ret_only &&
> +			    !(desc->options & XDP_RX_CHUNK_RETURNED)) {
> +				ksft_print_msg("[%s] unflagged return of %u\n",
> +					       __func__, chunk);
> +				goto out;
> +			}
> +			returns += ret_only;
> +			if (!ret_only)
> +				seen[chunk] = 1;
> +			if (desc->options & XDP_RX_CHUNK_RETURNED) {
> +				back++;
> +				seen[chunk] = 0;
> +				fill = xsk_ring_prod__fill_addr(&umem->fq,
> +								idx_fq++);
> +				*fill = addr - addr % umem->frame_size;
> +				fills++;
> +			}
> +			in_pkt = desc->options & XDP_PKT_CONTD;
> +		}
> +		xsk_ring_prod__submit(&umem->fq, fills);
> +		xsk_ring_cons__release(&xsk->rx, rcvd);
> +		/* Drains slowly on purpose, so that the RX ring stays full */
> +		usleep(rx_full_step_us);
> +	}
> +
> +	if (get_xsk_stats(xsk->xsk, &stats))
> +		goto out;
> +	for (i = 0; i < nr; i++)
> +		outstanding += seen[i];
> +	print_verbose("rx_ring_full %llu returns %u back %u outstanding %u\n",
> +		      stats.rx_ring_full, returns, back, outstanding);
> +	if (!stats.rx_ring_full) {
> +		ksft_print_msg("[%s] the RX ring never filled\n", __func__);
> +		goto out;
> +	}
> +	/* A kernel that never gives a chunk back leaves only the chunks of
> +	 * the packets that the ring took outstanding, which the slack can hide
> +	 */
> +	if (!back) {
> +		ksft_print_msg("[%s] no chunk came back\n", __func__);
> +		goto out;
> +	}
> +	if (outstanding > RX_FULL_SLACK) {
> +		ksft_print_msg("[%s] %u chunks with data did not come back\n",
> +			       __func__, outstanding);
> +		goto out;
> +	}
> +	ret = TEST_PASS;
> +out:
> +	free(seen);
> +	return ret;
> +}
> +
>  static int validate_fill_empty(struct ifobject *ifobject)
>  {
>  	return wait_rx_stat(ifobject, true);

[Severity: Medium]
Does this wait long enough for the sender? sync_endpoints() exchanges
XSK_PEER_READY, and then each host runs wait_link_up() on its own.
wait_link_up() polls ETHTOOL_GLINK every 100 ms, and there is no
barrier afterwards. XDP attach and the bind can bounce the link on
either host. The remote TX endpoint may therefore start sending a few
link polls after the RX endpoint gets here.

The RX stream has nb_valid_entries = 0, so receive_pkts() returns at
once. RX enters validate_rx_full_returns() right after its own link
came up. It then sleeps rx_full_wait_us, 50 ms for RX_RING_FULL_RETURNS,
and leaves the loop after RX_FULL_IDLE_POLLS empty polls of about 1 ms
each. If TX starts some 150 ms later, RX gives up before the first
packet arrives and fails with "the RX ring never filled".

For er_STAT_RX_FULL the sleep is 200 ms, but rx_full_step_us is 0. If
the sleep ends before traffic starts, RX drains every batch as it
arrives, and rx_ring_full may never go up.

The classic validate_rx_full() goes through wait_rx_stat(), which polls
for the statistic for up to thread_tmout, 20 s on NICs. Could this wait
within thread_tmout for the first descriptor, or for rx_ring_full,
before it starts counting idle polls? As it stands, the new cases look
flaky on NICs whose link takes a few polls to come back.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261218133846.1145413-1-bjorn%40kernel.org
